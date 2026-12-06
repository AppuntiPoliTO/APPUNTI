#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Continuità, derivate parziali e direzionali

=== Limiti lungo curve non rettilinee

L'esempio $f(x, y) = (x y) / (x^2 + y^2)$ mostra che un limite può non esistere perché la funzione assume valori diversi su rette distinte. In $RR^2$, tuttavia, neppure la convergenza allo stesso valore lungo *tutte* le rette per un punto garantisce l'esistenza del limite.

Si consideri la funzione:

$ f(x, y) = (x^2 y) / (x^4 + y^2), quad D = RR^2 without {(0, 0)} $

Sugli assi coordinati ($x = 0$ oppure $y = 0$, esclusa l'origine) il numeratore si annulla, quindi $f(x, 0) = f(0, y) = 0$: se $lim_((x, y) -> (0, 0)) f(x, y)$ esiste, deve valere $0$.

*Comportamento sulle rette per l'origine.* Lungo la retta generica $y = m x$ (con $x != 0$) si ottiene:

$ f(x, m x) = (x^2 dot m x) / (x^4 + m^2 x^2) = (m x) / (x^2 + m^2) $

Per $x -> 0$, il rapporto tende a $0$ per qualunque pendenza $m in RR$: la funzione converge a $0$ lungo tutte le rette passanti per l'origine.

*Restrizione alla parabola $y = x^2$.* Valutando la funzione lungo la curva parabolica $y = x^2$ (con $x != 0$), si trova invece un valore costante non nullo:

$ f(x, x^2) = x^4 / (x^4 + x^4) = 1 / 2 $

Avvicinandosi a $(0, 0)$ lungo questa parabola la funzione vale costantemente $1 / 2$.

Per l'unicità del limite, $lim_(P -> (0, 0)) f(P)$ *non esiste*. In $RR$ ci si avvicina a un punto solo da destra o da sinistra; in $RR^2$ esistono infiniti percorsi curvilinei oltre alle rette.

#mappa-decisionale([Mappa decisionale 1 — Come affrontare un limite in $RR^2$])[
  + *Sostituzione diretta:* se $f$ è continua nel punto (funzione elementare con denominatore $!= 0$, argomento log $> 0$, radicando $>= 0$), il limite coincide col valore $f(P_0)$.
  + *Restrizioni per dimostrare la NON esistenza:* prova nell'ordine *assi* ($x=0$, $y=0$), *fasci di rette* ($y = m x$), *curve paraboliche* ($y = k x^2$ o $x = k y^2$). Se ottieni due valori diversi o un risultato dipendente da $m$ o $k$, il limite *non esiste*.
  + *Maggiorazione o coordinate polari (esistenza):* se tutte le restrizioni danno lo stesso candidato $ell$, maggiora $|f(x, y) - ell| <= g(|P - P_0|) -> 0$ oppure passa in polari $(x - x_0 = rho cos theta, y - y_0 = rho sin theta)$ cercando una stima *uniforme rispetto a $theta$*.
]

=== Funzioni continue

Il concetto di continuità si formula mediante il limite esattamente come in una variabile, e si estende senza modifiche da $RR^2$ a $RR^3$ e $RR^n$.

*Definizione.* Siano $D subset.eq RR^2$, $f: D -> RR$ e $P_0 = (x_0, y_0) in D$. A differenza della definizione di limite, qui $P_0$ deve appartenere a $D$ per poter valutare $f(P_0)$. Si dice che $f$ è *continua* in $P_0$ se:

$ lim_(P -> P_0) f(P) = f(P_0), quad "ossia" quad lim_((x, y) -> (x_0, y_0)) f(x, y) = f(x_0, y_0) $

Esplicitando la definizione $epsilon$-$delta$ di limite, la continuità in $P_0 in D$ equivale a richiedere che:

$ forall epsilon > 0, exists delta > 0 : quad P in D " e " |P - P_0| <= delta ==> |f(P) - f(P_0)| <= epsilon $

