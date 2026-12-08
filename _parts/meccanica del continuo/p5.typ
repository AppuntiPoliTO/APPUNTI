#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#domanda-esame(numero: 23)[Descrivere il problema elastico in generale.]
== Il problema elastico generale

Determinare la risposta meccanica di un continuo tridimensionale soggetto a forze di volume, carichi superficiali e vincoli significa trovare in ogni punto del dominio $V$ lo stato di tensione, lo stato di deformazione e il campo di spostamenti. Nelle ipotesi di #ipotesi[piccoli spostamenti e comportamento lineare elastico], il problema elastico generale presenta *15 funzioni incognite* delle coordinate $(x, y, z)$:

- 6 componenti indipendenti del tensore delle tensioni $bold(sigma)$: $sigma_(x x), sigma_(y y), sigma_(z z), tau_(x y), tau_(x z), tau_(y z)$;
- 6 componenti indipendenti del tensore delle deformazioni $bold(epsilon)$: $epsilon_(x x), epsilon_(y y), epsilon_(z z), gamma_(x y), gamma_(x z), gamma_(y z)$;
- 3 componenti del vettore spostamento $bold(u)$: $u, v, w$.

Per determinarle univocamente occorrono *15 equazioni*, ripartite in tre gruppi:

- *equazioni indefinite di equilibrio* (3 equazioni differenziali alle derivate parziali): legano le derivate delle tensioni alle forze di volume $(Phi_(V x), Phi_(V y), Phi_(V z))$, imponendo l'equilibrio del volumetto infinitesimo;
- *equazioni di congruenza cinematica* (6 equazioni differenziali): esprimono le deformazioni tramite le derivate prime di $(u, v, w)$, garantendo continuità senza vuoti né compenetrazioni;
- *equazioni costitutive o legge di Hooke* (6 equazioni algebriche): legano deformazioni e tensioni tramite le costanti elastiche del materiale.

Il sistema si completa con le *condizioni al contorno* sulla frontiera $S = S_f union S_u$: su $S_f$ sono assegnate le tensioni superficiali esterne (tramite il teorema di Cauchy), su $S_u$ gli spostamenti vincolati. Equilibrio e congruenza valgono per qualunque continuo; solo le 6 equazioni costitutive introducono le proprietà fisiche del materiale e chiudono il problema.

#domanda-esame(numero: 24)[Introdurre la matrice dei coefficienti elastici e scrivere la legge di Hooke.]
== Legame costitutivo e legge di Hooke

Per caratterizzare il comportamento elastico di un materiale si applicano separatamente le singole componenti di tensione e si misurano le deformazioni prodotte.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nella prova di trazione monoassiale su un materiale isotropo, in campo _lineare elastico_ (tratto iniziale $O A$ della curva $sigma$-$epsilon$), la dilatazione assiale è proporzionale alla tensione applicata tramite il *modulo di elasticità normale* (o *di Young*) $E$:
    $ epsilon_(x x) = sigma_(x x) / E $
  ],
  [
    #fig-safe(image("../../figs/materiale-c9-p5-01.jpg")) /* figura materiale-c9-p5-01, pagina 3: Diagramma tensione-deformazione $sigma$-$epsilon$ della prova di trazione: mantenere gli a */
  ],
)

Applicando invece la sola $sigma_(y y)$ o $sigma_(z z)$, si misura lungo $x$ una contrazione trasversale regolata dal *coefficiente di Poisson* $nu$, pari a $- (nu \/ E) sigma_(y y)$ e $- (nu \/ E) sigma_(z z)$, mentre le tensioni tangenziali non producono dilatazioni. Per sovrapposizione degli effetti, valida nell'ipotesi di #ipotesi[comportamento lineare elastico], si ottengono le tre dilatazioni:

$
  epsilon_(x x) &= 1 / E sigma_(x x) - nu / E sigma_(y y) - nu / E sigma_(z z) \
  epsilon_(y y) &= - nu / E sigma_(x x) + 1 / E sigma_(y y) - nu / E sigma_(z z) \
  epsilon_(z z) &= - nu / E sigma_(x x) - nu / E sigma_(y y) + 1 / E sigma_(z z)
$

Ciascuno scorrimento angolare è proporzionale alla sola tensione tangenziale corrispondente tramite il *modulo di elasticità tangenziale* $G$:

$ gamma_(x y) = 1 / G tau_(x y), quad gamma_(x z) = 1 / G tau_(x z), quad gamma_(y z) = 1 / G tau_(y z) $

Un materiale descritto da tali relazioni si dice *lineare* (proporzionalità causa-effetto), *elastico* (deformazione reversibile allo scarico) e *isotropo* (proprietà identiche in tutte le direzioni).

=== Matrice dei coefficienti elastici

Raccogliendo le sei componenti indipendenti nei vettori colonna ${epsilon} = (epsilon_(x x), epsilon_(y y), epsilon_(z z), gamma_(x y), gamma_(x z), gamma_(y z))^T$ e ${sigma} = (sigma_(x x), sigma_(y y), sigma_(z z), tau_(x y), tau_(x z), tau_(y z))^T$, la legge di Hooke si scrive in *forma diretta* e in *forma inversa*:

$ {epsilon} = [D] {sigma} quad (epsilon_(i j) = D_(i j h k) sigma_(h k)), quad {sigma} = [E] {epsilon} quad (sigma_(i j) = E_(i j h k) epsilon_(h k)) $

La matrice $6 times 6$ $[D]$ è il *tensore di deformabilità* (o cedevolezza), mentre $[E] = [D]^(-1)$ è il *tensore di elasticità* (o rigidezza).

Nel caso generale di *materiale anisotropo* (es. schiume metalliche), i tensori del quarto ordine $D_(i j h k)$ ed $E_(i j h k)$ hanno $3^4 = 81$ componenti; la simmetria di $bold(sigma)$ e $bold(epsilon)$ le riduce a $6 times 6 = 36$, e la simmetria delle matrici ($D_(r s) = D_(s r)$) a *21 coefficienti elastici indipendenti*. Le simmetrie interne del materiale riducono ulteriormente tali costanti:

- *materiale ortotropo* (es. compositi): ha tre piani di simmetria ortogonali; lungo le direzioni principali di ortotropia $1, 2, 3$ tensioni normali e tangenziali si disaccoppiano e restano *9* coefficienti indipendenti ($E_1, E_2, E_3, nu_(2 1), nu_(3 1), nu_(3 2), G_(1 2), G_(1 3), G_(2 3)$):
  $
    [D] = mat(
      1 / E_1, - nu_(2 1) / E_2, - nu_(3 1) / E_3, 0, 0, 0;
      , 1 / E_2, - nu_(3 2) / E_3, 0, 0, 0;
      , , 1 / E_3, 0, 0, 0;
      , , , 1 / G_(1 2), 0, 0;
      , , , , 1 / G_(1 3), 0;
      "simm.", , , , , 1 / G_(2 3)
    )
  $
- *materiale isotropo* (es. metalli e polimeri non caricati): le proprietà non dipendono dalla direzione e i parametri indipendenti si riducono a *2* soli ($E$ e $nu$), poiché $G$ è fissato da:
  $ G = E / (2 (1 + nu)) $

Per un #ipotesi[materiale lineare elastico e isotropo], la matrice di deformabilità $[D]$ e la sua inversa $[E]$ assumono quindi la forma esplicita:

$
  [D] = 1 / E mat(
    1, -nu, -nu, 0, 0, 0;
    -nu, 1, -nu, 0, 0, 0;
    -nu, -nu, 1, 0, 0, 0;
    0, 0, 0, 2 (1 + nu), 0, 0;
    0, 0, 0, 0, 2 (1 + nu), 0;
    0, 0, 0, 0, 0, 2 (1 + nu)
  )
$

$
  [E] = E / ((1 + nu) (1 - 2 nu)) mat(
    1 - nu, nu, nu, 0, 0, 0;
    nu, 1 - nu, nu, 0, 0, 0;
    nu, nu, 1 - nu, 0, 0, 0;
    0, 0, 0, (1 - 2 nu) / 2, 0, 0;
    0, 0, 0, 0, (1 - 2 nu) / 2, 0;
    0, 0, 0, 0, 0, (1 - 2 nu) / 2
  )
$

=== Direzioni principali ed effetto termico

In un materiale isotropo, poiché le dilatazioni dipendono solo dalle tensioni normali e gli scorrimenti solo da quelle tangenziali, un riferimento $p_1 p_2 p_3$ principale per le tensioni ($tau_(i j) = 0$) lo è anche per le deformazioni ($gamma_(i j) = 0$) e viceversa. In presenza di una variazione uniforme di temperatura $Delta T = T - T_0$, alla quota meccanica si somma la dilatazione termica isotropa $epsilon_(i i)^T = alpha Delta T$ (con $alpha$ in $degree "C"^(-1)$ e $gamma_(i j)^T = 0$), ossia ${epsilon} = {epsilon}_"mec" + {epsilon}_"th"$; nel riferimento principale $p_1 p_2 p_3$ la legge di Hooke completa è:

$
  vec(epsilon_1, epsilon_2, epsilon_3) = mat(
    1 / E, - nu / E, - nu / E;
    - nu / E, 1 / E, - nu / E;
    - nu / E, - nu / E, 1 / E
  ) vec(sigma_1, sigma_2, sigma_3) + vec(alpha (T - T_0), alpha (T - T_0), alpha (T - T_0))
$

#nota-attenzione(titolo: "Attenzione — Limiti della relazione tra E, G e ν")[La relazione $G = E \/ (2 (1 + nu))$ e la coincidenza delle direzioni principali di tensione e deformazione valgono solo per materiali isotropi. Inoltre, dalla matrice $[E]$ segue che deve essere $nu < 0.5$: al limite $nu = 0.5$ il materiale è incomprimibile.]
