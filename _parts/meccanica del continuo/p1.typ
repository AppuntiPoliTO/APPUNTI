#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Meccanica del continuo

La meccanica del continuo descrive il comportamento di un corpo solido a livello locale, definendo in ogni punto lo stato di tensione, lo stato di deformazione e le leggi di equilibrio e costitutive che li collegano. Questa formulazione generalizza la teoria tecnica della trave a geometrie e stati di sollecitazione tridimensionali arbitrari.

== Concetto di tensore

Un *tensore* è un ente matematico che rappresenta una grandezza fisica in modo intrinseco, indipendente dal sistema di riferimento cartesiano scelto, le cui componenti si trasformano secondo leggi algebriche lineari definite al ruotare della terna di riferimento. In meccanica si incontrano tensori di diverso ordine:
- *ordine 0 (scalari)*: individuati da un solo numero (temperatura $T$, massa, energia elastica specifica $u$);
- *ordine 1 (vettori)*: individuati da $3$ componenti in un riferimento 3D (forza $bold(F)$, spostamento $bold(u)$, vettore tensione $bold(t)$);
- *ordine 2 (matrici $3 times 3$)*: individuati da $9$ componenti (tensore delle tensioni $bold(sigma)$, tensore delle deformazioni $bold(epsilon)$, tensore d'inerzia);
- *ordine 4*: caratterizzati da $3^4 = 81$ componenti, come i tensori elastici $D_(i j h k)$ ed $E_(i j h k)$ della legge di Hooke generalizzata.

#domanda-esame(numero: 20)[Definire il vettore tensione e spiegare perché non basta a descrivere lo stato di tensione; introdurre il tensore degli sforzi, la reciprocità (Cauchy) e le giaciture principali.]
== Stato di tensione e tensore degli sforzi

Consideriamo un corpo continuo in equilibrio sotto l'azione di forze esterne e immaginiamo di sezionarlo con un piano passante per un punto generico $P$, individuato dal versore normale uscente $bold(n)$. Su un intorno superficiale di area $Delta A$ attorno a $P$, la porzione rimossa esercita una forza risultante $Delta bold(R)$; si definisce *vettore tensione* (o *tensione di Cauchy*) il limite del rapporto tra forza risultante e area al tendere di questa a zero:

$ bold(t) = lim_(Delta A arrow.r 0) (Delta bold(R)) / (Delta A) $

Il vettore tensione $bold(t)$ giace in generale in una direzione obliqua rispetto al piano di sezione e si scompone in tre componenti rispetto alla giacitura considerata: una *tensione normale* $sigma$, diretta lungo la normale $bold(n)$, e due *tensioni tangenziali* $tau$, giacenti nel piano della superficie $Delta A$.

Il solo vettore tensione non è sufficiente a descrivere lo stato di tensione nel punto $P$, perché esso dipende non solo dalla posizione del punto ma anche dall'orientazione della superficie di taglio:

$ bold(t) = bold(t) (bold(n), P) $

Al variare della giacitura passante per $P$ variano dunque il modulo, la direzione e le componenti normale e tangenziale di $bold(t)$. Per caratterizzare completamente lo stato tensionale in $P$ occorre conoscere come $bold(t)$ si trasforma al variare di $bold(n)$, ossia conoscere il vettore tensione su tre piani mutuamente ortogonali passanti per $P$.

=== Tetraedro di Cauchy e tensore delle tensioni

Per ricavare la legge di trasformazione del vettore tensione al variare della giacitura, si analizza l'equilibrio di un volume elementare a forma di tetraedro nell'intorno del punto $P$.

#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    Isoliamo un *tetraedro di Cauchy*, ottenuto intersecando i tre piani coordinati cartesiani $x, y, z$ con un piano obliquo di area infinitesima $dif A$ e normale uscente $bold(n) = vec(n_x, n_y, n_z)$. Le aree delle tre facce coordinate sono le proiezioni di $dif A$, ossia $dif A_x = n_x dif A$, $dif A_y = n_y dif A$ e $dif A_z = n_z dif A$, dove $n_x, n_y, n_z$ sono i coseni direttori di $bold(n)$.
  ],
  [
    #include "../../figs/meccanica-del-continuo/materiale-c9-p1-01.typ" /* figura materiale-c9-p1-01, pagina 6: Tetraedro elementare di Cauchy nel punto P con assi cartesiani x, y, z, faccia obliqua di  */
  ],
)