*Proprietà ed esempi.* Poiché tutte le proprietà dei limiti restano valide in più variabili, valgono tutte le proprietà algebriche delle funzioni continue. Se $f$ e $g$ sono continue, risultano continue ovunque siano definite:
- *combinazioni algebriche:* $f plus.minus g$, $f dot g$, $f / g$ (dove $g != 0$) e $f^g$;
- *funzioni elementari:* tutte le funzioni costruite componendo esponenziali, logaritmi, potenze e funzioni trigonometriche, come $e^(x - y) cos(x y)$ o $log(y - e^(2 x))$, sono continue sul rispettivo dominio naturale.

=== Calcolo differenziale

==== Derivate parziali

Siano $D subset.eq RR^2$, $f: D -> RR$ e $P_0 = (x_0, y_0)$ un #ipotesi[punto interno] a $D$. L'ipotesi di punto interno garantisce l'esistenza di un intorno circolare centrato in $P_0$ interamente contenuto in $D$.

*Riduzione a una variabile.* Fissando l'ordinata a $y = y_0$, si ottiene la restrizione $x |-> f(x, y_0)$, funzione della sola variabile $x$. Poiché $P_0$ è interno a $D$, al variare di $x$ in un intorno di $x_0$ il segmento di punti $(x, y_0)$ resta dentro il disco contenuto in $D$, quindi $f(x, y_0)$ è definita almeno in un intorno di $x_0$.

*Definizione.* Si dice che $f$ è *derivabile parzialmente rispetto a $x$* in $P_0$ se la funzione di una variabile $x |-> f(x, y_0)$ è derivabile in $x_0$, cioè se esiste ed è finito il limite del rapporto incrementale:

$ (partial f) / (partial x)(x_0, y_0) = lim_(x -> x_0) (f(x, y_0) - f(x_0, y_0)) / (x - x_0) = lim_(h -> 0) (f(x_0 + h, y_0) - f(x_0, y_0)) / h $

Il valore di tale limite è la *derivata parziale* di $f$ rispetto a $x$ in $P_0$, indicata equivalentemente con $(partial f) / (partial x)(x_0, y_0)$, $partial_x f(x_0, y_0)$ oppure $D_x f(x_0, y_0)$.

In modo simmetrico, bloccando $x = x_0$, la *derivata parziale rispetto a $y$* in $P_0$ è la derivata ordinaria in $y_0$ della funzione $y |-> f(x_0, y)$:

$ (partial f) / (partial y)(x_0, y_0) = lim_(h -> 0) (f(x_0, y_0 + h) - f(x_0, y_0)) / h $

purché il limite esista finito. È un *errore di notazione* scrivere $(dif f) / (dif x)(x_0, y_0)$ (riservato a funzioni di una variabile) oppure $f'(x_0, y_0)$ (ambiguo perché non specifica la variabile di derivazione).

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Significato geometrico.* I grafici delle restrizioni $x |-> f(x, y_0)$ e $y |-> f(x_0, y)$ sono due curve tracciate sulla superficie $z = f(x, y)$ passanti per $(x_0, y_0, f(x_0, y_0))$. Le derivate parziali $(partial f) / (partial x)(x_0, y_0)$ e $(partial f) / (partial y)(x_0, y_0)$ rappresentano i *coefficienti angolari* (pendenze) delle rette tangenti a tali curve nel punto.
  ],
  [
    #img-flag("appunti_an2-c1-p3-04", pagina: 6, src: "page_5_image_0.jpg", kind: "diagram", desc: "Grafico 3D negli assi x, y, z della superficie z = f(x, y) sopra il dominio D nel piano xy; punto P_0 = (x_0, y_0) sul piano xy e punto (x_0, y_0, f(x_0, y_0)) sulla superficie; le due curve sezione z = f(x, y_0) (nel piano y = y_0) e z = f(x_0, y) (nel piano x = x_0) tracciate sulla superficie e le rispettive rette tangenti in (x_0, y_0, f(x_0, y_0)) con coefficienti angolari ∂f/∂x(x_0, y_0) e ∂f/∂y(x_0, y_0)")
  ],
)

