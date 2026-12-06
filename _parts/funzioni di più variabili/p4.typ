#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Differenziabilità, gradiente e piano tangente

=== Differenziabilità

L'esistenza delle derivate parziali non garantisce la continuità di una funzione in un punto, perché esamina la variazione di $f$ lungo due sole direzioni privilegiate.

*Limite delle derivate parziali.* Calcolare $(partial f) / (partial x)(P_0)$ e $(partial f) / (partial y)(P_0)$ equivale a osservare il comportamento di $f$ soltanto sulla retta orizzontale $y = y_0$ e su quella verticale $x = x_0$ passanti per $P_0$. L'andamento lungo qualsiasi altra retta obliqua resta completamente invisibile.

*Modello in una variabile.* Per $f: I subset.eq RR -> RR$ derivabile in $x_0$, vale lo sviluppo di Taylor al primo ordine:

$ f(x) = f(x_0) + f'(x_0)(x - x_0) + o(x - x_0) quad (x -> x_0) $

L'equazione $y = f(x_0) + f'(x_0)(x - x_0)$ descrive la *retta tangente* al grafico in $(x_0, f(x_0))$: essa approssima $f$ a meno di un errore che tende a $0$ più rapidamente della distanza $|x - x_0|$.

==== Definizione e proprietà

Per estendere a due o più variabili lo sviluppo al primo ordine e l'approssimazione lineare locale, occorre una condizione più forte della semplice derivabilità parziale.

*Definizione (differenziabilità).* Siano $D subset.eq RR^2$, $f: D -> RR$ e $P_0 = (x_0, y_0)$ un punto *interno* a $D$. Si dice che $f$ è *differenziabile* in $P_0$ se esistono le derivate parziali in $P_0$ e vale:

$ f(x, y) = f(x_0, y_0) + (partial f) / (partial x)(x_0, y_0)(x - x_0) + (partial f) / (partial y)(x_0, y_0)(y - y_0) + o(sqrt((x - x_0)^2 + (y - y_0)^2)) $

per $(x, y) -> (x_0, y_0)$, dove $sqrt((x - x_0)^2 + (y - y_0)^2)$ è la distanza euclidea tra $P = (x, y)$ e $P_0$.

*Forma con gli incrementi.* Ponendo $x = x_0 + h$ e $y = y_0 + k$, la condizione si riscrive per $(h, k) -> (0, 0)$ come:

$ f(x_0 + h, y_0 + k) = f(x_0, y_0) + (partial f) / (partial x)(x_0, y_0) h + (partial f) / (partial y)(x_0, y_0) k + o(sqrt(h^2 + k^2)) $

In una variabile derivabilità e differenziabilità coincidono; in dimensione $n >= 2$, la differenziabilità è invece strettamente più forte dell'esistenza delle derivate parziali.

*Proprietà (continuità).* Se $f$ è differenziabile in $P_0$, allora $f$ è *continua* in $P_0$.

_Dimostrazione._ Per $(x, y) -> (x_0, y_0)$, nella definizione di differenziabilità i termini $(partial f)/(partial x)(x_0, y_0)(x - x_0)$, $(partial f)/(partial y)(x_0, y_0)(y - y_0)$ e il resto $o(sqrt((x - x_0)^2 + (y - y_0)^2))$ tendono tutti a $0$. Passando al limite segue immediatamente $lim_((x, y) -> (x_0, y_0)) f(x, y) = f(x_0, y_0)$.

==== Criterio di differenziabilità

Verificare la differenziabilità direttamente dalla definizione è in genere oneroso. Nella pratica si utilizza una condizione sufficiente immediata da controllare.

*Criterio (Teorema del differenziale totale).* Se in un aperto $D$ #ipotesi[esistono le derivate parziali $(partial f) / (partial x)$ e $(partial f) / (partial y)$ e sono entrambe continue] in $D$, allora $f$ è differenziabile in ogni punto di $D$.

*Esempio.* Sia $f(x, y) = e^x sin(x y)$, definita e continua su tutto $RR^2$. Le derivate parziali valgono:

$ (partial f) / (partial x) = e^x sin(x y) + y e^x cos(x y), quad (partial f) / (partial y) = x e^x cos(x y) $

Entrambe risultano da somme e prodotti di funzioni elementari continue su $RR^2$. Per il criterio, $f$ è differenziabile in ogni punto di $RR^2$.

=== Gradiente e piano tangente

==== Il gradiente

*Definizione.* Sia $f: D subset.eq RR^2 -> RR$ differenziabile. Il vettore di $RR^2$ formato dalle due derivate parziali si chiama *gradiente* di $f$, indicato con $nabla f$ oppure $"grad"(f)$:

$ nabla f(x, y) = ((partial f) / (partial x)(x, y), (partial f) / (partial y)(x, y)) $

Quando $f$ è differenziabile, il gradiente raccoglie tutta l'informazione differenziale al primo ordine e svolge il ruolo di «derivata prima» di $f$. Se $f$ non è differenziabile, il solo vettore delle derivate parziali non gode delle proprietà geometriche e di calcolo del gradiente.