Indichiamo con $bold(t)_x, bold(t)_y, bold(t)_z$ i vettori tensione agenti sulle tre facce coordinate (le cui normali uscenti sono dirette lungo $-x, -y, -z$) e con $bold(Phi)_V$ il vettore delle forze di volume per unità di volume. L'equilibrio alla traslazione del tetraedro si scrive:

$ bold(t) dif A + bold(t)_x dif A_x + bold(t)_y dif A_y + bold(t)_z dif A_z + bold(Phi)_V dif V = bold(0) $

Sulle tre facce negative i vettori tensione hanno verso opposto a quello delle componenti cartesiane definite sulle facce positive, per cui $bold(t)_x = - vec(sigma_(x x), tau_(x y), tau_(x z))$, $bold(t)_y = - vec(tau_(y x), sigma_(y y), tau_(y z))$ e $bold(t)_z = - vec(tau_(z x), tau_(z y), sigma_(z z))$. Nel passaggio al limite di tetraedro infinitesimo, le forze di volume $bold(Phi)_V dif V$ variano come il cubo delle dimensioni lineari mentre le forze di superficie variano come il quadrato; il termine di volume è quindi un infinitesimo di ordine superiore e risulta trascurabile. Sostituendo le relazioni tra le aree e dividendo per $dif A$ si ottengono le *formule di Cauchy*:

$
  t_x &= sigma_(x x) n_x + tau_(y x) n_y + tau_(z x) n_z \
  t_y &= tau_(x y) n_x + sigma_(y y) n_y + tau_(z y) n_z \
  t_z &= tau_(x z) n_x + tau_(y z) n_y + sigma_(z z) n_z
$

In forma matriciale, il legame lineare tra la normale $bold(n)$ e il vettore tensione $bold(t)$ assume l'espressione compatta del *teorema di Cauchy*:

$ bold(t) = bold(sigma) bold(n) quad arrow.r.l.double quad vec(t_x, t_y, t_z) = mat(sigma_(x x), tau_(y x), tau_(z x); tau_(x y), sigma_(y y), tau_(z y); tau_(x z), tau_(y z), sigma_(z z)) vec(n_x, n_y, n_z) $

La matrice $bold(sigma)$ è il *tensore delle tensioni* (o *tensore degli sforzi*) nel punto $P$: le sue nove componenti cartesiane descrivono integralmente lo stato tensionale in $P$ e consentono di determinare il vettore tensione su qualunque giacitura $bold(n)$.

#fig-safe(
  include "../../figs/meccanica-del-continuo/materiale-c9-p1-04.typ",
  max-h: 4.8cm,
  caption: [Cubetto elementare 3D nel punto $P$: tutte le nove componenti cartesiane del tensore $bold(sigma)$ sulle tre facce positive $+x, +y, +z$.],
)

#nota-attenzione(titolo: "Attenzione — Convenzione degli indici")[
  Nelle componenti $tau_(i j)$ il primo indice $i$ individua la normale alla faccia su cui agisce la tensione, mentre il secondo indice $j$ indica la direzione della tensione stessa. Una componente è positiva se agisce su una faccia con normale concorde all'asse coordinato ed è diretta nel verso positivo dell'asse corrispondente (oppure entrambi concordi ai versi negativi).
]

=== Reciprocità delle tensioni tangenziali

#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    Consideriamo un cubetto elementare infinitesimo di spigoli $dif x, dif y, dif z$ centrato in $P$. Nell'ipotesi di #ipotesi[assenza di coppie di volume distribuite], imponiamo l'equilibrio alla rotazione del cubetto rispetto all'asse $x$ passante per $P$. Le uniche componenti che generano momento attorno a $x$ sono le tensioni tangenziali $tau_(y z)$, agenti sulle facce normali a $y$ di area $dif A_y = dif x dif z$ con braccio complessivo $dif y$, e le tensioni $tau_(z y)$, agenti sulle facce normali a $z$ di area $dif A_z = dif x dif y$ con braccio $dif z$:
  ],
  [
    #include "../../figs/meccanica-del-continuo/materiale-c9-p1-03.typ"
  ],
)

$ sum M_x = 0 quad ==> quad tau_(y z) dif A_y dif y - tau_(z y) dif A_z dif z = 0 quad ==> quad tau_(y z) (dif x dif y dif z) = tau_(z y) (dif x dif y dif z) $