#v(0.8em)

*Segno e monotonia lungo gli assi.* Poiché le derivate parziali sono derivate ordinarie lungo le rette degli assi, il loro segno descrive la variazione locale di $f$ in quelle due direzioni: $(partial f) / (partial x)(x_0, y_0) > 0$ implica che $f$ cresce uscendo da $P_0$ nel verso $+x$, mentre $(partial f) / (partial y)(x_0, y_0) > 0$ indica crescita nel verso $+y$.

==== Calcolo delle derivate parziali

Per calcolare $(partial f) / (partial x)$ si applicano le regole di derivazione di una variabile trattando $y$ come una *costante*; analogamente, nel calcolo di $(partial f) / (partial y)$ si tratta $x$ come costante.

- *Logaritmo:* per $f(x, y) = log(x^2 - y)$ si ha $(partial f) / (partial x) = (2 x) / (x^2 - y)$ e $(partial f) / (partial y) = -1 / (x^2 - y)$.
- *Funzione composta trigonometrica:* per $f(x, y) = sin(x^2 - y^3)$ si ottiene $(partial f) / (partial x) = 2 x cos(x^2 - y^3)$ e $(partial f) / (partial y) = -3 y^2 cos(x^2 - y^3)$.
- *Esponenziale:* per $f(x, y) = e^(x y)$ risultano $(partial f) / (partial x) = y e^(x y)$ e $(partial f) / (partial y) = x e^(x y)$.

*Estensione a $RR^3$ e $RR^n$.* Una funzione $f: D subset.eq RR^3 -> RR$ possiede tre derivate parziali — $(partial f) / (partial x)$, $(partial f) / (partial y)$, $(partial f) / (partial z)$ — ciascuna definita incrementando una sola coordinata e tenendo costanti le altre due. Ad esempio, in un punto interno $(x_0, y_0, z_0)$:

$ (partial f) / (partial z)(x_0, y_0, z_0) = lim_(h -> 0) (f(x_0, y_0, z_0 + h) - f(x_0, y_0, z_0)) / h $

Così, per $f(x, y, z) = x y^2 sin(x z)$ si calcolano:

$ (partial f) / (partial x) = y^2 sin(x z) + x y^2 z cos(x z), quad (partial f) / (partial y) = 2 x y sin(x z), quad (partial f) / (partial z) = x^2 y^2 cos(x z) $

==== Derivabilità parziale e continuità

In una variabile, l'esistenza della derivata in un punto implica necessariamente la continuità nel punto stesso. In dimensione $n >= 2$, invece, *l'esistenza delle derivate parziali non implica la continuità*.

Si consideri la funzione definita su tutto $RR^2$:

$ f(x, y) = cases(
  (x y) / (x^2 + y^2) & "se " (x, y) != (0, 0),
  0 & "se " (x, y) = (0, 0),
) $

Sugli assi coordinati la funzione è identicamente nulla: $f(x, 0) = 0$ per ogni $x$ e $f(0, y) = 0$ per ogni $y$. Derivando queste restrizioni costanti, entrambe le derivate parziali nell'origine esistono e valgono zero:

$ (partial f) / (partial x)(0, 0) = lr(dif / (dif x) f(x, 0) bar.v)_(x = 0) = 0, quad (partial f) / (partial y)(0, 0) = lr(dif / (dif y) f(0, y) bar.v)_(y = 0) = 0 $

Tuttavia, lungo la bisettrice $y = x$ ($x != 0$) vale $f(x, x) = 1 / 2$. Il limite $lim_((x, y) -> (0, 0)) f(x, y)$ non esiste (e non può coincidere con $f(0, 0) = 0$), quindi $f$ *non è continua* nell'origine pur avendo entrambe le derivate parziali in $(0, 0)$.

