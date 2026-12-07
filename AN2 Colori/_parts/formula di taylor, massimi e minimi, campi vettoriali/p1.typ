#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Formula di Taylor, massimi e minimi, campi vettoriali

== Derivate superiori, Hessiana e formula di Taylor

=== Derivate di ordine superiore

Data una funzione $f: D subset.eq RR^2 -> RR$, le sue due derivate parziali prime $(partial f) / (partial x)$ e $(partial f) / (partial y)$ sono a loro volta funzioni di due variabili $(x, y)$. Se risultano derivabili, ciascuna genera due nuove derivate parziali, producendo quattro *derivate seconde*:

- da $(partial f) / (partial x)$ si ottengono $(partial) / (partial x) ((partial f) / (partial x)) = (partial^2 f) / (partial x^2)$ e $(partial) / (partial y) ((partial f) / (partial x)) = (partial^2 f) / (partial y partial x)$;
- da $(partial f) / (partial y)$ si ottengono $(partial) / (partial x) ((partial f) / (partial y)) = (partial^2 f) / (partial x partial y)$ e $(partial) / (partial y) ((partial f) / (partial y)) = (partial^2 f) / (partial y^2)$.

*Derivate pure e miste.* Le derivate $(partial^2 f) / (partial x^2)$ e $(partial^2 f) / (partial y^2)$, calcolate due volte rispetto alla stessa variabile, si chiamano *derivate pure*. Le derivate $(partial^2 f) / (partial y partial x)$ e $(partial^2 f) / (partial x partial y)$ si dicono *derivate miste*: nella notazione $(partial^2 f) / (partial y partial x)$ l'ordine di derivazione si legge da destra a sinistra al denominatore (prima rispetto a $x$, poi rispetto a $y$).

*Ordini successivi ed estensione a $RR^3$.* Derivando ancora rispetto a $x$ e a $y$, ogni derivata seconda genera due derivate terze ($8$ in totale); in generale, una funzione di due variabili ammette $2^n$ derivate parziali di ordine $n$. Per $f: RR^3 -> RR$ nelle variabili $(x, y, z)$, ogni derivata prima genera $3$ derivate seconde (es. $(partial^2 f) / (partial x^2)$, $(partial^2 f) / (partial y partial x)$, $(partial^2 f) / (partial z partial x)$): si hanno quindi $3$ derivate prime, $9$ derivate seconde e $3^n$ derivate di ordine $n$ (già $3^4 = 81$ derivate quarte).

==== Teorema di Schwarz e classe $C^2$

In generale le derivate miste dipendono dall'ordine in cui si deriva. Sotto un'opportuna ipotesi di continuità, tale dipendenza scompare.

*Teorema (Schwarz).* Siano $D subset.eq RR^2$ e $f: D -> RR$. Se #ipotesi[le derivate miste $(partial^2 f) / (partial x partial y)$ e $(partial^2 f) / (partial y partial x)$ esistono e sono continue] in $D$, allora coincidono in tutto $D$:

$ (partial^2 f) / (partial y partial x) = (partial^2 f) / (partial x partial y) $

*Esempio.* Per $f(x, y) = e^x sin y$, le derivate prime e le derivate seconde miste valgono:

$ (partial f) / (partial x) = e^x sin y => (partial^2 f) / (partial y partial x) = e^x cos y, quad (partial f) / (partial y) = e^x cos y => (partial^2 f) / (partial x partial y) = e^x cos y $

Poiché le derivate ottenute sono continue su $RR^2$, le due derivate miste coincidono.

*Ordini superiori e più variabili.* Il teorema vale a qualunque ordine e per qualsiasi numero di variabili, purché tutte le derivate coinvolte siano continue. Conta soltanto il numero di derivazioni rispetto a ciascuna variabile, non la loro sequenza; ad esempio, in $RR^3$:

$ (partial^4 f) / (partial z partial x partial z partial y) = (partial^4 f) / (partial z partial y partial x partial z) $

*Definizione (classe $C^2$).* Una funzione $f: D -> RR$ si dice di *classe $C^2$* in $D$, e si scrive $f in C^2(D)$, se possiede tutte le derivate seconde continue in $D$.

*Conseguenze operative.* L'ipotesi $f in C^2(D)$ implica l'esistenza e la continuità delle derivate prime (e quindi la *differenziabilità* di $f$ in $D$) e riduce le derivate seconde distinte di una funzione di due variabili da $4$ a $3$. Nel seguito lavoreremo esclusivamente con funzioni almeno di classe $C^2$, assumendo sempre l'uguaglianza delle derivate miste.

=== Gradiente e matrice Hessiana