Semplificando il volume elementare $dif x dif y dif z$ e ripetendo l'equilibrio alla rotazione attorno agli assi $y$ e $z$, si ottiene la *proprietà di reciprocità delle tensioni tangenziali* (o *simmetria di Cauchy*):

$ tau_(x y) = tau_(y x), quad tau_(x z) = tau_(z x), quad tau_(y z) = tau_(z y) $

Il tensore delle tensioni è pertanto una matrice reale e simmetrica, individuata in un generico riferimento cartesiano da sole *sei componenti indipendenti* (tre tensioni normali e tre tensioni tangenziali):

$ bold(sigma) = mat(sigma_(x x), tau_(x y), tau_(x z); tau_(x y), sigma_(y y), tau_(y z); tau_(x z), tau_(y z), sigma_(z z)) $

=== Componenti normale e tangenziale su una giacitura

Noto il tensore $bold(sigma)$ in $P$ e fissata una giacitura di normale unitaria $bold(n)$, il vettore tensione è $bold(t) = bold(sigma) bold(n)$. La sua componente normale $sigma_N$ si ottiene proiettando $bold(t)$ lungo $bold(n)$, mentre il modulo della componente tangenziale $sigma_T$ nel piano della giacitura segue dal teorema di Pitagora:

$
  sigma_N &= bold(t)^T bold(n) = bold(n)^T bold(sigma) bold(n) \
  sigma_T &= sqrt(bold(t)^T bold(t) - sigma_N^2)
$

_Nota: in uno stato di trazione monoassiale caratterizzato dalla sola $sigma_(x x) != 0$, su una giacitura inclinata di $45 degree$ rispetto all'asse $x$ ($bold(n) = vec(sqrt(2) \/ 2, sqrt(2) \/ 2, 0)$) si ricava $sigma_N = sigma_T = sigma_(x x) \/ 2$, valore massimo della tensione tangenziale in trazione semplice._

=== Direzioni e tensioni principali

Esiste sempre una particolare terna ortogonale di giaciture passanti per $P$, dette *giaciture principali*, le cui normali individuano le *direzioni principali* $p_1, p_2, p_3$, sulle quali le tensioni tangenziali si annullano ($tau_(i j) = 0$ per $i != j$). Su ciascuna giacitura principale il vettore tensione è puramente normale e parallelo a $bold(n)$, ossia $bold(t) = sigma_p bold(n)$, dove $sigma_p$ indica una generica *tensione principale*.

Uguagliando tale condizione alla relazione di Cauchy $bold(t) = bold(sigma) bold(n)$, si ottiene l'autoproblema in forma canonica:

$ (bold(sigma) - sigma_p bold(I)) bold(n) = bold(0) $

Il sistema lineare omogeneo ammette soluzioni non banali $bold(n) != bold(0)$ se e solo se si annulla il determinante della matrice dei coefficienti, condizione che definisce l'*equazione caratteristica*:

$ det (bold(sigma) - sigma_p bold(I)) = 0 quad ==> quad sigma_p^3 - I_1 sigma_p^2 + I_2 sigma_p - I_3 = 0 $

I coefficienti $I_1, I_2, I_3$ sono gli *invarianti dello stato di tensione*, in quanto mantengono lo stesso valore in qualunque sistema di riferimento cartesiano:

$
  I_1 &= "tr" (bold(sigma)) = sigma_(x x) + sigma_(y y) + sigma_(z z) \
  I_2 &= sigma_(x x) sigma_(y y) + sigma_(y y) sigma_(z z) + sigma_(x x) sigma_(z z) - tau_(x y)^2 - tau_(y z)^2 - tau_(x z)^2 \
  I_3 &= det (bold(sigma)) = sigma_(x x) sigma_(y y) sigma_(z z) + 2 tau_(x y) tau_(y z) tau_(x z) - sigma_(x x) tau_(y z)^2 - sigma_(y y) tau_(x z)^2 - sigma_(z z) tau_(x y)^2
$

_Nota mnemonica:_ $I_2 = "tr"(bold(C)_sigma)$ coincide con la somma dei tre determinanti dei minori principali $2 times 2$ del tensore $bold(sigma)$.

#nota[
  Poiché il tensore $bold(sigma)$ è reale e simmetrico, il teorema spettrale garantisce che le tre radici $sigma_1, sigma_2, sigma_3$ (tensioni principali) siano sempre reali e che gli autovettori associati $bold(p)_1, bold(p)_2, bold(p)_3$ (direzioni principali) formino una terna ortonormale. Le tensioni principali includono i valori massimo e minimo assoluti della tensione normale al variare di tutte le giaciture passanti per $P$.
]