*Esempio.* Per $f(x, y) = e^(x + y) log y$ ($y > 0$), le derivate parziali $(partial f) / (partial x) = e^(x + y) log y$ e $(partial f) / (partial y) = e^(x + y)(log y + 1 / y)$ sono continue sul dominio, quindi $f$ è differenziabile e:

$ nabla f(x, y) = (e^(x + y) log y, e^(x + y)(log y + 1 / y)) $

*Forma vettoriale compatta.* Mediante il gradiente, la definizione di differenziabilità in $P_0$ assume la forma sintetica:

$ f(P) = f(P_0) + nabla f(P_0) dot (P - P_0) + o(|P - P_0|) quad (P -> P_0) $

dove $nabla f(P_0) dot (P - P_0)$ indica il prodotto scalare euclideo tra i due vettori.

==== Piano tangente e vettore normale

Così come la derivabilità in una variabile individua la retta tangente, la differenziabilità in due variabili individua un unico piano che approssima localmente la superficie grafico di $f$.

*Piano tangente.* Sia $f$ differenziabile in $P_0 = (x_0, y_0)$. Si dice *piano tangente* al grafico di $f$ nel punto $(x_0, y_0, f(x_0, y_0))$ il piano di equazione:

$ z = f(x_0, y_0) + (partial f) / (partial x)(P_0)(x - x_0) + (partial f) / (partial y)(P_0)(y - y_0) $

Esso è l'unico piano che soddisfa $f(x, y) - z_"piano"(x, y) = o(|P - P_0|)$ per $P -> P_0$.

*Esempio (paraboloide).* Si determini il piano tangente al grafico di $f(x, y) = x^2 + y^2$ in $(2, 1, f(2, 1))$. Calcolati $f(2, 1) = 5$, $(partial f) / (partial x)(2, 1) = 4$ e $(partial f) / (partial y)(2, 1) = 2$, si ottiene:

$ z = 5 + 4(x - 2) + 2(y - 1) $

che in forma cartesiana implicita $a x + b y + c z + d = 0$ diventa $4 x + 2 y - z - 5 = 0$.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Vettore normale al grafico.* In un piano $a x + b y + c z + d = 0$, il vettore $(a, b, c)$ è ortogonale al piano stesso. Portando $z$ a secondo membro nell'equazione del piano tangente si legge un *vettore normale* alla superficie in $(x_0, y_0, f(x_0, y_0))$:

    $ arrow(n) = ((partial f) / (partial x)(x_0, y_0), (partial f) / (partial y)(x_0, y_0), -1) $

    La terza componente $-1$ orienta $arrow(n)$ verso il basso; cambiando segno si ottiene il vettore normale rivolto verso l'alto.
  ],
  [
    #fig-safe(
      include "../../figs/appunti_an2-c1-p4-05.typ",
      max-h: 4.5cm,
      caption: [Vettore normale $arrow(n)$ uscente verso il basso dal grafico $z = f(x, y)$ in $P_0$.],
    )
  ],
)

==== Estensione a $RR^3$ e classe $C^1$

La forma vettoriale $f(P) = f(P_0) + nabla f(P_0) dot (P - P_0) + o(|P - P_0|)$ per $P -> P_0$ vale invariata in $RR^3$ e in $RR^n$. Per $f: D subset.eq RR^3 -> RR$ e $P_0 = (x_0, y_0, z_0)$ interno a $D$, il gradiente ha tre componenti:

$ nabla f(P_0) = ((partial f) / (partial x)(P_0), (partial f) / (partial y)(P_0), (partial f) / (partial z)(P_0)) $

e la condizione di differenziabilità si esplicita come:

$ f(x, y, z) = f(P_0) + (partial f) / (partial x)(P_0)(x - x_0) + (partial f) / (partial y)(P_0)(y - y_0) + (partial f) / (partial z)(P_0)(z - z_0) + o(|P - P_0|) $

con $|P - P_0| = sqrt((x - x_0)^2 + (y - y_0)^2 + (z - z_0)^2)$.

*Funzioni di classe $C^1$.* Se $f$ ammette tutte le derivate parziali in ogni punto di $D$ e tali derivate sono continue su $D$, si dice che $f$ è di *classe $C^1$* su $D$ e si scrive $f in C^1(D)$. Per il criterio di differenziabilità, ogni funzione $f in C^1(D)$ è differenziabile in tutto $D$.

=== Derivate direzionali, massima crescita e funzione composta

==== Formula del gradiente per le derivate direzionali

Quando $f$ è differenziabile, il calcolo delle derivate direzionali si riduce a un prodotto scalare ed evita la valutazione diretta del limite del rapporto incrementale.

Siano $f: D subset.eq RR^2 -> RR$ differenziabile in $P_0 = (x_0, y_0)$ e $arrow(v) = (alpha, beta)$ un versore ($alpha^2 + beta^2 = 1$). Applicando la definizione di differenziabilità al rapporto incrementale lungo $arrow(v)$ si ottiene:

$ (partial f) / (partial arrow(v))(P_0) &= lim_(h -> 0) (f(x_0 + h alpha, y_0 + h beta) - f(x_0, y_0)) / h \
&= lim_(h -> 0) ((partial f) / (partial x)(P_0) h alpha + (partial f) / (partial y)(P_0) h beta + o(sqrt(alpha^2 h^2 + beta^2 h^2))) / h $

Poiché $alpha^2 + beta^2 = 1$, risulta $sqrt(h^2(alpha^2 + beta^2)) = |h|$ e quindi $lim_(h -> 0) o(|h|) / h = 0$. Semplificando $h != 0$ rimane la *formula del gradiente*:

$ (partial f) / (partial arrow(v))(P_0) = (partial f) / (partial x)(P_0) alpha + (partial f) / (partial y)(P_0) beta = nabla f(P_0) dot arrow(v) $

La relazione $(partial f) / (partial arrow(v))(P_0) = nabla f(P_0) dot arrow(v)$ si estende senza modifiche a $RR^3$ e a $RR^n$ per ogni versore $arrow(v)$ ($|arrow(v)| = 1$).

==== Direzione di massima crescita

*Significato locale della derivata direzionale.* Il valore $(partial f) / (partial arrow(v))(P_0)$ misura quanto rapidamente cresce (se positivo) o decresce (se negativo) la funzione $f$ uscendo da $P_0$ nel verso del versore $arrow(v)$. Tra le infinite direzioni uscenti da $P_0$, si cerca quella che massimizza il tasso di crescita.

Sia $f$ differenziabile in $P_0$ con $nabla f(P_0) != arrow(0)$. Dalla definizione geometrica del prodotto scalare e dall'ipotesi $|arrow(v)| = 1$ si ricava:

$ (partial f) / (partial arrow(v))(P_0) = nabla f(P_0) dot arrow(v) = |nabla f(P_0)| |arrow(v)| cos theta = |nabla f(P_0)| cos theta $

dove $theta$ è l'angolo compreso tra $nabla f(P_0)$ e $arrow(v)$. Poiché $cos theta <= 1$, la derivata direzionale è massima quando $cos theta = 1$, ossia per $theta = 0$.

Il versore di massima crescita è dunque parallelo e concorde a $nabla f(P_0)$: il *vettore gradiente $nabla f(P_0)$* punta sempre nella direzione in cui $f$ cresce più rapidamente a partire da $P_0$, e il suo modulo $|nabla f(P_0)|$ fornisce tale pendenza massima.

==== Derivata della funzione composta

In una variabile, per $x = x(t)$ e $f$ derivabili, la derivata della funzione composta $f(x(t))$ è $dif / (dif t) f(x(t)) = f'(x(t)) x'(t)$.

In due variabili, siano $f(x, y)$ differenziabile e $x = x(t)$, $y = y(t)$ derivabili rispetto a $t$. La funzione composta $t |-> f(x(t), y(t))$ è derivabile e soddisfa:

$ dif / (dif t) f(x(t), y(t)) = (partial f) / (partial x)(x(t), y(t)) x'(t) + (partial f) / (partial y)(x(t), y(t)) y'(t) = nabla f(x(t), y(t)) dot (x'(t), y'(t)) $

Se $f$ non dipende da $y$, il secondo addendo si annulla e si ritrova la regola di una variabile; in $RR^3$ si aggiunge analogamente il termine $(partial f) / (partial z) z'(t)$.

*Uso pratico e teorico.* Nei calcoli espliciti conviene spesso sostituire prima $x(t)$ e $y(t)$ in $f$ e derivare rispetto a $t$ (es. $f(x, y) = y^2 e^x$ con $x(t) = sin t, y(t) = t^4 => t^8 e^(sin t)$). La formula del gradiente resta invece indispensabile quando $f$ è nota solo tramite $nabla f$.

#nota-esame(titolo: "Nota d'esame — I tre cardini del Cap. 1 (appelli 2018–2025)")[
  + *Catena logica delle implicazioni:* $f in C^1 => f$ differenziabile $=> f$ continua + esistono tutte le $(partial f)/(partial arrow(v)) = nabla f dot arrow(v)$. _Nessuna freccia inversa vale in generale._
  + *Derivata direzionale massima:* con *$|arrow(v)| = 1$* e $f$ differenziabile, $(partial f)/(partial arrow(v))(P_0)$ è massima nella direzione e verso di $nabla f(P_0)$ (pendenza massima $= |nabla f(P_0)|$) e minima in $-nabla f(P_0)$.
  + *Funzione composta:* se $g(t) = f(h(t))$ con $f in C^1$ e $h$ derivabile, allora $g'(t) = nabla f(h(t)) dot h'(t)$ (usato all'esame per calcolare $g'(0)$ o stabilire dove $g$ è crescente/decrescente).
]

#ponte[Esercizi su derivate direzionali, massima crescita, piano tangente e funzione composta in *Esercizi svolti — Cap. 1*.]