Per $f: D subset.eq RR^2 -> RR$ di classe $C^2$, le derivate parziali del primo e del secondo ordine si organizzano in un vettore e in una matrice quadrata.

*Gradiente.* Le due derivate prime formano il vettore *gradiente*:

$ nabla f(x, y) = ((partial f) / (partial x), (partial f) / (partial y)) $

Esso svolge il ruolo di «derivata prima» di $f$ e, applicato a un punto $(x, y)$ del piano, individua la direzione lungo cui la funzione cresce più rapidamente.

*Matrice Hessiana.* Le quattro derivate seconde si raccolgono nella matrice $2 times 2$ detta *matrice Hessiana* di $f$, indicata con $H f(x, y)$:

$ H f(x, y) = mat((partial^2 f) / (partial x^2), (partial^2 f) / (partial y partial x); (partial^2 f) / (partial x partial y), (partial^2 f) / (partial y^2)) = mat("—", nabla((partial f) / (partial x)), "—"; "—", nabla((partial f) / (partial y)), "—") $

La prima riga è il gradiente di $(partial f) / (partial x)$, la seconda è il gradiente di $(partial f) / (partial y)$: questa disposizione fissa l'ordine delle derivate miste.

*Ruolo e simmetria.* La matrice Hessiana svolge il ruolo di «derivata seconda» di $f$. Se $f in C^2(D)$, per il teorema di Schwarz le componenti sull'antidiagonale coincidono e $H f$ è una *matrice simmetrica* della forma $mat(a, b; b, c)$. In $RR^3$ la costruzione è identica e genera una matrice Hessiana $3 times 3$ (anch'essa simmetrica per $f in C^2$).

=== Formula di Taylor al secondo ordine

La trattazione è ristretta a funzioni $f: D subset.eq RR^2 -> RR$ e allo sviluppo di secondo ordine.

*Richiamo in una variabile.* Vicino a $x_0$, la formula di Taylor approssima $f$ mediante un polinomio di grado $2$ (una parabola) a meno di un errore che si annulla più rapidamente di $(x - x_0)^2$:

$ f(x) = f(x_0) + f'(x_0)(x - x_0) + 1/2 f''(x_0)(x - x_0)^2 + o((x - x_0)^2) quad (x -> x_0) $

*Polinomio di grado $2$ in due variabili.* Vicino a un punto $P_0 = (x_0, y_0)$, si cerca un polinomio in $(x, y)$ di grado $<= 2$ che approssimi $f$. La forma algebrica generica è:

$ a + b_1(x - x_0) + b_2(y - y_0) + c_1(x - x_0)^2 + c_2(x - x_0)(y - y_0) + c_3(y - y_0)^2 $

dove $a$ è il termine noto, $b_1, b_2$ sono i coefficienti di grado $1$ e $c_1, c_2, c_3$ quelli di grado $2$ (compreso il prodotto misto).

==== Polinomio e teorema di Taylor

*Definizione (polinomio di Taylor).* Sia $f$ di classe $C^2$ in un intorno di $P_0 = (x_0, y_0)$. Si chiama *polinomio di Taylor* di $f$ centrato in $P_0$ di grado $2$ il polinomio:

$ T(x, y) = &f(x_0, y_0) + (partial f) / (partial x)(x_0, y_0)(x - x_0) + (partial f) / (partial y)(x_0, y_0)(y - y_0) \
&+ 1/2 (partial^2 f) / (partial x^2)(x_0, y_0)(x - x_0)^2 + (partial^2 f) / (partial y partial x)(x_0, y_0)(x - x_0)(y - y_0) + 1/2 (partial^2 f) / (partial y^2)(x_0, y_0)(y - y_0)^2 $

*Struttura dei termini.* La somma dei termini di grado $0$ e $1$ coincide con il *piano tangente* al grafico di $f$ in $P_0$ (analogo bidimensionale della retta tangente). Il coefficiente $1/2$ compare solo davanti alle derivate pure: sul termine misto il coefficiente è $1$ perché somma i due contributi uguali $1/2 (partial^2 f) / (partial y partial x) + 1/2 (partial^2 f) / (partial x partial y)$.

*Teorema (sviluppo di Taylor al secondo ordine).* Siano $D subset.eq RR^2$, $f: D -> RR$ di classe $C^2(D)$ e $P_0 = (x_0, y_0)$ un punto *interno* a $D$. Detto $T$ il polinomio di Taylor di $f$ di grado $2$ centrato in $P_0$, vale:

$ f(x, y) = T(x, y) + o((x - x_0)^2 + (y - y_0)^2) quad ((x, y) -> (x_0, y_0)) $