Sostituendo ciascun autovalore $sigma_i$ nell'autoproblema $(bold(sigma) - sigma_i bold(I)) bold(p)_i = bold(0)$ e imponendo la condizione di normalizzazione $bold(p)_i^T bold(p)_i = 1$, si determinano i versori delle direzioni principali. Raccogliendoli come colonne nella matrice ortogonale $bold(P) = mat(bold(p)_1, bold(p)_2, bold(p)_3)$, il tensore nel riferimento principale $p_1 p_2 p_3$ risulta diagonale:

$ bold(sigma)_(1 2 3) = bold(P)^T bold(sigma)_(x y z) bold(P) = mat(sigma_1, 0, 0; 0, sigma_2, 0; 0, 0, sigma_3) $

#domanda-esame(numero: 21)[Scrivere le equazioni indefinite di equilibrio del continuo (con opportuno disegno).]
== Equazioni indefinite di equilibrio del continuo

_Integrazione (non presente nelle slide):_ per garantire l'equilibrio statico in ogni punto interno del continuo al variare spaziale del campo di tensione, imponiamo l'equilibrio alla traslazione di un parallelepipedo elementare infinitesimo di spigoli $dif x, dif y, dif z$ centrato in $P$. Poiché le componenti di tensione variano con continuità nello spazio, tra due facce opposte distanti $dif x, dif y, dif z$ ciascuna componente subisce un incremento del primo ordine espresso dallo sviluppo di Taylor arrestato alla derivata prima.

Considerando la direzione $x$, sulle due facce di area $dif y dif z$ agiscono $-sigma_(x x)$ e $sigma_(x x) + (partial sigma_(x x)) / (partial x) dif x$; sulle due facce di area $dif x dif z$ agiscono $-tau_(y x)$ e $tau_(y x) + (partial tau_(y x)) / (partial y) dif y$; sulle due facce di area $dif x dif y$ agiscono $-tau_(z x)$ e $tau_(z x) + (partial tau_(z x)) / (partial z) dif z$. A tali forze superficiali si somma la componente $Phi_(V x) dif x dif y dif z$ della forza di volume agente sul volume elementare.

#fig-safe(include "../../figs/meccanica-del-continuo/materiale-c9-p1-02.typ", max-h: 6.5cm) /* figura materiale-c9-p1-02: Cubetto elementare di spigoli $dif x$, $dif y$, $dif z$ centrato in P con terna $x, y, z$  */

Imponendo la somma nulla delle forze lungo l'asse $x$ si ottiene:

$
  &(sigma_(x x) + (partial sigma_(x x)) / (partial x) dif x - sigma_(x x)) dif y dif z + (tau_(y x) + (partial tau_(y x)) / (partial y) dif y - tau_(y x)) dif x dif z \
  &+ (tau_(z x) + (partial tau_(z x)) / (partial z) dif z - tau_(z x)) dif x dif y + Phi_(V x) dif x dif y dif z = 0
$

Semplificando i termini opposti, dividendo per il volume elementare $dif x dif y dif z$ e ripetendo il bilancio lungo gli assi $y$ e $z$ (tenendo conto della reciprocità $tau_(i j) = tau_(j i)$), si ricavano le *equazioni indefinite di equilibrio* del continuo (o *equazioni di Cauchy*):

$
  (partial sigma_(x x)) / (partial x) + (partial tau_(x y)) / (partial y) + (partial tau_(x z)) / (partial z) + Phi_(V x) &= 0 \
  (partial tau_(x y)) / (partial x) + (partial sigma_(y y)) / (partial y) + (partial tau_(y z)) / (partial z) + Phi_(V y) &= 0 \
  (partial tau_(x z)) / (partial x) + (partial tau_(y z)) / (partial y) + (partial sigma_(z z)) / (partial z) + Phi_(V z) &= 0
$

#nota[
  Le tre equazioni indefinite di equilibrio coinvolgono le sei componenti indipendenti del tensore delle tensioni: il problema statico del continuo tridimensionale è quindi intrinsecamente iperstatico (tre equazioni in sei incognite) e richiede, per la soluzione completa, l'aggiunta delle equazioni di congruenza cinematica e del legame costitutivo del materiale.
]