#nota-attenzione(titolo: "Trappola d'esame — Derivate parziali vs continuità e differenziabilità")[
  In $RR^n$ ($n >= 2$), *l'esistenza delle derivate parziali (e persino di tutte le derivate direzionali) NON implica né la continuità né la differenziabilità*. Le derivate parziali esplorano solo gli assi $x$ e $y$, ignorando le infinite altre curve di avvicinamento a $P_0$.
]

==== Derivate direzionali

Per studiare la variazione di $f$ lungo una retta qualunque occorre generalizzare le derivate parziali sostituendo gli assi con un versore arbitrario. Indicati con $arrow(i) = (1, 0)$ e $arrow(j) = (0, 1)$ i versori degli assi, il punto incrementato $(x_0 + h, y_0)$ si scrive $P_0 + h arrow(i)$, quindi la derivata parziale rispetto a $x$ assume la forma vettoriale:

$ (partial f) / (partial x)(P_0) = lim_(h -> 0) (f(P_0 + h arrow(i)) - f(P_0)) / h $

*Definizione.* Siano $f: D subset.eq RR^2 -> RR$, $P_0 = (x_0, y_0)$ interno a $D$, e $arrow(v) = (alpha, beta)$ un *versore*, ovvero un vettore di modulo unitario ($|arrow(v)| = 1$, cioè $alpha^2 + beta^2 = 1$). Se esiste finito il limite:

$ (partial f) / (partial arrow(v))(P_0) = lim_(h -> 0) (f(P_0 + h arrow(v)) - f(P_0)) / h $

esso si chiama *derivata direzionale* di $f$ in $P_0$ nella direzione $arrow(v)$.

*Interpretazione geometrica e casi particolari.* Il numero $(partial f) / (partial arrow(v))(P_0)$ indica la pendenza della retta tangente al grafico di $f$ nella sezione verticale parallela al versore $arrow(v)$. Nei casi particolari $arrow(v) = arrow(i)$ e $arrow(v) = arrow(j)$ si ritrovano esattamente le due derivate parziali: $(partial f) / (partial arrow(i)) = (partial f) / (partial x)$ e $(partial f) / (partial arrow(j)) = (partial f) / (partial y)$.

*Esempio di calcolo dalla definizione.* Si calcoli la derivata direzionale nell'origine $P_0 = (0, 0)$ di $f(x, y) = 2 x + y e^x$ (definita su $D = RR^2$) lungo il versore $arrow(v) = (sqrt(3) / 2, 1 / 2)$, di norma unitaria poiché $(sqrt(3) / 2)^2 + (1 / 2)^2 = 1$. Poiché $(0, 0) + h arrow(v) = (sqrt(3) / 2 h, 1 / 2 h)$ e $f(0, 0) = 0$, si ha:

$ (partial f) / (partial arrow(v))(0, 0) = lim_(h -> 0) (f(sqrt(3) / 2 h, 1 / 2 h) - f(0, 0)) / h = lim_(h -> 0) (2 dot sqrt(3) / 2 h + 1 / 2 h e^(sqrt(3) / 2 h)) / h $

Semplificando il fattore $h != 0$ e passando al limite per $h -> 0$ si ottiene:

$ (partial f) / (partial arrow(v))(0, 0) = lim_(h -> 0) (sqrt(3) + 1 / 2 e^(sqrt(3) / 2 h)) = sqrt(3) + 1 / 2 $

*Informazione sul segno.* Poiché $(partial f) / (partial arrow(v))(0, 0) = sqrt(3) + 1 / 2 > 0$, la funzione $f$ è localmente crescente quando ci si sposta dall'origine nel verso individuato dal versore $arrow(v)$. Nel seguito verranno introdotti strumenti differenziali che permettono di calcolare le derivate direzionali senza valutare ogni volta il limite del rapporto incrementale.