Posto $P = (x, y)$, la quantità $(x - x_0)^2 + (y - y_0)^2 = |P - P_0|^2$ è il quadrato della distanza euclidea tra $P$ e $P_0$. Inoltre $T$ è l'*unico* polinomio di grado $<= 2$ che gode di questa proprietà.

*Caso particolare.* Se il centro è l'origine $P_0 = (0, 0)$, $T$ prende il nome di *polinomio di MacLaurin*.

#nota-esame(titolo: "Nota d'esame — Polinomi di Taylor di grado 2 (appelli 2020–2025)")[
  Nel calcolo di $T(x, y)$ ricordati che il fattore $1/2$ moltiplica *solo le derivate pure* $(partial^2 f)/(partial x^2)$ e $(partial^2 f)/(partial y^2)$, mentre il termine misto $(partial^2 f)/(partial x partial y)(P_0)(x - x_0)(y - y_0)$ ha coefficiente $1$ (somma dei due termini uguali per Schwarz). Per sviluppi in $(0, 0)$ di prodotti/rapporti (es. $e^(2x) (2+7y)/(1+2y)$) conviene spesso moltiplicare gli sviluppi notevoli di Analisi 1 troncati al grado $2$ invece di derivare (es. appelli 17 feb 2020 e 11 giu 2025)!
]

==== Forma matriciale compatta

*Premessa algebrica.* Data una matrice simmetrica $A = mat(a, b; b, c)$ e un vettore colonna $P = vec(x, y)$, il prodotto matrice-vettore seguito dal prodotto scalare con $P$ genera una forma quadratica di grado $2$:

$ A P = mat(a, b; b, c) vec(x, y) = vec(a x + b y, b x + c y) => (A P) dot P = vec(a x + b y, b x + c y) dot vec(x, y) = a x^2 + 2 b x y + c y^2 $

*Scrittura vettoriale di Taylor.* Posti $P = (x, y)$ e $P_0 = (x_0, y_0)$, con incremento $P - P_0 = (x - x_0, y - y_0)$, il polinomio di Taylor al secondo ordine assume la forma compatta:

$ T(P) = f(P_0) + nabla f(P_0) dot (P - P_0) + 1/2 (H f(P_0)(P - P_0)) dot (P - P_0) $

e lo sviluppo di Taylor diventa:

$ f(P) = T(P) + o(|P - P_0|^2) quad (P -> P_0) $

*Generalità dimensionale.* Questa espressione rispecchia formalmente la formula scalare in una variabile (con $nabla f$ al posto di $f'$ e $H f$ al posto di $f''$) e *vale in qualunque dimensione*: in $RR^3$, ad esempio, $nabla f(P_0)$ è un vettore a $3$ componenti e $H f(P_0)$ è una matrice $3 times 3$.

==== Esempio svolto

Si scriva il polinomio di Taylor di grado $2$ centrato in $P_0 = (1, 4)$ della funzione $f(x, y) = sqrt(x)(1 + sqrt(y))$.

*Valore nel punto e derivate prime:*

$ f(1, 4) = sqrt(1)(1 + sqrt(4)) = 3 $

$ (partial f) / (partial x)(x, y) = (1 + sqrt(y)) / (2 sqrt(x)) => (partial f) / (partial x)(1, 4) = (1 + sqrt(4)) / (2 sqrt(1)) = 3/2 $

$ (partial f) / (partial y)(x, y) = sqrt(x) / (2 sqrt(y)) => (partial f) / (partial y)(1, 4) = sqrt(1) / (2 sqrt(4)) = 1/4 $

*Derivate seconde:*

$ (partial^2 f) / (partial x^2)(x, y) = - (1 + sqrt(y)) / (4 x^(3/2)) => (partial^2 f) / (partial x^2)(1, 4) = - 3/4 $

$ (partial^2 f) / (partial x partial y)(x, y) = 1 / (4 sqrt(x) sqrt(y)) => (partial^2 f) / (partial x partial y)(1, 4) = 1/8 $

$ (partial^2 f) / (partial y^2)(x, y) = - sqrt(x) / (4 y^(3/2)) => (partial^2 f) / (partial y^2)(1, 4) = - 1/32 $

*Polinomio risultante.* Sostituendo i sei valori calcolati e applicando il fattore $1/2$ alle sole derivate pure, si ottiene:

$ T(x, y) = 3 + 3/2 (x - 1) + 1/4 (y - 4) - 3/8 (x - 1)^2 + 1/8 (x - 1)(y - 4) - 1/64 (y - 4)^2 $

Pertanto vale lo sviluppo $f(x, y) = T(x, y) + o((x - 1)^2 + (y - 4)^2)$ per $(x, y) -> (1, 4)$.
