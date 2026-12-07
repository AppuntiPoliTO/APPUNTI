#import "../template.typ": *
#import "@preview/cetz:0.3.4"
#show: conf

#let col-vel = rgb("#991b1b")
#let col-forza = rgb("#1d4ed8")
#let col-quota = luma(85)

#let freccia-cap8(p1, p2, col: black, spessore: 1.05pt) = {
  draw.line(
    p1,
    p2,
    stroke: (paint: col, thickness: spessore),
    mark: (end: ">", fill: col, stroke: col),
  )
}

#let corpo-circolare(centro, raggio: 0.9) = {
  draw.circle(centro, radius: raggio, fill: luma(238), stroke: 1pt + black)
}

= Analisi dimensionale, vorticità, regimi di moto e strato limite

== Vorticità e campi irrotazionali

=== Il vettore vorticità

#domanda-esame(numero: 1)[Come viene detto il rotore della velocità? Quale entità fisica rappresenta?]

Il tensore gradiente di velocità $nabla arrow(u)$ può essere sempre scomposto nella somma di una parte simmetrica $bold(D)$ (tensore velocità di deformazione, $D_(i j) = D_(j i)$) e di una parte antisimmetrica $bold(Omega)$ (tensore di vorticità, $Omega_(i j) = -Omega_(j i)$):

$ nabla arrow(u) = bold(D) + bold(Omega) $

Poiché $bold(Omega)$ è un tensore del secondo ordine antisimmetrico in 3D, ha elementi diagonali nulli e solo 3 componenti indipendenti. È quindi conveniente descrivere la rotazione locale del fluido mediante il *vettore vorticità* $arrow(omega)$, definito come il rotore del campo di velocità (in componenti indiciali $omega_i = epsilon_(i j k) (partial u_k) / (partial x_j)$):

$
  arrow(omega) = nabla times arrow(u)
  = mat(
      delim: "|",
      hat(i), hat(j), hat(k);
      display(partial / (partial x_1)), display(partial / (partial x_2)), display(partial / (partial x_3));
      u_1, u_2, u_3
    )
  = vec(
      display((partial u_3) / (partial x_2) - (partial u_2) / (partial x_3)),
      display((partial u_1) / (partial x_3) - (partial u_3) / (partial x_1)),
      display((partial u_2) / (partial x_1) - (partial u_1) / (partial x_2))
    )
$

le cui componenti coincidono (a meno di un fattore $1 slash 2$) con i termini indipendenti della parte antisimmetrica $bold(Omega)$.

- *Significato fisico:* le componenti $(omega_1, omega_2, omega_3)$ misurano la velocità angolare locale di rotazione delle particelle fluide attorno ai tre assi coordinati — pari al doppio della velocità angolare media locale e rilevabile idealmente inserendo una piccola *crocetta* solida nel fluido: se il campo ha vorticità non nulla, le forze sbilanciate sui bracci la portano a ruotare. Questi moti rotazionali locali trattengono energia cinetica sottraendola al trasporto medio di massa lungo il flusso.
- *Vorticità e linee di corrente:* un campo con vorticità non nulla non presenta necessariamente linee di corrente curve o chiuse (vortici su grande scala). Ad esempio, nei moti rettilinei paralleli di taglio (come i flussi di Couette o di Poiseuille tra due piastre piane o in un condotto), le linee di corrente sono rettilinee e parallele, ma il gradiente trasversale di velocità (es. $(partial u_1) / (partial x_2) eq.not 0$) genera una vorticità $omega_3 eq.not 0$.

=== Potenziale della velocità ed equazione di Laplace

#domanda-esame(numero: 36)[Qual è la condizione che definisce un campo di moto irrotazionale? Quali sono le implicazioni matematiche sull'equazione di Navier–Stokes?]

Si considera un #ipotesi[fluido incomprimibile a densità costante] ($rho = "cost"$, per cui $nabla dot arrow(u) = 0$). Si assume che la vorticità del campo fluido sia ovunque nulla:

$ arrow(omega) = nabla times arrow(u) = arrow(0) $

Il campo di moto è dunque *irrotazionale* (le particelle fluide traslano e si deformano senza ruotare) e gode della proprietà (in domini semplicemente connessi) per cui la velocità è esprimibile come gradiente di una funzione scalare $Phi(arrow(x), t)$ nello spazio e nel tempo detta *potenziale di velocità*:

$ arrow(u) = nabla Phi(arrow(x), t) $

Sostituendo $arrow(u) = nabla Phi$ nel vincolo di incomprimibilità $nabla dot arrow(u) = 0$, si ottiene che il potenziale soddisfa l'*equazione di Laplace*:

$ nabla dot (nabla Phi) = nabla^2 Phi = 0 $

=== Semplificazione delle equazioni del moto e teorema di Bernoulli generalizzato

Vediamo come si semplifica l'equazione di Navier-Stokes per un fluido incomprimibile in moto irrotazionale:

$ (partial arrow(u)) / (partial t) + (arrow(u) dot nabla) arrow(u) = - 1 / rho nabla p + arrow(g) + nu nabla^2 arrow(u) $

Si assume che la forza di volume gravitazionale (per $arrow(g)$ uniforme) sia conservativa, con $psi$ potenziale gravitazionale:

$ arrow(g) = - nabla psi quad ; quad psi = - arrow(g) dot arrow(x) $

- *Termine convettivo (non lineare):* per l'identità vettoriale di Lamb-Gromeka, indicando con $u = |arrow(u)|$ il modulo della velocità, si può esprimere come
  $ (arrow(u) dot nabla) arrow(u) = nabla (1 / 2 u^2) + arrow(omega) times arrow(u) $
  Poiché il campo è irrotazionale ($arrow(omega) = arrow(0)$), il termine si riduce a $(arrow(u) dot nabla) arrow(u) = nabla (1 slash 2 thin u^2)$.

- *Termine viscoso:* sostituendo il potenziale di velocità e sfruttando la linearità degli operatori differenziali (che commutano):
  $
    nu nabla^2 arrow(u) &= nu nabla^2 (nabla Phi) = nu nabla (nabla^2 Phi) \
    "ma" quad nabla^2 Phi &= nabla dot nabla Phi = nabla dot arrow(u) = 0
  $
  Il termine viscoso è quindi identicamente nullo ($nu nabla^2 arrow(u) = arrow(0)$) a causa dell'incomprimibilità ($rho = "cost"$), senza bisogno di ipotizzare che il fluido sia ideale ($nu = 0$).

Sostituendo queste semplificazioni nell'equazione di Navier-Stokes e raccogliendo i gradienti (sfruttando $rho = "cost"$), si ottiene:

$ (partial arrow(u)) / (partial t) + nabla (1 / 2 u^2 + p / rho + psi) = arrow(0) $

- *Caso stazionario:* assumendo $(partial arrow(u)) / (partial t) = arrow(0)$, l'equazione di Navier-Stokes si riduce a
  $
    (arrow(u) dot nabla) arrow(u) &= - 1 / rho nabla p + arrow(g) + cancel(nu nabla^2 arrow(u)) \
    nabla (1 / 2 u^2) &= - 1 / rho nabla p - nabla psi
  $
  Moltiplicando per $rho = "cost"$, si ottiene il *teorema di Bernoulli generalizzato* (campi irrotazionali stazionari):
  $ nabla (underbrace(1 / 2 rho u^2 + p + rho psi, cal(H))) = arrow(0) quad ==> quad cal(H) = "cost" quad "in tutto il campo" $

A differenza del teorema di Bernoulli classico per flussi rotazionali (in cui $cal(H)$ è costante solo lungo una singola linea di corrente), nei campi irrotazionali stazionari $cal(H)$ assume lo stesso valore in tutto il dominio fluido e il problema cinematico è interamente linearizzato ($nabla^2 Phi = 0$), consentendo la sovrapposizione delle soluzioni.

== Analisi dimensionale e teorema $Pi$

#domanda-esame(numero: 23)[Enunciare il teorema Π (pi-greco). Applicarlo alla forza di resistenza esercitata da un fluido su un corpo solido.]

=== Teorema di Buckingham

Il *teorema $Pi$* (o *teorema di Buckingham*) è un risultato generale dell'analisi dimensionale, non ristretto alla meccanica dei fluidi. Supponiamo che una grandezza fisica osservata $a$ dipenda da $n$ parametri di controllo indipendenti $a_1, a_2, dots.h, a_n$:
$
  a = f_1 (a_1, a_2, dots.h, a_n)
$
Le grandezze coinvolte fanno capo a $r$ dimensioni fondamentali indipendenti $d_1, d_2, dots.h, d_r$ (quali lunghezza $L$, tempo $T$, massa $M$, temperatura $Theta$, ecc.), esprimibili tramite $r$ dei parametri di controllo (con $n >= r$).

Il teorema $Pi$ stabilisce che la legge fisica può essere riscritta in forma *adimensionale* esprimendo la grandezza osservata adimensionalizzata $Pi$ (costruita combinando $a$ con $r$ parametri di controllo) come funzione di soli $n - r$ gruppi adimensionali indipendenti $Pi_1, Pi_2, dots.h, Pi_(n - r)$ formati a partire dai parametri di controllo:
$
  Pi = f_2 (Pi_1, Pi_2, dots.h, Pi_(n - r))
$

#block(sticky: true)[I vantaggi principali sono:]
- la riduzione del numero di variabili indipendenti del problema da $n$ a $n - r$;
- l'individuazione di parametri adimensionali $Pi_i$ dotati di preciso significato fisico;
- l'indipendenza della legge dalla scelta arbitraria delle unità di misura.

#nota[
  Il teorema $Pi$ individua i gruppi adimensionali ma non fornisce alcuna informazione a priori sulla forma della relazione funzionale $f_2$: quest'ultima deve essere determinata e verificata mediante prove sperimentali o simulazioni.
]

Nel seguito il teorema viene applicato dapprima al caso storico dell'esplosione di Taylor e poi alla forza di resistenza aerodinamica esercitata da un fluido su un corpo solido.

=== Esempio di Taylor: espansione di un'esplosione

Una celebre applicazione storica del teorema $Pi$ è dovuta a G. I. Taylor durante la Seconda Guerra Mondiale. A partire da una serie di fotografie dei primi test atomici statunitensi, corredate ciascuna da una scala geometrica e dall'istante temporale $t$ successivo alla detonazione, era possibile misurare il raggio della palla di fuoco $r_f (t)$ e stimare così l'energia rilasciata dalla bomba.

#block(breakable: false)[
  Taylor ipotizzò che il raggio $r_f$ dipendesse esclusivamente dall'energia $E$ liberata dall'esplosione, dalla densità indisturbata dell'aria ambiente $rho_0$ e dal tempo $t$:
  $
    r_f = f(E, rho_0, t)
  $
]
#block(breakable: false)[
  Le dimensioni fisiche delle grandezze coinvolte nelle $r = 3$ dimensioni fondamentali indipendenti ($M, L, T$) sono:
  $
    [r_f] = L, quad [E] = M L^2 T^(-2), quad [rho_0] = M L^(-3), quad [t] = T
  $
]
Avendo $n = 3$ parametri di controllo e $r = 3$ dimensioni indipendenti, risulta $n - r = 0$: il raggio adimensionalizzato $Pi_(r_f)$ non dipende da alcun parametro e deve essere una costante $R^*$:
$
  Pi_(r_f) = (r_f) / (E^alpha rho_0^beta t^gamma) = R^* = "cost"
$
#block(breakable: false)[
  Imponendo l'omogeneità dimensionale $r_f prop E^alpha rho_0^beta t^gamma$:
  $
    [L] = (M L^2 T^(-2))^alpha (M L^(-3))^beta T^gamma = M^(alpha + beta) L^(2 alpha - 3 beta) T^(gamma - 2 alpha)
  $
]

si ottiene il sistema lineare negli esponenti:
#align(center)[$
  cases(
    alpha + beta = 0,
    2 alpha - 3 beta = 1,
    gamma - 2 alpha = 0
  )
  quad arrow.r quad
  cases(
    alpha = -beta,
    -2 beta - 3 beta = 1,
    gamma = 2 alpha
  )
  quad arrow.r quad
  cases(
    alpha = 1/5,
    beta = -1/5,
    gamma = 2/5
  )
$]

La legge di espansione del raggio risulta quindi:
$
  r_f (t) = R^* ((E t^2) / rho_0)^(1/5) = R^* (E / rho_0)^(1/5) t^(2/5)
$
o equivalentemente, confrontando istanti successivi dalle fotografie:
$
  (r_f (t_2)) / ((E t_2^2) / rho_0)^(1/5) = dots.h = (r_f (t_1)) / ((E t_1^2) / rho_0)^(1/5) = R^*
$

#block(breakable: false)[
  Per verificare il modello e determinare $E$ dai dati sperimentali $(t_i, r_f (t_i))$, si applica il logaritmo alla relazione ottenuta:
  $
    ln r_f = ln [ R^* (E / rho_0)^(1/5) ] + 2/5 ln t
  $
]
In un diagramma logaritmico ($ln r_f$ in funzione di $ln t$), la relazione rappresenta una *retta* di pendenza nota pari a $2 slash 5$. L'allineamento dei punti fotografici lungo una retta di pendenza $2 slash 5$ conferma la validità delle ipotesi dimensionali; nota la densità dell'aria $rho_0$ (e la costante $R^*$ di ordine unitario), dall'intercetta della retta si ricava l'energia $E$ dell'esplosione.

=== Coefficienti di resistenza aerodinamica

Applichiamo il teorema $Pi$ al flusso esterno stazionario attorno a un corpo circolare (sfera o cilindro indefinito) di diametro $D$, investito da una corrente uniforme di velocità $U_infinity$ diretta lungo il versore $hat(i)$, in un fluido newtoniano incomprimibile di densità $rho$ e viscosità dinamica $mu$. La forza di resistenza aerodinamica (*drag*) è la proiezione della forza totale $arrow(F)$ nella direzione della corrente: $F_"D" = arrow(F) dot hat(i)$.

#block(breakable: false)[
  #grid(
    columns: (1.05fr, 0.95fr),
    column-gutter: 1em,
    align: (left + horizon, center + horizon),
    [
      Ipotizziamo la dipendenza da $n = 4$ parametri di controllo indipendenti:
      $
        F_"D" = f(U_infinity, rho, mu, D)
      $
      le cui dimensioni fondamentali ($r = 3$: $M, L, T$) sono:
      $
        [U_infinity] = L / T, quad [rho] = M / L^3, quad [mu] = M / (L T), quad [D] = L
      $
    ],
    [#canvas(length: 1cm, {
      import draw: *
      circle((3.8, 0.0), radius: 0.9, fill: luma(235), stroke: none)
      circle((3.8, 0.0), radius: 0.9, stroke: 1pt)
      line((0.0, 0.8), (2.0, 0.8), mark: (end: ">"), stroke: (paint: rgb("#991b1b"), thickness: 0.85pt))
      line((0.0, 0.0), (2.0, 0.0), mark: (end: ">"), stroke: (paint: rgb("#991b1b"), thickness: 0.85pt))
      line((0.0, -0.8), (2.0, -0.8), mark: (end: ">"), stroke: (paint: rgb("#991b1b"), thickness: 0.85pt))
      line((2.9, -1.35), (4.7, -1.35), stroke: (paint: luma(80), thickness: 0.65pt))
      line((2.9, -1.48), (2.9, -1.22), stroke: (paint: luma(80), thickness: 0.65pt))
      line((4.7, -1.48), (4.7, -1.22), stroke: (paint: luma(80), thickness: 0.65pt))
      line((7.0, 1.45), (7.0, 0.0), stroke: (paint: luma(120), thickness: 0.7pt, dash: "dashed"))
      line((3.8, 0.0), (7.0, 1.45), mark: (end: ">"), stroke: (paint: black, thickness: 1.1pt))
      line((3.8, 0.0), (7.0, 0.0), mark: (end: ">"), stroke: (paint: rgb("#1d4ed8"), thickness: 1.2pt))
      line((5.9, -1.35), (7.0, -1.35), mark: (end: ">"), stroke: (paint: luma(50), thickness: 0.85pt))
      content((0.0, 1.05), text(size: 10pt)[$U_infinity$], anchor: "south-west")
      content((0.0, -1.05), text(size: 10pt)[$rho, mu$], anchor: "north-west")
      content((3.8, -1.5), text(size: 10pt)[$D$], anchor: "north")
      content((6.85, 1.55), text(size: 10pt)[$arrow(F)$], anchor: "south")
      content((5.4, -0.15), text(size: 10pt)[$F_D$], anchor: "north")
      content((6.45, -1.5), text(size: 10pt)[$hat(i)$], anchor: "north")
    })],
  )
]

Poiché $n - r = 4 - 3 = 1$, esiste un solo parametro adimensionale indipendente costruibile con $(U_infinity, rho, mu, D)$. Adimensionalizzando $mu$ tramite $(rho, U_infinity, D)$ si trova $[rho^(-1) U_infinity^(-1) D^(-1) mu] = 1$, il cui reciproco definisce il *numero di Reynolds*:
$
  "Re" = (rho U_infinity D) / mu = (U_infinity D) / nu, quad "con " nu = mu / rho
$

#block(sticky: true)[La forza di resistenza può essere adimensionalizzata in due modi equivalenti:]
- rispetto alla scala inerziale (per una sfera, utilizzando $D^2$ oppure l'area frontale $A = pi D^2 slash 4 = pi a^2$; per un cilindro indefinito si scala la forza per unità di apertura $F'_D$ con $1 slash 2 thin rho U_infinity^2 D$):
  $
    C_"D" = (F_"D") / (1 slash 2 thin rho U_infinity^2 D^2) = C_"D" ("Re")
  $
- rispetto alla scala viscosa (particolarmente espressiva a bassi $"Re"$, con $k = 1 slash 2 thin "Re" thin C_"D"$):
  $
    k = (F_"D") / (mu U_infinity D) = k("Re")
  $
  Nel regime di Stokes, trattato più avanti, si userà la scala viscosa basata sul raggio $a = D slash 2$, cioè $K = F_"D" slash (mu U_infinity a) = 2 k$: il valore $K = 6 pi$ della sfera corrisponde quindi a $k = 3 pi$.

Si osservi il ruolo della densità $rho$: esprimendo la viscosità tramite quella cinematica $nu = mu slash rho$ ($[nu] = L^2 T^(-1)$), per descrivere il campo di velocità adimensionalizzato $arrow(u) slash U_infinity$ (oppure la forza per unità di massa $F_"D" slash rho$, avente dimensioni $[F_"D" slash rho] = L^4 T^(-2)$ prive di $M$) intervengono soltanto $n = 3$ parametri di controllo $(U_infinity, D, nu)$ in $r = 2$ dimensioni indipendenti ($L, T$). Da $n - r = 1$ discende nuovamente il solo numero di Reynolds $"Re" = U_infinity D slash nu$: in un #ipotesi[fluido newtoniano a densità costante] ($"Ma" <= 0.3$), $rho$ non aggiunge parametri adimensionali indipendenti, ma entra in $F_"D"$ unicamente come fattore di scala dimensionale (qualora invece $rho$ vari per effetti di comprimibilità, come discusso subito sotto, subentra un secondo gruppo indipendente e si ha $C_"D" ("Re", "Ma")$).

=== Limiti di validità: fluidi non newtoniani e numero di Mach

#block(sticky: true)[La dipendenza dal solo numero di Reynolds poggia su due ipotesi restrittive:]
- *Comportamento newtoniano:* gli sforzi di taglio dipendono linearmente dal gradiente di velocità (velocità di deformazione) attraverso un'unica costante di viscosità $mu$. Per fluidi non newtoniani intervengono ulteriori parametri reologici.
- *Densità costante (incomprimibilità):* assumere $rho = "cost"$ equivale a considerare infinita la velocità di propagazione delle onde acustiche ($c arrow.r infinity$). Se si ammette la comprimibilità (dilatazione delle particelle fluide), occorre introdurre tra i parametri di controllo anche la velocità del suono $c$ ($[c] = L slash T$):
  $
    F_"D" = f(U_infinity, rho, mu, D, c)
  $
  Con $n = 5$ e $r = 3$, si hanno $n - r = 2$ parametri adimensionali indipendenti:
  $
    C_"D" = C_"D" ("Re", "Ma"), quad "Ma" = U_infinity / c
  $
  dove $"Ma"$ è il *numero di Mach*. Gli effetti di comprimibilità risultano trascurabili per bassi numeri di Mach, tipicamente $"Ma" lt.eq 0.3$ (in aria fino a velocità di circa $100 div 110 thin "m/s"$), regime in cui il flusso può essere trattato come incomprimibile.

== Interpretazione fisica del numero di Reynolds

#domanda-esame(numero: 24)[Che cos'è il numero di Reynolds? Qual è il suo significato fisico?]

#block(breakable: false)[
  Per interpretare fisicamente il numero di Reynolds si esamina l'ordine di grandezza dei termini nell'equazione di Navier-Stokes per fluido incomprimibile (omettendo il termine gravitazionale):
  $
    rho (partial arrow(u)) / (partial t) + underbrace(rho (arrow(u) dot nabla) arrow(u), rho U_infinity^2 slash D) = -nabla p + underbrace(mu nabla^2 arrow(u), mu U_infinity slash D^2)
  $
]

#block(sticky: true)[Assumendo $U_infinity$ e $D$ come scale caratteristiche di velocità e lunghezza e $tau tilde.op D slash U_infinity$ come scala temporale convettiva:]
- il termine instazionario ha ordine $|rho thin partial arrow(u) slash partial t| tilde.op rho U_infinity slash (D slash U_infinity) = rho U_infinity^2 slash D$, uguale a quello del termine convettivo;
- il termine convettivo (trasporto di quantità di moto per inerzia) ha ordine $|rho (arrow(u) dot nabla) arrow(u)| tilde.op rho U_infinity^2 slash D$;
- il gradiente di pressione $-nabla p$ non impone qui una scala indipendente (a differenza dei moti in condotta guidati da una caduta di pressione imposta);
- il termine diffusivo (dissipazione viscosa) ha ordine $|mu nabla^2 arrow(u)| tilde.op mu U_infinity slash D^2$.

#block(breakable: false)[
  Confrontando l'ordine di grandezza del termine convettivo con quello del termine diffusivo (con $nu = mu slash rho$) si ottiene:
  $
    "Re" & = "convezione" / "diffusione" = (rho U_infinity^2 slash D) / (mu U_infinity slash D^2) = (rho U_infinity D) / mu = (U_infinity D) / nu \
         & = U_infinity / (nu slash D) = "velocità convettiva" / "velocità diffusiva"
  $
]

Il numero di Reynolds misura quindi l'importanza relativa della convezione rispetto alla diffusione viscosa: a densità costante, tutta la dinamica del fluido nasce dalla competizione tra questi due meccanismi. Per $"Re" << 1$ la diffusione domina e il termine convettivo — che è il termine *non lineare* dell'equazione — diventa di secondo ordine; se tale termine è assente o trascurabile (come per geometria nel moto di Poiseuille o a bassissimo $"Re"$), la dinamica è lineare e il campo è necessariamente laminare.

Al contrario, per $"Re"$ elevati (es. $"Re" tilde.op 10^5$) il termine convettivo non lineare diventa dominante e conferisce al fluido un'autonomia dinamica rispetto alle condizioni al contorno: pur in presenza di forzanti stazionarie, insorgono prima oscillazioni periodiche autonome (distacco alternato di vortici per $"Re" > 40$) e poi il regime turbolento, caratterizzato dalla capacità del campo di moto di svincolarsi da una risposta univoca e stazionaria alle condizioni al contorno.

#nota[
  Un campo di moto retto da dinamica lineare è necessariamente laminare, ma un campo di moto laminare non ha necessariamente dinamica lineare (ad esempio, nel flusso attorno a un cilindro per $"Re" approx 5 div 40$, le bolle di ricircolo coinvolgono effetti non lineari pur restando stazionarie e laminari).
]

=== Diffusione molecolare, convezione e scale caratteristiche

L'equazione della quantità di moto contiene dunque due meccanismi fisici distinti e antagonisti:
- *Diffusione molecolare* (termine viscoso): legata all'agitazione caotica delle molecole su scala microscopica, che trasmette quantità di moto per attrito interno.
- *Convezione di grande scala* (termine inerziale): associata al trasporto coerente di volumi macroscopici di fluido da parte del campo di moto.

Fissata la scala geometrica caratteristica con il raggio del corpo $a$ e la scala delle velocità con la velocità indisturbata $U_infinity$, il tempo caratteristico con cui un'informazione si propaga nel dominio fluido può essere valutato secondo i due diversi meccanismi:
$
  t_"conv" = a / U_infinity, quad t_"diff" = a^2 / nu
$
Il tempo convettivo $t_"conv"$ è il tempo impiegato da una particella fluida per percorrere la distanza $a$; il tempo diffusivo $t_"diff"$ misura invece il tempo necessario affinché la quantità di moto si diffonda per viscosità sulla medesima distanza $a$.

A seconda delle scale del problema, $t_"conv"$ e $t_"diff"$ possono differire di molti ordini di grandezza oppure risultare comparabili:
- *Scale macroscopiche ordinarie*: in aria ($nu approx 1.5 times 10^(-5) "m"^2 slash "s"$), per un corpo con $a = 1 "m"$ investito da una corrente a $U_infinity = 1 "m/s"$, si ottiene $t_"conv" = 1 "s"$ contro $t_"diff" = a^2 slash nu approx 7 times 10^4 "s"$ (circa $18$ ore). Il trasporto convettivo è estremamente più rapido della diffusione molecolare.
- *Microscale*: riducendo la dimensione a $a = 1 "mm" = 10^(-3) "m"$ (per cui $a^2 = 10^(-6) "m"^2$) e considerando velocità dell'ordine di $U_infinity = 1 "mm/s" = 10^(-3) "m/s"$, si ha $t_"conv" = 1 "s"$ e $t_"diff" approx 0.07 "s"$. A queste scale (ad esempio in tubi capillari o attorno a microparticelle) i fenomeni diffusivi risultano più rapidi ed efficaci di quelli convettivi.

In modo del tutto equivalente è possibile definire a posteriori una *velocità caratteristica diffusiva*:
$
  U_"diff" = a / t_"diff" = nu / a
$
Il rapporto tra la velocità convettiva $U_"conv" = U_infinity$ e la velocità diffusiva $U_"diff"$ (così come il rapporto inverso dei rispettivi tempi caratteristici) definisce il numero di Reynolds basato sul raggio:
$
  "Re"_a = U_"conv" / U_"diff" = t_"diff" / t_"conv" = (U_infinity a) / nu
$
Il numero di Reynolds sintetizza quindi il peso relativo tra effetti inerziali (convettivi) ed effetti viscosi (diffusivi).

== Moto attorno a un corpo e formazione della scia

=== Richiamo: transizione nei flussi interni ed esperimento di Reynolds

#grid(
  columns: 2,
  gutter: 1em,
  [Nel moto stazionario in condotta cilindrica di diametro $D$ (soluzione analitica esatta di Poiseuille dell'equazione di Navier-Stokes), il campo di velocità possiede un'unica componente assiale $u_z (r)$ (con $u_r = u_theta = 0$), pressione lineare lungo $z$ e sforzo tangenziale $tau_(r z)(r)$. Il carattere *laminare* della soluzione si riconosce matematicamente dalla stazionarietà e dall'annullamento identico delle componenti trasversali.],
  [#canvas(length: 1cm, {
    import draw: *

    line((-0.3, 0), (8.3, 0), stroke: (dash: "dash-dotted", thickness: 0.7pt, paint: gray.darken(25%)))

    line((4.6, -1.58), (4.6, 1.58), stroke: (dash: "dashed", thickness: 0.6pt, paint: gray.darken(20%)))
    line((6.0, -1.58), (6.0, 1.58), stroke: (dash: "dashed", thickness: 0.6pt, paint: gray.darken(20%)))

    line((3.2, 0.9), (4.425, 0.9), mark: (end: "stealth"), stroke: (thickness: 0.8pt, paint: c-vel))
    line((3.2, 0.6), (5.3, 0.6), mark: (end: "stealth"), stroke: (thickness: 0.8pt, paint: c-vel))
    line((3.2, 0.3), (5.825, 0.3), mark: (end: "stealth"), stroke: (thickness: 0.8pt, paint: c-vel))
    line((3.2, 0), (6.0, 0), mark: (end: "stealth"), stroke: (thickness: 0.8pt, paint: c-vel))
    line((3.2, -0.3), (5.825, -0.3), mark: (end: "stealth"), stroke: (thickness: 0.8pt, paint: c-vel))
    line((3.2, -0.6), (5.3, -0.6), mark: (end: "stealth"), stroke: (thickness: 0.8pt, paint: c-vel))
    line((3.2, -0.9), (4.425, -0.9), mark: (end: "stealth"), stroke: (thickness: 0.8pt, paint: c-vel))

    bezier((3.2, -1.2), (3.2, 1.2), (6.9333, -0.4), (6.9333, 0.4), stroke: (thickness: 1.1pt, paint: rgb("#8a2b16")))

    line((3.2, 0.9), (1.55, 0.9), mark: (end: "stealth"), stroke: (thickness: 0.75pt, paint: rgb("#2d6a36")))
    line((3.2, 0.6), (2.1, 0.6), mark: (end: "stealth"), stroke: (thickness: 0.75pt, paint: rgb("#2d6a36")))
    line((3.2, 0.3), (2.65, 0.3), mark: (end: "stealth"), stroke: (thickness: 0.75pt, paint: rgb("#2d6a36")))
    line((3.2, -0.3), (2.65, -0.3), mark: (end: "stealth"), stroke: (thickness: 0.75pt, paint: rgb("#2d6a36")))
    line((3.2, -0.6), (2.1, -0.6), mark: (end: "stealth"), stroke: (thickness: 0.75pt, paint: rgb("#2d6a36")))
    line((3.2, -0.9), (1.55, -0.9), mark: (end: "stealth"), stroke: (thickness: 0.75pt, paint: rgb("#2d6a36")))
    line((3.2, 1.2), (1.0, 1.2), mark: (end: "stealth"), stroke: (thickness: 0.85pt, paint: rgb("#2d6a36")))
    line((3.2, -1.2), (1.0, -1.2), mark: (end: "stealth"), stroke: (thickness: 0.85pt, paint: rgb("#2d6a36")))

    line((3.2, 0), (1.0, 1.2), stroke: (thickness: 1.05pt, paint: rgb("#2d6a36")))
    line((3.2, 0), (1.0, -1.2), stroke: (thickness: 1.05pt, paint: rgb("#2d6a36")))

    for i in range(0, 23) {
      let x = 0.25 + i * 0.35
      line((x, 1.2), (x - 0.22, 1.42), stroke: (thickness: 0.55pt, paint: gray.darken(30%)))
      line((x, -1.2), (x - 0.22, -1.42), stroke: (thickness: 0.55pt, paint: gray.darken(30%)))
    }

    line((0.0, 1.2), (8.0, 1.2), stroke: 1.1pt)
    line((0.0, -1.2), (8.0, -1.2), stroke: 1.1pt)

    line((3.2, -1.6), (3.2, 1.9), mark: (end: "stealth"), stroke: 0.9pt)
    line((6.6, 0.5), (7.6, 0.5), mark: (end: "stealth"), stroke: (thickness: 0.9pt, paint: rgb("#8a2b16")))
    line((2.28, -0.20), (3.16, -0.03), mark: (end: "stealth"), stroke: (thickness: 0.5pt, paint: rgb("#2d6a36")))

    content((3.2, 1.98), text(size: 8.5pt)[$r$], anchor: "south")
    content((8.4, 0), text(size: 8.5pt)[$z$], anchor: "west")

    content((4.6, -1.68), text(size: 8pt, fill: rgb("#8a2b16"))[$u_d = u_0 / 2$], anchor: "north")
    content((6.0, -1.68), text(size: 8pt, fill: rgb("#8a2b16"))[$u_0$], anchor: "north")

    content((1.0, 1.62), text(size: 8pt, fill: rgb("#2d6a36"))[$tau_("rz")(R) = (G R)/2$], anchor: "south")
    content((2.25, -0.22), text(size: 8pt, fill: rgb("#2d6a36"))[$tau_("rz") = 0$], anchor: "east")
    content((7.1, 0.6), text(size: 8pt, fill: rgb("#8a2b16"))[moto], anchor: "south")
  })],
)

Al variare del numero di Reynolds $"Re" = U D slash nu$ (con $U$ velocità media e $nu$ viscosità cinematica), per valori moderati ($"Re" approx 500 div 1500$) il profilo parabolico mantiene la propria forma e il moto assorbe le perturbazioni. Superata una soglia critica, il flusso diventa instabile: compaiono in modo intermittente volumi turbolenti localizzati (*patch*), trasportati a valle, in cui il profilo laminare è distrutto da fluttuazioni temporali e trasversali. Al crescere di $"Re"$, tali regioni si estendono rapidamente fino a rendere turbolento l'intero flusso in condotta.

Questa distinzione fu evidenziata dallo storico *esperimento di Reynolds*: iniettando un filo di colorante al centro della condotta, esso avanza in filamenti netti e ordinati in regime laminare, mentre in regime turbolento si disperde subito fino a occupare tutta la sezione. Nei flussi in condotta esiste quindi un numero di Reynolds critico ($"Re"_c approx 2300$, come visto nel capitolo sull'energia meccanica) oltre il quale il moto diventa turbolento: dopo una fase intermittente la turbolenza finisce per interessare l'intera sezione della condotta. Questo comportamento non si ritrova nei flussi esterni, dove la turbolenza resta confinata nella scia.

Passando ai flussi esterni attorno a un corpo circolare (sfera o cilindro indefinito) investito da una corrente uniforme stazionaria $U_infinity$, l'analisi non riguarda più il coefficiente di perdite di carico (che in condotta circolare laminare vale $lambda = 64 slash "Re"$), bensì le forze scambiate tra fluido e corpo e il coefficiente di resistenza aerodinamica.

=== Soluzione a potenziale attorno a un cilindro o sfera e paradosso di D'Alembert

Consideriamo il campo di moto irrotazionale stazionario attorno a un cilindro circolare indefinito (o a una sfera), trascurando le variazioni di quota ($psi$ trascurabile), per cui vale ovunque $1 slash 2 thin rho u^2 + p = "cost"$:

#grid(
  columns: (1.2fr, 0.82fr),
  column-gutter: 0.9em,
  align: (left + horizon, center + horizon),
  [*Simmetria e distribuzione di pressione:* la soluzione a potenziale fornisce linee di corrente simmetriche sia tra parte superiore e inferiore, sia tra monte e valle. Lungo la superficie del corpo, al variare dell'angolo polare $theta in [0, pi]$ (con $theta = 0$ a monte e $theta = pi$ a valle):
    - In $theta = 0$ e $theta = pi$ si hanno i *punti di arresto* (o di ristagno): $u = u_"min" = 0$ e, per Bernoulli, la pressione è massima ($p = p_"max"$).
    - Verso i fianchi ($theta = pi slash 2$), le linee di corrente si addensano: il fluido accelera fino a $u = u_"max"$ e la pressione scende al minimo $p = p_"min"$.
    - A valle ($theta in [pi slash 2, pi]$), per simmetria il fluido decelera senza separarsi dalla parete, realizzando un *recupero completo di pressione* fino a $p = p_"max"$ in $theta = pi$. Nei flussi reali, a causa del distacco, il recupero è invece incompleto e resta una perdita $Delta p$.
  ],
  [
    #include "../figs/cap9-fig01.typ"
  ],
)

Calcolando la forza risultante esercitata dal fluido sul corpo tramite l'integrale delle pressioni (con $arrow(n)$ normale uscente dalla superficie $S$),
  $ arrow(F) = - integral_S p arrow(n) dif S = arrow(0) $
  si ottiene una forza identicamente nulla a causa della perfetta simmetria delle pressioni tra monte e valle. Più in generale, il *paradosso di D'Alembert* afferma che in un campo di moto stazionario, incomprimibile e irrotazionale attorno a un corpo immerso di forma qualsiasi (anche un profilo alare non simmetrico), la componente della forza nella direzione della corrente indisturbata (*resistenza aerodinamica*) è sempre identicamente nulla, mentre può essere non nulla la componente trasversale (*portanza*).

#nota[In due dimensioni una portanza non nulla richiede una circolazione attorno al corpo (teorema di Kutta-Žukovskij): per il cilindro e la sfera della soluzione a potenziale simmetrica anche la portanza è nulla.]

Infine, poiché nei campi a potenziale la vorticità è nulla ($arrow(omega) = arrow(0)$) e il problema è lineare, non può mai innescarsi la transizione alla turbolenza.

=== Evoluzione reale del campo di moto attorno a una sfera/cilindro al variare di $"Re"$

#domanda-esame(numero: 35)[Descrivere i regimi di flusso di un fluido viscoso attorno a un cilindro indefinito al variare del numero di Reynolds. Che cosa causa il cosiddetto "distacco dello strato limite"?]

Nei fluidi viscosi reali, l'aderenza a parete genera vorticità nello strato limite e il campo di moto attorno a una sfera (o a un cilindro) varia radicalmente con il numero di Reynolds $"Re" = U_infinity D slash nu$. Esperimenti in acqua (con microbollicine d'idrogeno traccianti) e simulazioni numeriche mostrano la seguente evoluzione:

#grid(
  columns: (1.15fr, 0.85fr),
  row-gutter: 1.1em,
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    *1. Campo di moto per $"Re" << 1$ (e $"Re" tilde.op 1$, regime viscoso):* \
    dominano le forze viscose su quelle inerziali. Le linee di corrente seguono il corpo senza distacco e sono pressoché simmetriche tra monte e valle, ricordando visivamente il campo a potenziale; fisicamente però i due moti sono opposti, poiché qui la viscosità è primaria e il campo è fortemente rotazionale.
  ],
  [
    #include "../figs/cap8-fig01.typ"
  ],
  [
    *2. Regime $"Re" approx 5 div 40$ (ricircolo stazionario):* \
    l'inerzia non è più trascurabile. A valle di $p_"min"$ il gradiente di pressione avverso provoca il *distacco* dalla parete, formando in scia due *bolle di ricircolazione* controrotanti (superiore oraria, inferiore antioraria). La simmetria monte-valle si rompe, ma fino a $"Re" approx 40$ il moto rimane *stazionario* e *laminare*; al crescere di $"Re"$ le bolle si allungano fino a raggiungere, attorno a $"Re" approx 40$, una lunghezza di circa $2 D$.
  ],
  [
    #include "../figs/cap8-fig03.typ"
  ],
  block(breakable: false)[
    *3. Regime $"Re" gt.tilde 40$ (instabilità della scia):* \
    oltre $"Re" approx 40$, le bolle di ricircolo allungate diventano instabili e si staccano alternatamente a valle (*scia di von Kármán*). Pur con condizioni al contorno stazionarie, il campo di moto sviluppa autonomamente un'oscillazione periodica con una propria *frequenza caratteristica* (corrispondente al numero di Strouhal $"St" approx 0.2$): effetto diretto della *non linearità* del sistema (come una corda di violoncello che, sollecitata dall'archetto mosso a velocità costante, vibra alla propria frequenza caratteristica).
  ],
  [
    #include "../figs/fig_von_karman.typ"
  ],
)

*4. Regime ad alto $"Re"$ (scia turbolenta):* crescendo ulteriormente $"Re"$, alla frequenza principale si affiancano molteplici frequenze; accanto ai vortici di grande scala (dell'ordine di $D$) si formano numerosi vortici più piccoli, frastagliati e caotici, fino a rendere la scia un *campo di moto turbolento*, fino alla transizione dello strato limite e alla conseguente crisi della resistenza attorno a $"Re"_c approx 2 times 10^5$ per il cilindro.

*Causa e meccanismo del distacco dello strato limite:* sul lato sottovento ($theta > pi slash 2$) il flusso esterno decelera imponendo sullo strato limite un *gradiente di pressione avverso* ($(partial p) / (partial s) > 0$). Poiché per la condizione di aderenza gli strati fluidi immediatamente prossimi alla parete dispongono di scarsa quantità di moto, vengono progressivamente frenati dal gradiente contrario fino a invertire il profilo di velocità (*flusso di ritorno*) e, per incomprimibilità ($nabla dot arrow(u) = 0$), la corrente è costretta a staccarsi dalla superficie (meccanismo analizzato in dettaglio nel seguito).

Diversamente dal moto in condotta, in cui la turbolenza occupa l'intera sezione superata la soglia critica, nei flussi esterni la transizione è molto progressiva e la turbolenza resta confinata nella scia (per la sfera, in particolare, il distacco nasce attorno a $"Re" approx 20$ e la scia diviene instabile attorno a $"Re" approx 200 div 300$).

== Regime a basso numero di Reynolds

Per far emergere direttamente dalle equazioni del moto la dipendenza dal numero di Reynolds e riscriverle in forma funzionale ai bassi o agli alti numeri di Reynolds, formuliamo in variabili adimensionali il problema del flusso incomprimibile attorno a una sfera (o cilindro circolare) di raggio $a$ e diametro $D = 2 a$.

#block(sticky: true)[L'adimensionalizzazione risponde a due motivazioni fondamentali:]
1. *Similitudine dinamica:* nell'analizzare il campo di moto attorno a un corpo non conta la distanza assoluta in metri dalla superficie, bensì la distanza relativa a una lunghezza di riferimento del corpo stesso (una medesima distanza fisica può trovarsi a ridosso della parete o nel campo lontano a seconda del raggio $a$). Riscalare le variabili permette di identificare le condizioni di similitudine e passare da una scala geometrica all'altra conservando l'equivalenza dinamica.
2. *Indipendenza dalle unità di misura:* le dimensioni fisiche sono convenzioni soggettive introdotte dall'uomo, mentre le leggi della fisica devono prescindere dalle unità adottate, facendo emergere unicamente il ruolo dei parametri di controllo adimensionali.

#block(breakable: false)[
  Ponendo l'origine degli assi al centro della sfera di raggio $a$, il modello è costituito dall'equazione di continuità e dall'equazione di bilancio della quantità di moto scritta omettendo la gravità (assorbita nella pressione):
  $
    nabla dot arrow(u) = 0  quad quad quad rho (partial arrow(u)) / (partial t) + rho (arrow(u) dot nabla) arrow(u) = -nabla p + mu nabla^2 arrow(u)
  $
  dalla condizione di aderenza sulla superficie $abs(arrow(x) thin) = a$ (ossia $x^2 + y^2 = a^2$ nella sezione piana) e dalle condizioni di corrente uniforme indisturbata all'infinito:
  $
    arrow(u) = arrow(0) quad "per " abs(arrow(x) thin) = a, quad arrow(u) arrow.r U_infinity hat(i) " e " p arrow.r p_infinity quad "per " abs(arrow(x) thin) arrow.r infinity
  $
]

#figure(
  canvas(length: 1cm, {
    import draw: *
    for y in (0.75, 0.0, -0.75) {
      freccia-cap8((0.0, y), (1.85, y), col: col-vel, spessore: 0.9pt)
    }
    content((0.92, 0.95), text(size: 9.5pt)[$U_infinity hat(i), thin p_infinity$], anchor: "south")

    corpo-circolare((3.6, 0.0), raggio: 0.9)
    freccia-cap8((3.6, 0.0), (4.18, 0.0), col: col-quota, spessore: 0.65pt)
    freccia-cap8((3.6, 0.0), (3.6, 0.58), col: col-quota, spessore: 0.65pt)
    content((4.2, -0.06), text(size: 9pt)[$x$], anchor: "north")
    content((3.52, 0.56), text(size: 9pt)[$y$], anchor: "east")

    line((3.6, 0.0), (4.24, -0.64), stroke: (paint: col-quota, thickness: 0.7pt, dash: "dashed"))
    content((3.86, -0.38), text(size: 9.5pt)[$a$], anchor: "north-east")

    freccia-cap8((4.24, 0.64), (4.82, 1.22), col: col-quota, spessore: 0.85pt)
    content((4.88, 1.25), text(size: 9.5pt)[$hat(n)$], anchor: "south-west")
    content((2.82, 0.72), text(size: 9.5pt)[$arrow(u) = arrow(0)$], anchor: "south-east")

    line((2.7, -1.3), (4.5, -1.3), stroke: (paint: col-quota, thickness: 0.7pt))
    line((2.7, -1.42), (2.7, -1.18), stroke: (paint: col-quota, thickness: 0.7pt))
    line((4.5, -1.42), (4.5, -1.18), stroke: (paint: col-quota, thickness: 0.7pt))
    content((3.6, -1.47), text(size: 9.5pt)[$D = 2 a$], anchor: "north")

    freccia-cap8((4.5, 0.0), (6.35, 0.0), col: col-forza, spessore: 1.15pt)
    content((5.45, -0.18), text(size: 9.5pt)[$F_D = arrow(F) dot hat(i)$], anchor: "north")
  })
)


#block(breakable: false)[
  #nota[
    *Condizione di aderenza vs modello ideale (Bernoulli).* Usando il teorema di Bernoulli si adotta un modello di fluido ideale inviscido ($mu = 0$), nel quale non può valere l'aderenza ma si impone soltanto la condizione di *impermeabilità* (velocità tangente alla superficie): la velocità si annulla nel punto di ristagno frontale e raggiunge il massimo sui fianchi per restringimento delle linee di corrente (effetto Venturi, analogo al rinforzo del vento sulla cresta di una collina o di una montagna). Nel fluido reale viscoso la velocità a parete è invece rigorosamente nulla per aderenza, e l'analisi con Bernoulli conserva solo un valore grossolano (*spannometrico*): il massimo di velocità continua a esistere, ma si sposta a una certa distanza dalla parete.
  ]
]

=== Scelta delle scale caratteristiche ed equazioni a basso Reynolds

#domanda-esame(numero: 26)[Scrivere le equazioni di Navier–Stokes in forma adimensionale per un campo di moto a basso numero di Reynolds. Valutare le condizioni al contorno per un fluido attorno a una sfera.]

#block(sticky: true)[
  *Scelta delle scale caratteristiche.*
  Qualsiasi lunghezza e velocità viene espressa come prodotto di una variabile adimensionalizzata (indicata con tilde) per una scala di riferimento, data rispettivamente dal raggio $a$ (o, in alternativa, dal diametro $2 a$) e dalla velocità indisturbata $U_infinity$:
]
$
  x_i = a thin tilde(x)_i, quad u_i = U_infinity thin tilde(u)_i
$

Coerentemente con la similitudine dinamica, una distanza adimensionalizzata pari a $10$ indica dunque una distanza pari a $10$ volte il raggio, qualunque sia la dimensione reale dell'ostacolo.


#block(sticky: true)[
  Per il tempo e per la pressione l'adimensionalizzazione può invece seguire due strategie distinte, riflesso della continua competizione in meccanica dei fluidi tra il *termine convettivo* e il *termine diffusivo*, ciascuno dei quali tende a imporre la propria scala sulla dinamica del campo:
]
- *Scale dei tempi:* usando le grandezze convettive si costruisce la *scala temporale convettiva* $t_c = a slash U_infinity$; usando invece la viscosità cinematica $nu = mu slash rho$ ($[nu] = L^2 T^(-1)$) si ottiene la *scala temporale diffusiva* $t_nu = a^2 slash nu$.
- *Scale delle pressioni:* imponendo che il termine di pressione $(-1 slash rho) nabla p$ abbia lo stesso ordine di grandezza del termine convettivo ($p slash (rho a) tilde.op U_infinity^2 slash a$) si ottiene la *scala di pressione convettiva* $p_c = rho U_infinity^2$; imponendo invece che abbia lo stesso ordine del termine viscoso ($p slash (rho a) tilde.op nu U_infinity slash a^2$) si ottiene la *scala di pressione diffusiva (o viscosa)* $p_nu = rho nu U_infinity slash a = mu U_infinity slash a$.

#block(sticky: true)[
  Riassumendo le scale adottabili per tutte le grandezze del problema:
]
#align(center)[
  #table(
    columns: (auto, 1fr, 1fr),
    inset: (x: 10pt, y: 7pt),
    align: (left + horizon, center + horizon, center + horizon),
    stroke: none,
    table.hline(stroke: 0.9pt),
    table.header[*Grandezza*][*Scala convettiva*][*Scala diffusiva (o viscosa)*],
    table.hline(stroke: 0.5pt),
    [Lunghezza ($x_i$)], table.cell(colspan: 2)[$a$ (raggio; in alternativa $2 a$)],
    [Velocità ($u_i$)], table.cell(colspan: 2)[$U_infinity$],
    table.hline(stroke: 0.3pt + luma(180)),
    [Tempo ($t$)], [$display(t_c = a / U_infinity)$], [$display(t_nu = a^2 / nu)$],
    [Pressione ($p$)], [$p_c = rho U_infinity^2$], [$display(p_nu = (rho nu U_infinity) / a = (mu U_infinity) / a)$],
    table.hline(stroke: 0.9pt),
  )
]


#v(0.4em)
#block(sticky: true)[
  *Equazione di continuità.* La sostituzione è immediata e risulta identica sia adottando le scale convettive sia adottando le scale viscose:
]
$
  (partial u_i) / (partial x_i)
  = U_infinity / a (partial tilde(u)_i) / (partial tilde(x)_i) = 0
  quad arrow.r.double quad
  (partial tilde(u)_i) / (partial tilde(x)_i) = 0
$

#v(0.4em)
#block(sticky: true)[
  *Equazione di bilancio della quantità di moto.* Partendo dall'equazione di Navier-Stokes senza gravità (divisa per $rho$):
]
$
  (partial u_i) / (partial t) + u_j (partial u_i) / (partial x_j)
  = - 1 / rho (partial p) / (partial x_i) + nu (partial^2 u_i) / (partial x_j partial x_j)
$
#block(sticky: true)[
  Volendo descrivere campi di moto a *bassi numeri di Reynolds*, in cui il termine viscoso domina su quello convettivo (regime dominato dalla diffusione), adottiamo le scale diffusive per tempo e pressione:
]
$
  t = a^2 / nu thin tilde(t), quad p = (mu U_infinity) / a thin tilde(p)
$
#block(sticky: true)[
  Sostituendo le variabili adimensionalizzate ed estraendo le scale costanti dalle derivate, ciascun termine assume la forma:
]
$
  (partial u_i) / (partial t)
  &= U_infinity / (a^2 slash nu) (partial tilde(u)_i) / (partial tilde(t))
  = (nu U_infinity) / a^2 (partial tilde(u)_i) / (partial tilde(t))
  && quad "(termine instazionario)" \
  u_j (partial u_i) / (partial x_j)
  &= U_infinity^2 / a thin tilde(u)_j (partial tilde(u)_i) / (partial tilde(x)_j)
  && quad "(termine convettivo)" \
  -1 / rho (partial p) / (partial x_i)
  &= -1 / rho (mu U_infinity) / a^2 (partial tilde(p)) / (partial tilde(x)_i)
  = -(nu U_infinity) / a^2 (partial tilde(p)) / (partial tilde(x)_i)
  && quad "(termine di pressione)" \
  nu (partial^2 u_i) / (partial x_j partial x_j)
  &= (nu U_infinity) / a^2 (partial^2 tilde(u)_i) / (partial tilde(x)_j partial tilde(x)_j)
  && quad "(termine viscoso)"
$

#block(sticky: true)[
  Ricostruendo l'equazione di bilancio:
]
$
  (nu U_infinity) / a^2 (partial tilde(u)_i) / (partial tilde(t))
  + U_infinity^2 / a thin tilde(u)_j (partial tilde(u)_i) / (partial tilde(x)_j)
  = -(nu U_infinity) / a^2 (partial tilde(p)) / (partial tilde(x)_i)
  + (nu U_infinity) / a^2 (partial^2 tilde(u)_i) / (partial tilde(x)_j partial tilde(x)_j)
$
Il primo termine, il termine di pressione e il termine viscoso condividono lo stesso fattore dimensionale $nu U_infinity / a^2 = mu U_infinity / (rho a^2)$. Dividendo l'intera equazione per tale fattore, questi tre termini assumono coefficiente unitario, mentre davanti al termine convettivo emerge il *numero di Reynolds* riferito al raggio $a$:
$
  "Re"_a
  = (U_infinity^2 slash a) / (nu U_infinity slash a^2)
  = (U_infinity a) / nu
  = (rho U_infinity a) / mu
$
(distinto da quello riferito al diametro $2 a$, pari a $"Re"_D = U_infinity (2 a) / nu = 2 thin "Re"_a$).

#v(0.4em)
#block(sticky: true)[
  *Sistema adimensionale e condizioni al bordo.* Riscrivendo nella stessa forma le equazioni e le condizioni al bordo — fissando l'origine al centro del corpo e dividendo $x^2 + y^2 = a^2$ per $a^2$, le velocità per $U_infinity$ e la pressione per $mu U_infinity / a$ — si ottiene:
]
#block(
  width: 100%,
  inset: (x: 12pt, y: 10pt),
  radius: 4pt,
  fill: luma(248),
  stroke: 0.6pt + luma(200),
  breakable: false,
)[
  $
    cases(
      gap: #0.7em,
      display((partial tilde(u)_i) / (partial tilde(x)_i) = 0),
      display((partial tilde(u)_i) / (partial tilde(t)) + "Re"_a thin tilde(u)_j (partial tilde(u)_i) / (partial tilde(x)_j) = -(partial tilde(p)) / (partial tilde(x)_i) + (partial^2 tilde(u)_i) / (partial tilde(x)_j partial tilde(x)_j))
    )
  $ <eq:ns-adim>
  #line(length: 100%, stroke: 0.4pt + luma(210))
  $
    tilde(u)_i &= 0
    && quad "per " tilde(x)^2 + tilde(y)^2 = 1 && quad "(condizione di aderenza)" \
    tilde(arrow(u)) &arrow.r (1, 0, 0), quad tilde(p) arrow.r tilde(p)_infinity = (p_infinity a) / (mu U_infinity)
    && quad "per " tilde(x)^2 + tilde(y)^2 arrow.r infinity && quad "(campo indisturbato)"
  $
]
Nel caso tridimensionale della sfera la superficie e la distanza all'infinito sono date analogamente da $tilde(x)^2 + tilde(y)^2 + tilde(z)^2 = 1$ e $tilde(x)^2 + tilde(y)^2 + tilde(z)^2 arrow.r infinity$.

Il problema @eq:ns-adim così riformulato vale per sfere o cilindri di qualsiasi dimensione, per qualsiasi fluido e per qualsiasi campo di moto, mostrando l'esplicita dipendenza del sistema dal numero di Reynolds; nel limite $"Re"_a arrow.r 0$, il termine convettivo non lineare scompare (e con condizioni al contorno stazionarie si annulla anche $(partial tilde(arrow(u))) / (partial tilde(t)) = arrow(0)$), conducendo alle equazioni lineari di Stokes discusse subito nel seguito.

=== Limite per $"Re"_a arrow.r 0$: problema di Stokes e forza di resistenza

#domanda-esame(numero: 27)[Stimare il coefficiente di resistenza di una sfera in regime di Stokes. Cosa si può dire di tale coefficiente quando Re tende a zero?]

#block(sticky: true)[
  La formulazione @eq:ns-adim permette di passare in modo pulito al limite di moto fortemente viscoso $"Re"_a arrow.r 0$: il termine convettivo scompare e, venendo eliminata la non linearità del sistema in presenza di condizioni al contorno stazionarie, anche la derivata temporale $partial tilde(arrow(u)) slash partial tilde(t)$ si annulla. Il problema si riduce così al *problema di Stokes*:
]
$
  tilde(nabla) dot tilde(arrow(u)) = 0, quad tilde(nabla) tilde(p) = tilde(nabla)^2 tilde(arrow(u)) quad ("ossia " (partial tilde(p)) / (partial tilde(x)_i) = (partial^2 tilde(u)_i) / (partial tilde(x)_j partial tilde(x)_j))
$

#block(breakable: false)[
  #nota[
    L'annullamento di $partial tilde(arrow(u)) slash partial tilde(t)$ per $"Re"_a arrow.r 0$ non richiede un'ipotesi aggiuntiva di stazionarietà: eliminando il termine convettivo col numero di Reynolds viene uccisa la non linearità dell'equazione, e un sistema lineare sottoposto a condizioni al contorno stazionarie non può sviluppare autonomia temporale ma deve rispondere in modo stazionario. Inoltre, poiché $"Re"_a$ non compare più né nelle equazioni né nelle condizioni al contorno, la soluzione asintotica $(tilde(arrow(u)), tilde(p))$ prescinde dal valore del numero di Reynolds.
  ]
]

#block(sticky: true)[
  Ritorniamo ora alla forza esercitata dal fluido sulla superficie chiusa $S$ del corpo. Con la normale $arrow(n)$ uscente dalla parete verso il fluido, la componente $i$-esima della forza dimensionale è:
]
$
  F_i = integral_S (-p n_i + tau_(i j) n_j) thin dif S = integral_S (-(p - p_infinity) n_i + tau_(i j) n_j) thin dif S
$
dove si è sottratta la pressione uniforme a infinito $p_infinity$, poiché la risultante di una pressione costante su una superficie chiusa è nulla ($integral_S p_infinity n_i thin dif S = 0$).

#block(sticky: true)[
  Nel regime viscoso ($"Re"_a arrow.r 0$) le variazioni di pressione bilanciano gli sforzi viscosi; introduciamo quindi le variabili adimensionali usando come scala di lunghezza $a$ e come scala di sforzo $mu U_infinity slash a$:
]
$
  p - p_infinity = (mu U_infinity) / a thin tilde(p), quad
  tau_(i j) = mu ((partial u_i) / (partial x_j) + (partial u_j) / (partial x_i)) = (mu U_infinity) / a thin tilde(tau)_(i j), quad
  dif S = a^2 thin dif tilde(S)
$
#block(sticky: true)[
  Sostituendo queste relazioni nell'integrale della forza e portando fuori i fattori costanti si ottiene:
]
$
  F_i = integral_(tilde(S)) (-(mu U_infinity) / a thin tilde(p) n_i + (mu U_infinity) / a thin tilde(tau)_(i j) n_j) a^2 thin dif tilde(S)
  = (mu U_infinity a) integral_(tilde(S)) (-tilde(p) n_i + tilde(tau)_(i j) n_j) thin dif tilde(S)
$
#block(sticky: true)[
  Il prefattore $F_* = mu U_infinity a$ rappresenta la *scala viscosa della forza*, mentre l'integrale definisce il vettore di forza adimensionale $K_i = F_i slash (mu U_infinity a)$. Passando alla forma vettoriale e proiettando lungo il versore della corrente indisturbata $hat(i)$, si ricavano la forza di resistenza $F_"D" = arrow(F) dot hat(i)$ e il relativo coefficiente adimensionale $K$:
]
$
  K = F_"D" / (mu U_infinity a) = integral_(tilde(S)) (-tilde(p) (arrow(n) dot hat(i)) + (tilde(bold(tau)) dot arrow(n)) dot hat(i)) thin dif tilde(S)
$
che separa in modo esplicito il contributo della pressione (resistenza di forma) da quello degli sforzi tangenziali (resistenza di attrito viscoso).

#block(sticky: true)[
  Consideriamo ora il caso di una *sfera* di raggio $a$ nel limite $"Re"_a arrow.r 0$. Per simmetria assiale la forza risultante è diretta interamente lungo $hat(i)$ (nessuna portanza). Inoltre, in questo limite le equazioni di Stokes adimensionali non contengono alcun parametro fisico: i campi $tilde(p)$ e $tilde(bold(tau))$ dipendono unicamente dalla geometria, e quindi $K$ è una pura costante numerica. Risolvendo analiticamente il campo sulla superficie sferica unitaria, Stokes ottenne:
]
$
  integral_(tilde(S)) -tilde(p) (arrow(n) dot hat(i)) thin dif tilde(S) = 2 pi, quad
  integral_(tilde(S)) (tilde(bold(tau)) dot arrow(n)) dot hat(i) thin dif tilde(S) = 4 pi
$
#block(sticky: true)[
  Il primo integrale risulta positivo nonostante il segno meno perché sulla parte anteriore della sfera si ha sovrappressione ($tilde(p) > 0$) con normale opposta al moto ($arrow(n) dot hat(i) < 0$), mentre sul retro si ha depressione ($tilde(p) < 0$) con $arrow(n) dot hat(i) > 0$: entrambi i contributi spingono la sfera nella direzione della corrente. Sommando i due termini si ottiene $K = 2 pi + 4 pi = 6 pi$, da cui la *legge di Stokes* per la resistenza su una sfera:
]
$
  F_"D" = 6 pi mu a U_infinity
$ <eq:legge-stokes>

La soluzione analitica esatta $K = 6 pi$ vale per una *sfera* esclusivamente nel limite asintotico $"Re"_a arrow.r 0$ (in cui la sola viscosità bilancia la pressione) ed è somma del contributo di pressione pari a $2 pi$ ($1 slash 3$ del totale) e del contributo viscoso pari a $4 pi$ ($2 slash 3$ del totale); operativamente la legge resta rigorosa per $"Re"_D lt.eq 0.1$ e mantiene un buon accordo fino a $"Re"_D approx 1$.

Uguagliando la @eq:legge-stokes alla definizione convettiva del coefficiente di resistenza $F_"D" = 1 / 2 thin rho U_infinity^2 (pi a^2) C_"D"$ e introducendo il numero di Reynolds riferito al diametro $"Re"_D = (2 rho U_infinity a) / mu$, si ottiene il coefficiente di resistenza in regime di Stokes:
$
  C_"D" = 24 / "Re"_D
$
Nel limite $"Re"_D arrow.r 0$, il coefficiente $C_"D"$ diverge ($C_"D" arrow.r +infinity$ proporzionalmente a $1 / "Re"_D$, cioè lungo una retta di pendenza $-1$ in scala bilogaritmica), mentre in scala viscosa il coefficiente $K = 6 pi$ rimane finito e la forza dimensionale $F_"D" = 6 pi mu a U_infinity$ tende a zero linearmente con la velocità $U_infinity$.

=== Caduta di una sfera nel regime di Stokes

#domanda-esame(numero: 28)[Valutare la velocità di caduta di una sfera in regime di Stokes. Considerando una densità di 1000 kg/m³, quale deve essere indicativamente la dimensione della sfera affinché tale soluzione sia valida?]

Ruotando idealmente il problema della sfera lungo la verticale, consideriamo una sfera solida sufficientemente piccola di raggio $a$ e densità $rho_s$ che scende in caduta libera in un fluido in quiete di densità $rho$ e viscosità dinamica $mu$.

Raggiunto il regime stazionario alla velocità di caduta costante $U_t$, un osservatore solidale con la sfera vede un campo di moto relativo con corrente uniforme che sale dal basso verso l'alto a velocità indisturbata $U_infinity = U_t$.

#figure(
  canvas(length: 1cm, {
    import draw: *
    for x in (-1.85, -1.45) {
      freccia-cap8((x, -0.85), (x, 0.55), col: col-vel, spessore: 0.85pt)
    }
    content((-1.65, -1.02), text(size: 9.5pt)[$U_infinity = U_t$], anchor: "north")

    corpo-circolare((0.0, 0.0), raggio: 0.9)
    content((0.0, 0.15), text(size: 9.5pt)[$rho_s, thin a$], anchor: "south")

    freccia-cap8((0.0, -0.15), (0.0, -2.25), col: black, spessore: 1.1pt)
    content((0.18, -2.15), text(size: 9.5pt)[$P$], anchor: "west")

    freccia-cap8((-0.32, 0.70), (-0.32, 1.55), col: col-forza, spessore: 1.1pt)
    content((-0.48, 1.48), text(size: 9.5pt)[$F_A$], anchor: "east")

    freccia-cap8((0.32, 0.70), (0.32, 1.95), col: col-forza, spessore: 1.1pt)
    content((0.48, 1.88), text(size: 9.5pt)[$F_D$], anchor: "west")

    content((2.0, 0.65), text(size: 9.5pt)[$F_D + F_A = P$], anchor: "west")
    content((2.0, 0.0), text(size: 9.5pt)[$F_D = 6 pi mu a U_t$], anchor: "west")
    content((2.0, -0.65), text(size: 9.5pt)[$"Re"_D lt.eq 0.1$], anchor: "west")
  }),
) <fig:sedimentazione-stokes>

#block(sticky: true)[
  In condizioni di stazionarietà la forza peso $P$, la spinta di Archimede $F_A$ e la forza di resistenza aerodinamica $F_"D"$ (data dalla @eq:legge-stokes con $U_infinity = U_t$) si equilibrano:
]
$
  P = 4 / 3 pi a^3 rho_s g, quad F_A = 4 / 3 pi a^3 rho g, quad F_"D" = 6 pi mu a U_t
$
#block(sticky: true)[
  Imponendo il bilancio verticale $F_"D" + F_A = P$ si ricava la velocità stazionaria di caduta in regime di Stokes:
]
$
  6 pi mu a U_t = 4 / 3 pi a^3 (rho_s - rho) g quad arrow.r.double quad U_t = (2 a^2 (rho_s - rho) g) / (9 mu)
$ <eq:vel-stokes>

=== Verifica di validità e calcolo del raggio massimo

#block(sticky: true)[
  Poiché la soluzione di Stokes vale per $"Re" arrow.r 0$, assimiliamo operativamente tale condizione asintotica al requisito che il numero di Reynolds sul diametro $D = 2 a$ sia inferiore a $0.1$:
]
$
  "Re"_D = (rho U_t (2 a)) / mu lt.eq "Re"_"lim" = 0.1
$
#block(sticky: true)[
  Mettendo a sistema questa condizione con la velocità di caduta @eq:vel-stokes (e ricordando che $mu = rho nu$) è possibile determinare il *raggio massimo* $a_"max"$ della sfera affinché la legge di Stokes sia ritenuta valida:
]
$
  "Re"_D = (2 rho a) / mu dot (2 a^2 (rho_s - rho) g) / (9 mu) = (4 rho (rho_s - rho) g a^3) / (9 mu^2) = (4 (rho_s - rho) g a^3) / (9 rho nu^2) lt.eq "Re"_"lim"
$
#block(sticky: true)[Esplicitando il raggio $a$ si ottiene:]
$
  a lt.eq a_"max" = ((9 thin "Re"_"lim" thin mu^2) / (4 rho (rho_s - rho) g))^(1 slash 3) = ((9 thin "Re"_"lim" thin rho nu^2) / (4 (rho_s - rho) g))^(1 slash 3)
$
Valutando quantitativamente la relazione rispetto al valore di riferimento di $1000 thin "kg/m"^3$:
- per una goccia d'acqua ($rho_s = 1000 thin "kg/m"^3$) in aria ($rho approx 1.2 thin "kg/m"^3$, $mu approx 1.81 times 10^(-5) thin "Pa" dot "s"$) si ottiene $a_"max" approx 18 thin mu"m"$ (diametro $D_"max" approx 37 thin mu"m"$);
- analogamente, per particelle solide di densità $rho_s approx 2000 div 2500 thin "kg/m"^3$ in caduta in acqua ($rho = 1000 thin "kg/m"^3$, $mu approx 10^(-3) thin "Pa" dot "s"$) si trova $a_"max" approx 25 div 28 thin mu"m"$ ($D_"max" approx 50 div 57 thin mu"m"$).

In entrambi i casi la soluzione di Stokes ($"Re"_D lt.eq 0.1$) resta dunque valida soltanto per particelle microscopiche dell'ordine di qualche decina di micrometri. Più in generale, confrontando aria, acqua e fluidi molto più viscosi come l'olio ($rho approx 900 thin "kg/m"^3$), l'aumento di $mu$ e la riduzione del contrasto di densità $rho_s - rho$ consentono di mantenere il regime di Stokes per raggi $a$ progressivamente maggiori.

== Regime ad alto numero di Reynolds

=== Adimensionalizzazione con scale convettive e limite singolare

#domanda-esame(numero: 29)[Scrivere le equazioni di Navier–Stokes in forma adimensionale per un campo di moto ad alto numero di Reynolds. Valutare le condizioni al contorno per un fluido attorno a una sfera.]

Per studiare il comportamento delle equazioni quando $"Re"_a$ è grande ($"Re"_a >> 1$), la formulazione basata su scale diffusive risulta inadeguata poiché presenta un parametro $"Re"_a arrow.r infinity$ davanti ai termini convettivi. Si adotta quindi l'adimensionalizzazione con la scala dei tempi convettiva e la scala inerziale (dinamica) delle pressioni:
$
  x_i = a tilde(x)_i, quad u_i = U_infinity tilde(u)_i, quad t = a / U_infinity tilde(t), quad p = rho U_infinity^2 tilde(p)
$

Sostituendo tali relazioni nei singoli termini dell'equazione di Navier-Stokes si ottiene:
$
  (partial u_i) / (partial t) = U_infinity^2 / a (partial tilde(u)_i) / (partial tilde(t)), quad
  u_j (partial u_i) / (partial x_j) = U_infinity^2 / a tilde(u)_j (partial tilde(u)_i) / (partial tilde(x)_j), quad
  - 1 / rho (partial p) / (partial x_i) = - U_infinity^2 / a (partial tilde(p)) / (partial tilde(x)_i), quad
  nu (partial^2 u_i) / (partial x_j^2) = (nu U_infinity) / a^2 (partial^2 tilde(u)_i) / (partial tilde(x)_j^2)
$
Dividendo l'intera equazione per il fattore inerziale $U_infinity^2 / a$, il coefficiente del termine diffusivo diviene $nu / (U_infinity a) = 1 / "Re"_a$. Il sistema adimensionale assume pertanto la forma:
$ cases(
    (partial tilde(u)_i) / (partial tilde(t)) + tilde(u)_j (partial tilde(u)_i) / (partial tilde(x)_j) = - (partial tilde(p)) / (partial tilde(x)_i) + 1 / "Re"_a (partial^2 tilde(u)_i) / (partial tilde(x)_j^2),
    (partial tilde(u)_i) / (partial tilde(x)_i) = 0
  ) $

Le condizioni al contorno per il flusso attorno alla sfera sono l'aderenza rigorosa $tilde(u)_i = 0$ sulla superficie sferica unitaria ($tilde(x)^2 + tilde(y)^2 + tilde(z)^2 = 1$) e il raccordo con la corrente uniforme indisturbata all'infinito ($abs(tilde(arrow(x))) arrow.r infinity$), dove $tilde(arrow(u)) arrow.r (1, 0, 0)$ e $tilde(p) arrow.r tilde(p)_infinity = p_infinity / (rho U_infinity^2)$.

All'aumentare di $"Re"_a$, il peso formale del termine diffusivo diminuisce. Per $"Re"_a arrow.r infinity$ la struttura dell'equazione tende formalmente a quella delle equazioni di Eulero per un fluido ideale (non viscoso).

*Limite singolare e ineliminabilità del termine viscoso.* Anche se per $"Re"_a >> 1$ il coefficiente $1 / "Re"_a$ diventa piccolissimo, non è lecito sopprimere il termine viscoso $(1 / "Re"_a) (partial^2 tilde(u)_i) / (partial tilde(x)_j^2)$ ponendo $"Re"_a arrow.r infinity$ ovunque: abbassando l'ordine differenziale dell'equazione si perde la possibilità di imporre la condizione di aderenza $tilde(u)_i = 0$ sulla parete solida (dando origine allo strato limite), poiché in prossimità della superficie si sviluppano fortissimi gradienti che mantengono gli sforzi viscosi dello stesso ordine dei termini inerziali.

=== Forza aerodinamica e coefficiente di resistenza $C_"D"$

#domanda-esame(numero: 30)[Stimare il coefficiente di resistenza di una sfera ad alto numero di Reynolds.]

Valutiamo la forza esercitata dal fluido sul corpo usando le scale convettive. Il tensore degli sforzi viscosi per un fluido incomprimibile è:
$
  tau_(i j) = 2 mu D_(i j) = mu ((partial u_i) / (partial x_j) + (partial u_j) / (partial x_i)) = (mu U_infinity) / a tilde(tau)_(i j)
$
mentre l'elemento d'area superficiale scala come $dif S = a^2 dif tilde(S)$ e la pressione come $p = rho U_infinity^2 tilde(p)$. Sostituendo nella definizione integrale della forza:
$
  F_i & = integral_S (-p n_i + tau_(i j) n_j) dif S && #motivo[definizione] \
      & = a^2 integral_(tilde(S)) (-rho U_infinity^2 tilde(p) n_i + (mu U_infinity) / a tilde(tau)_(i j) n_j) dif tilde(S) && #motivo[variabili adimensionali] \
      & = rho U_infinity^2 a^2 integral_(tilde(S)) (-tilde(p) n_i + mu / (rho U_infinity a) tilde(tau)_(i j) n_j) dif tilde(S) && #motivo[costanti fuori dall’integrale] \
      & = rho U_infinity^2 a^2 integral_(tilde(S)) (-tilde(p) n_i + 1 / "Re"_a tilde(tau)_(i j) n_j) dif tilde(S) && #motivo[$"Re"_a = (rho U_infinity a) slash mu$]
$

Per una sfera di raggio $a$, in aerodinamica si introducono per convenzione i fattori numerici $1/2$ e $pi$ (che fisicamente non modificano il risultato) accanto alla scala $rho U_infinity^2 a^2$. Scomponendo la forza nella componente longitudinale di resistenza $F_"D"$ e trasversale di portanza (nulla in questo caso), $F_i = (F_"D", 0, 0)$, si definisce il *coefficiente di resistenza* $C_"D"$ (talvolta indicato con $C_x$):
$
  F_"D" = 1/2 rho U_infinity^2 (pi a^2) C_"D"
$
Confrontando le due espressioni lungo la direzione della corrente ($i = 1$), risulta:
$
  C_"D" = 2 / pi integral_(tilde(S)) (-tilde(p) n_1 + 1 / "Re"_a tilde(tau)_(1 j) n_j) dif tilde(S)
$

Il coefficiente $C_"D"$ è una forza adimensionale che misura l'attitudine di un corpo ad opporsi alla corrente incidente e dipende unicamente dalla sua forma (es. postura di ciclisti/motociclisti o orientamento delle alette di un'auto) nonché dal numero di Reynolds. Nell'integrale si distinguono due contributi fisici:
- *Termine di pressione* (detto convenzionalmente *resistenza di forma*), legato a $-tilde(p) n_1$, che all'aumentare di $"Re"$ diventa sempre più importante e dipende in modo più manifesto dalla geometria del corpo e dall'eventuale distacco della corrente.
- *Termine viscoso* (o *termine $tilde(tau)$*), legato a $(1 slash "Re"_a) tilde(tau)_(1 j) n_j$ (*resistenza di attrito*), che dipende anch'esso dalla forma, ma in modo meno diretto: per questo il nome "resistenza di forma" è riservato per convenzione al solo termine di pressione.

#nota[
  *Dipendenza implicita ed esplicita da $"Re"$.* Nell'espressione integrale di $C_"D"$, il numero di Reynolds non compare soltanto *esplicitamente* nel fattore $1 / "Re"$ davanti agli sforzi tangenziali, ma anche *implicitamente* sia in $tilde(p)$ sia in $tilde(tau)_(i j)$, in quanto campi soluzione delle equazioni di Navier-Stokes adimensionali che dipendono dal parametro $"Re"$.
]

Ad alti numeri di Reynolds (nell'ampio intervallo $10^3 lt.eq "Re"_D lt.eq 2 times 10^5$), il termine di pressione (*resistenza di forma*, dovuto al distacco e al mancato recupero di pressione in scia) domina su quello viscoso e la dinamica autosimile fissa il coefficiente di resistenza della sfera su un plateau quasi costante pari a $C_"D" approx 0.5$ (prima del crollo fino a $C_"D" approx 0.1$ alla crisi della resistenza, come riassunto nei sottoparagrafi seguenti).

#block(breakable: false)[=== Scostamento dalla legge di Stokes e comparsa delle bolle di ricircolazione


La relazione $C_"D" = 24 / "Re"_D$ descrive un campo di moto completamente dominato dalla viscosità e, in un diagramma bilogaritmico, corrisponde a una retta di pendenza $-1$. Sebbene rigorosamente valida al limite $"Re"_D arrow.r 0$, essa si dimostra molto robusta e mantiene un ottimo accordo con i dati sperimentali fino a $"Re"_D approx 1$.


#figrid([A partire da $"Re"_D approx 2 div 3$ i punti sperimentali iniziano a discostarsi verso l'alto rispetto alla retta teorica di Stokes, in corrispondenza di un netto cambiamento fenomenologico del campo di moto attorno al corpo:
- per $"Re"_D lt.tilde 1$, il campo di moto appare quasi simmetrico tra monte e valle (pur non essendolo esattamente, altrimenti la resistenza si annullerebbe);
- al crescere di $"Re"_D$ oltre l'unità i termini inerziali (convettivi) delle equazioni di Navier-Stokes iniziano a prevalere sulla diffusione viscosa e, superata una soglia (circa $5$ per il cilindro, circa $20$ per la sfera), a valle del corpo si formano bolle di ricircolazione stazionarie.],[

#include "../figs/dispensa-meccanica-dei-fluidi-2-fasi-202612021912-fig04.typ"])
]
=== Raccordo con il regime di Stokes e curva di resistenza della sfera

Le due espressioni ottenute per la forza di resistenza sulla sfera:
$
  F_"D" = mu U_infinity a K quad ("scala viscosa"), quad F_"D" = 1/2 rho U_infinity^2 pi a^2 C_"D" quad ("scala convettiva")
$
rappresentano la *medesima grandezza fisica* letta attraverso due scale differenti. Per rappresentare il coefficiente di resistenza su un unico diagramma al variare del numero di Reynolds (dalle microscale fino a $"Re" approx 10^6 div 10^7$), si traduce il risultato esatto di Stokes ($K = 6 pi$ per $"Re" arrow.r 0$) nella definizione di $C_"D"$.

Uguagliando le due espressioni per $"Re" arrow.r 0$ e ricordando che $mu = rho nu$:
$
  6 pi mu U_infinity a = 1/2 rho U_infinity^2 pi a^2 C_"D"
  ==> 6 rho nu U_infinity a = 1/2 rho U_infinity^2 a^2 C_"D"
  ==> C_"D" = (12 nu) / (U_infinity a) = 12 / "Re"
$
Nella letteratura aerodinamica il numero di Reynolds per la sfera è convenzionalmente riferito al diametro $D = 2a$ anziché al raggio:
$
  "Re"_D = (U_infinity D) / nu = 2 "Re"
$
Sostituendo $a = D / 2$ nella relazione precedente si ottiene la celebre legge asintotica:
$
  C_"D" = (12 nu) / (U_infinity (D / 2)) = (24 nu) / (U_infinity D) = 24 / "Re"_D quad ("per " "Re"_D arrow.r 0)
$

Nel limite $"Re"_D arrow.r 0$ il coefficiente $C_"D"$ diverge ($C_"D" arrow.r +infinity$), mentre il coefficiente in scala viscosa $K = 6 pi$ resta finito e la forza di resistenza $F_"D"$ tende a zero.

#nota-attenzione(titolo: "Attenzione — Limite di validità della legge di Stokes e significato di 24/Re_D")[La relazione $C_"D" = 24 / "Re"_D$ non si deduce dalle equazioni adimensionalizzate con scala convettiva, né vale per $"Re"_D$ grandi: è unicamente la riscrittura nella convenzione di $C_"D"$ della soluzione esatta di Stokes ($K = 6 pi$), valida rigorosamente per $"Re"_D lt.eq 0.1$ e con buon accordo fino a $"Re"_D approx 1$ (la scelta del diametro $D$ anziché del raggio $a$ cambia solo la costante da $12$ a $24$).]

Dal confronto con le misure sperimentali al variare di $"Re"_D$ si osserva quanto segue:
1. *Bassi numeri di Reynolds ($"Re"_D lt.eq 1$)*: la legge teorica $C_"D" = 24 / "Re"_D$ riproduce con ottima accuratezza i dati sperimentali fino a $"Re"_D approx 1$ (in scala bilogaritmica corrisponde a una retta con pendenza $-1$).
2. *Alti numeri di Reynolds e autosimilarità*: così come per $"Re"_D arrow.r 0$ il dominio della diffusione rende $K$ indipendente da $"Re"_D$, ci si attende che per $"Re"_D >> 1$ il netto predominio della convezione renda la dinamica autosimile e il coefficiente $C_"D"$ sostanzialmente costante e indipendente da $"Re"_D$, attestato sul plateau $C_"D" approx 0.5$ nell'ampio intervallo $10^3 lt.eq "Re"_D lt.eq 2 times 10^5$.
3. *Evoluzione ad altissimi $"Re"_D$*: in realtà, attorno a $"Re"_D$ dell'ordine di $10^5 div 10^6$, $C_"D"$ subisce variazioni brusche — crollando fino a $C_"D" approx 0.1$ nella cosiddetta *crisi della resistenza*, discussa più avanti — prima di assestarsi nuovamente; tale comportamento è governato dalla dinamica dello *strato limite* in prossimità della parete.

=== Coefficiente di portanza $C_"L"$

#domanda-esame(numero: 31)[Definire il coefficiente di portanza (lift coefficient). Da quali grandezze dipende e in quali condizioni viene utilizzato?]

Quando un corpo immerso rompe la simmetria rispetto alla corrente indisturbata — per forma asimmetrica (come un profilo alare), inclinazione rispetto al flusso (angolo di incidenza $alpha eq.not 0$) o rotazione con circolazione non nulla (effetto Magnus) — la forza aerodinamica risultante $arrow(F)$ possiede, oltre alla resistenza $F_"D"$ lungo $hat(i)$, una componente trasversale perpendicolare alla corrente detta *portanza* (_lift_), $F_"L"$ (diretta lungo il versore trasversale $hat(j)$). Proiettando l'integrale adimensionalizzato in scale convettive lungo $i = 2$, tanto la distribuzione di pressione quanto gli sforzi viscosi contribuiscono alla spinta trasversale: in analogia al coefficiente di resistenza, si definisce il *coefficiente di portanza* $C_"L"$ normalizzando $F_"L"$ rispetto alla pressione dinamica $1 slash 2 thin rho U_infinity^2$ e a una superficie caratteristica di riferimento $S_"ref"$ (per un'ala, tipicamente l'area in pianta $S_"ref" = b dot c$, prodotto di apertura $b$ e corda $c$):
$
  C_"L" equiv (F_"L") / (1 slash 2 thin rho U_infinity^2 S_"ref")
$
o, in forma integrale adimensionale (scalando la geometria con la lunghezza caratteristica $L$ e ponendo $tilde(S) = S / L^2$),
$
  C_"L" = (2 L^2) / S_"ref" integral_(tilde(S)) (-tilde(p) n_2 + 1 / "Re" tilde(tau)_(2 j) n_j) dif tilde(S)
$
dove a moderati angoli di attacco e ad alti $"Re"$ predomina il contributo barico ($-tilde(p) n_2$) generato dall'asimmetria di pressione tra dorso e ventre.

*Grandezze da cui dipende.* Applicando il teorema $Pi$ ai parametri di controllo ($F_"L" = f(U_infinity, rho, mu, L, c_"suono", alpha, "forma")$), il coefficiente di portanza risulta funzione adimensionale della configurazione geometrica e dei parametri di similitudine:
$
  C_"L" = f("geometria", alpha, "Re", "Ma")
$
In particolare, $C_"L"$ dipende:
- dalla *geometria del corpo* (curvatura o *camber*, spessore relativo ed eventuali ipersostentatori);
- dall'*angolo di incidenza (o di attacco)* $alpha$ tra la corda del profilo e la corrente indisturbata;
- dal *numero di Reynolds* $"Re" = (rho U_infinity L) / mu$, che governa l'evoluzione, la transizione e il distacco dello strato limite;
- dal *numero di Mach* $"Ma" = U_infinity / c_"suono"$, trascurabile nel regime incomprimibile ($"Ma" lt.eq 0.3$) e rilevante solo alle alte velocità.

*Condizioni di utilizzo e comportamento.* Il coefficiente $C_"L"$ viene utilizzato nei flussi esterni — tipicamente ad alti numeri di Reynolds e in regime di similitudine dinamica — ogni volta che occorre quantificare o confrontare la forza sostentante o deviatrice su profili e ali aeronautiche, pale di turbine e compressori, eliche, derive navali, appendici aerodinamiche di autoveicoli (*deportanza*) o corpi dotati di circolazione. In regime di flusso aderente $C_"L"$ cresce approssimativamente linearmente con $alpha$; superato un angolo critico, tuttavia, l'intenso gradiente avverso sul dorso provoca il distacco massivo dello strato limite (*stallo*, analizzato più avanti nel paragrafo sulla separazione), con un brusco crollo della portanza.

== Determinazione sperimentale del coefficiente di resistenza

Lo studio di un corpo tozzo (sfera o cilindro di diametro $D$) investito da una corrente uniforme a velocità $U_infinity$ in un fluido a densità costante si articola su due livelli: un'analisi *fenomenologica* della struttura del campo di moto e un'analisi *quantitativa* della forza di resistenza $F_"D"$ esercitata dal fluido sul corpo (e reciprocamente dal corpo sul fluido). Adimensionalizzando $F_"D"$ si ottiene il coefficiente di resistenza aerodinamico $C_"D"$, che in regime incomprimibile dipende unicamente dal numero di Reynolds $"Re"_D = (U_infinity D) / nu$.

Occorre tuttavia osservare che $C_"D"$ non è una costante puramente geometrica del corpo, ma una proprietà congiunta della *geometria del corpo* e delle *caratteristiche del campo di moto incidente*: variando uniformità, livello di turbolenza o confinamento laterale della corrente varia anche $C_"D"$ (e in correnti asimmetriche può comparire portanza). Per isolare la risposta intrinseca del corpo, le prove sperimentali richiedono una corrente uniforme e quasi priva di turbolenza.




== Strato limite

#domanda-esame(numero: 34)[Spiegare il concetto di strato limite secondo Prandtl. Quali sono le ipotesi principali del modello (approssimazione) di strato limite?]

=== Origine fisica, diffusione molecolare e strato limite atmosferico
Quando il numero di Reynolds è molto grande ($"Re" >> 1$), nella maggior parte del fluido la convezione domina nettamente sulla viscosità. Verrebbe quindi da eliminare il termine viscoso dalle equazioni di Navier-Stokes, ma non possiamo farlo: perderemmo la condizione di aderenza a parete, cambiando completamente la fisica del problema.

Per capire perché la viscosità non possa mai sparire vicino a una superficie solida (localmente approssimabile come piana), basta seguire come varia la velocità partendo dalla parete:
- *sulla parete* il fluido è fermo per la condizione di aderenza (*no-slip*, $arrow(u) = arrow(0)$), e la velocità deve raccordarsi senza discontinuità al resto della corrente;
- *lontano dalla parete* la velocità torna quella della corrente esterna $U_infinity$: aumentando $"Re"$ (per esempio incrementando $U_infinity$), cresce il salto di velocità tra parete e flusso esterno e si formano gradienti normali sempre più ripidi;
- *il bilancio degli sforzi*: gli sforzi viscosi $tau$, come ogni flusso diffusivo (ad esempio il calore nella legge di Fourier), sono proporzionali ai gradienti della grandezza trasportata. Un gradiente molto intenso vicino alla parete compensa quindi la piccolezza della viscosità $nu$: anche se $1 / "Re"$ è minuscolo ($10^(-5)$ o persino $10^(-9)$), in questa zona gli effetti viscosi restano sempre dello stesso ordine di quelli inerziali.

La viscosità non sparisce dunque ad alti $"Re"$, ma resta confinata — e pienamente attiva — in una fascia sottile adiacente alla parete di spessore caratteristico $delta$: è lo *strato limite*, la regione in cui si concentrano i forti gradienti trasversali di velocità (ed eventualmente di temperatura).

Per capire come si forma nel caso più semplice, senza complicazioni legate alla curvatura, prendiamo una *lastra piana* di lunghezza $L$ e spessore trascurabile, investita da una corrente uniforme $arrow(u) = (U_infinity, 0)$. Poiché a monte il flusso scorre parallelo alla lastra (senza velocità verticale), il rallentamento imposto dall'aderenza non può risalire nel fluido per convezione, ma si propaga trasversalmente per *diffusione viscosa*.

#nota[
  *La viscosità come diffusione di quantità di moto*: a livello microscopico, la viscosità cinematica $nu$ misura quanto velocemente il moto caotico delle molecole diffonde la quantità di moto. Le molecole che urtano la parete azzerano la loro velocità media e, rimbalzando per agitazione termica verso gli strati vicini più rapidi, li frenano (un po' come persone che entrano di lato in un corridoio affollato, rallentando chi cammina dritto).

  Trattandosi di un meccanismo molecolare, questa diffusione trasversale è molto *lenta* rispetto al tempo convettivo $L / U_infinity$ con cui il fluido percorre la lastra: così, mentre la corrente avanza verso valle (a $x$ crescente), il rallentamento riesce via via a raggiungere quote $y$ sempre più alte.
]

#block(breakable: false)[=== Sviluppo su lastra piana, spessore caratteristico e continuità

Consideriamo un moto bidimensionale, stazionario ($partial / (partial t) = 0$) e incomprimibile su una lastra piana fissa di lunghezza $L$. Scegliamo la coordinata longitudinale $x$ lungo la parete a partire dal bordo d'attacco e la coordinata normale $y$ (equivalenti a $x_1, x_2$ in notazione indiciale), con componenti di velocità $(u, v)$ (cioè $u_1, u_2$). L'equazione di Navier-Stokes stazionaria è:
$
  (arrow(u) dot nabla) arrow(u) = - 1 / rho nabla p + nu nabla^2 arrow(u).
$

Spostandosi dal bordo d'attacco ($x = 0$) verso il bordo d'uscita ($x = L$), la diffusione ha sempre più tempo per propagare il deficit di quantità di moto lungo $y$: di conseguenza, lo spessore $delta(x)$ dello strato limite cresce progressivamente con $x$.



#grid(
  columns: (1.1fr, 0.9fr),
  gutter: 1em,
  [#figure(fit-box(include "../figs/dispensa-meccanica-dei-fluidi-2-fasi-202612021912-fig02.typ"))],
  [#figure(fit-box(include "../figs/dispensa-meccanica-dei-fluidi-2-fasi-202612021912-fig03.typ"))],
)
]
Dato che $u(x, y)$ tende a $U_infinity$ solo asintoticamente, per definire lo spessore in modo operativo si prende la quota alla quale la velocità longitudinale raggiunge il $95\%$ o il $99\%$ di quella esterna:
$
  u(x, delta_(95)) = 0.95 U_infinity quad "oppure" quad u(x, delta_(99)) = 0.99 U_infinity.
$


Sperimentalmente, anche al bordo d'uscita dove raggiunge il massimo sviluppo, lo strato limite resta di diversi ordini di grandezza più sottile della lastra. Vale quindi l'ipotesi di #ipotesi[*strato limite sottile*], cioè una netta *separazione delle scale*:
$
  delta(x) << L quad ("ovvero" quad delta / L << 1).
$
È proprio questa ipotesi a permettere di semplificare drasticamente le equazioni di Navier-Stokes al suo interno.

Vediamo subito il primo effetto sull'*equazione di continuità* bidimensionale. Nello strato limite, lungo la lastra il flusso varia sulle scale $x tilde.op L$ e $u tilde.op U_infinity$; in direzione normale, invece, le variazioni avvengono nello spessore $y tilde.op delta$ con una velocità verticale di scala $v tilde.op V$ (ancora incognita).

Affinché i due termini della continuità si bilancino senza ridursi a un moto banalmente parallelo ($v = 0$ e $u$ indipendente da $x$), devono avere lo stesso ordine di grandezza:
$
  (partial u) / (partial x) + (partial v) / (partial y) = 0
  #passo[ordini di grandezza]
  U_infinity / L tilde.op V / delta
  #passo[scala di $v$]
  V tilde.op U_infinity delta / L << U_infinity.
$
Alla separazione geometrica ($delta << L$) corrisponde quindi una separazione delle velocità: la componente normale $v$ è molto più piccola di $U_infinity$.

Attenzione però: $v << U_infinity$ *non* significa che il termine convettivo trasversale $v (partial u) / (partial y)$ sia trascurabile nell'equazione della quantità di moto. La piccolezza di $v$ è infatti compensata dall'enorme gradiente normale ($partial u slash partial y tilde.op U_infinity slash delta$), tanto che il fattore $delta$ si semplifica:
$
  v (partial u) / (partial y) tilde.op (U_infinity delta / L) dot U_infinity / delta = U_infinity^2 / L tilde.op u (partial u) / (partial x).
$
I due termini convettivi restano quindi dello stesso ordine di grandezza e vanno mantenuti entrambi.
=== Equazioni approssimate dello strato limite (equazioni di Prandtl)

Seguendo un procedimento analogo a quello dell'approssimazione di Stokes per $"Re" arrow.r 0$, sfruttiamo la separazione di scale $delta / L << 1$ e la stima $V tilde.op U_infinity delta / L$ per ricavare le *equazioni approssimate dello strato limite* (equazioni di Prandtl), stimando gli ordini di grandezza di tutti i termini nelle due componenti scalari dell'equazione di Navier-Stokes stazionaria e ottenendo un sistema risolvibile analiticamente. Le ipotesi adottate sono:
- moto bidimensionale nel piano $(x, y)$ con componenti di velocità $(u, v)$, in regime stazionario ($partial slash partial t = 0$);
- #ipotesi[fluido newtoniano incomprimibile a densità costante] ($rho = "cost"$, $nu = mu slash rho$);
- forze di volume trascurabili (o assorbite nella pressione motrice);
- separazione di scale $delta << L$, con $L$ scala longitudinale lungo $x$ e $delta$ scala trasversale lungo $y$;
- scala della velocità longitudinale $u$ pari a $U_infinity$.

==== Bilancio longitudinale, spessore dello strato limite e scala di pressione

#tappa[Componente longitudinale lungo $x$:]
$
  u (partial u) / (partial x) + v (partial u) / (partial y) = - 1 / rho (partial p) / (partial x) + nu ((partial^2 u) / (partial x^2) + (partial^2 u) / (partial y^2)).
$
Indicata con $Delta p_x$ la variazione caratteristica di pressione sulla lunghezza longitudinale $L$, valutiamo l'ordine di grandezza di ogni termine:
$
  underbrace(U_infinity^2 / L + (U_infinity delta / L) U_infinity / delta, #text(size:13pt)[$tilde.op U_infinity^2 / L$])
  tilde.op (Delta p_x) / (rho L)
  + underbrace(nu U_infinity / L^2 << nu U_infinity / delta^2, "termini viscosi").
$
Entrambi i termini convettivi hanno ordine di grandezza $U_infinity^2 / L$. Nei termini viscosi, invece, il rapporto tra diffusione longitudinale e diffusione trasversale vale:
$
  (nu U_infinity / L^2) / (nu U_infinity / delta^2) = (delta / L)^2 << 1.
$
La diffusione longitudinale $nu (partial^2 u) / (partial x^2)$ è pertanto trascurabile rispetto alla diffusione normale $nu (partial^2 u) / (partial y^2)$, e l'equazione longitudinale si riduce a:
$
  u (partial u) / (partial x) + v (partial u) / (partial y) = - 1 / rho (partial p) / (partial x) + nu (partial^2 u) / (partial y^2).
$

#tappa[Bilancio convezione--diffusione e scala dello spessore $delta$:] per definizione, lo strato limite è la regione in cui gli effetti convettivi e gli effetti diffusivi viscosi si bilanciano, avendo il medesimo ordine di grandezza:
$
  & U_infinity^2 / L tilde.op nu U_infinity / delta^2 && #motivo[bilancio inerzia--viscosità] \
  & (delta / L)^2 tilde.op nu / (U_infinity L) = "Re"_L^(-1) && #motivo[moltiplico per $delta^2 slash (U_infinity^2 L)$] \ 
  & delta / L tilde.op "Re"_L^(-1/2), quad "con" quad "Re"_L = (U_infinity L) / nu. && #motivo[legge di scala dello strato limite]
$ <eq:scala-delta>

#nota[
  *Legge di scala fondamentale dello strato limite*:
  $
    delta / L tilde.op "Re"_L^(-1/2).
  $
  All'aumentare del numero di Reynolds $"Re"_L$, la convezione prevale progressivamente sulla diffusione viscosa, confinando quest'ultima in uno strato limite di spessore relativo sempre più sottile. La relazione @eq:scala-delta conferma inoltre a posteriori la validità dell'ipotesi di strato limite sottile ($delta << L$) per $"Re"_L >> 1$.
]

#tappa[Scala delle variazioni longitudinali di pressione:] il gradiente longitudinale di pressione si adegua all'ordine di grandezza comune dei termini convettivi e diffusivi (che coincidono nello strato limite):
$
  (Delta p_x) / (rho L) tilde.op U_infinity^2 / L
  #passo[risolvo per $Delta p_x$]
  Delta p_x tilde.op rho U_infinity^2.
$
Le variazioni longitudinali di pressione scalano quindi con la pressione dinamica $rho U_infinity^2$ imposta dal flusso esterno.

==== Bilancio trasversale e sistema finale di Prandtl

#tappa[Componente normale lungo $y$:]
$
  u (partial v) / (partial x) + v (partial v) / (partial y) = - 1 / rho (partial p) / (partial y) + nu ((partial^2 v) / (partial x^2) + (partial^2 v) / (partial y^2)).
$
Indicata con $Delta p_y$ la variazione caratteristica di pressione attraverso lo spessore $delta$, e ricordando che $V tilde.op U_infinity delta / L$ e che $nu / delta^2 tilde.op U_infinity / L$, si stima l'ordine di grandezza di ciascun termine:
$
  underbrace(U_infinity (U_infinity delta / L) / L + (U_infinity delta / L) (U_infinity delta / L) / delta, tilde.op (U_infinity^2 delta) / L^2)
  tilde.op (Delta p_y) / (rho delta)
  + underbrace(nu (U_infinity delta) / L^3 << nu (U_infinity delta / L) / delta^2, tilde.op (U_infinity^2 delta) / L^2).
$
Tutti i termini dominanti dell'equazione normale sono di ordine $delta / L$ rispetto a quelli dell'equazione longitudinale. Uguagliando il termine barico trasversale all'ordine di grandezza comune dei termini inerziali e viscoso trasversale si ottiene:
$
  (Delta p_y) / (rho delta) &tilde.op (U_infinity^2 delta) / L^2 && #motivo[bilancio normale] \
  Delta p_y &tilde.op rho U_infinity^2 (delta / L)^2 && #motivo[moltiplico per $rho delta$] \
  (Delta p_y) / (Delta p_x) &tilde.op (delta / L)^2 tilde.op "Re"_L^(-1) << 1. && #motivo[confronto con $Delta p_x tilde.op rho U_infinity^2$]
$
Le variazioni di pressione attraverso lo spessore dello strato limite sono di ordine $(delta / L)^2 << 1$ rispetto alle variazioni longitudinali e risultano pertanto trascurabili. L'intera equazione della componente normale, essendo di ordine inferiore rispetto a quella longitudinale, si riduce al primo ordine a:
$
  (partial p) / (partial y) approx 0,
$
il che significa che la pressione non varia trasversalmente attraverso lo strato limite ed è imposta direttamente dal flusso esterno: $p(x, y) approx p_e (x)$.

#block(breakable: false)[
  Riassumendo, le *equazioni dello strato limite laminare, piano e stazionario* (equazioni di Prandtl) formano il sistema:
  $
    cases(
      (partial u) / (partial x) + (partial v) / (partial y) = 0,
      u (partial u) / (partial x) + v (partial u) / (partial y) = - 1 / rho (dif p_e) / (dif x) + nu (partial^2 u) / (partial y^2),
      (partial p) / (partial y) = 0,
    )
  $ <eq:prandtl>
  corredato dalle condizioni al contorno di aderenza a parete ($u = v = 0$ per $y = 0$) e di raccordo con la corrente esterna ($u arrow.r U_infinity$ per $y >> delta$). Nel caso particolare di corrente esterna uniforme su lastra piana si ha $(dif p_e) / (dif x) = 0$; in generale, se il flusso esterno varia con $x$ ($U_e (x)$, velocità al bordo esterno dello strato limite), il gradiente di pressione è determinato dal moto esterno ideale tramite $U_e (dif U_e) / (dif x) = -(1 / rho) (dif p_e) / (dif x)$.
]

La semplificazione @eq:prandtl riduce dunque le equazioni di Navier-Stokes a un sistema parabolico risolubile per via analitica o semi-analitica (ad esempio mediante variabili di similarità su lastra piana), preservando interamente il bilancio tra inerzia, pressione esterna e diffusione trasversale.

=== Applicazione: stabilità dell'equilibrio nell'esperimento della bobina

Un'applicazione significativa delle equazioni di Prandtl riguarda l'esperimento della bobina: un disco di carta (o cartoncino leggero) mantenuto sospeso sotto una bobina soffiando aria nel condotto verticale centrale. L'aria defluisce radialmente nella sottile intercapedine tra il piano inferiore della bobina e il disco, di altezza $h$ molto minore dell'estensione radiale $L = r_2 - r_1$ del meato ($h << L$): siamo dunque nuovamente in presenza di una netta separazione di scale.

In una prima modellazione con *fluido ideale* (equazione di Bernoulli, assumendo un profilo di velocità uniforme attraverso l'altezza $h$ del meato e trascurando gli effetti viscosi), la forza aerodinamica di portanza risultava  $F_"L" (h) prop 1 slash h^2$, funzione strettamente decrescente dell'altezza $h$ del meato. L'intersezione tra la curva $F_"L" (h)$ e la forza peso costante $P$ del cartoncino individuava una posizione di equilibrio, tuttavia *instabile*:
- una piccola diminuzione della portata (o una perturbazione che faccia aumentare $h$) riduce $F_"L"$ al di sotto di $P$: il cartoncino scende, $h$ aumenta ulteriormente, $F_"L"$ cala ancora e il cartoncino cade;
- un piccolo aumento della portata fa superare $P$ a $F_"L"$: il cartoncino sale, $h$ si riduce e $F_"L"$ cresce ulteriormente, allontanando il sistema dall'equilibrio.

Inoltre, per $h arrow.r 0$ il modello ideale prevede una portanza divergente, priva di significato fisico.

Tale modello non spiega dunque l'equilibrio *stabile* osservato sperimentalmente. Per comprenderlo occorre includere gli *effetti viscosi*: lungo le due pareti del meato (superiore e inferiore) si sviluppano due strati limite che, procedendo radialmente verso l'uscita, crescono fino a fondersi occupando l'intera altezza $h$ del canale (analogamente al moto sviluppato in una condotta).

Applicando le equazioni di Prandtl a questo moto confinato si ottiene la reale distribuzione radiale di pressione e la conseguente curva di portanza viscosa $F_"L" (h)$. Quando $h$ è sufficientemente grande, la soluzione viscosa si raccorda a quella di Bernoulli; al ridursi di $h$, invece, gli effetti viscosi diventano dominanti e la dissipazione viscosa frena il deflusso nel meato: la curva di Prandtl si discosta nettamente da Bernoulli, presentando un ramo crescente ($(dif F_"L") / (dif h) > 0$) per piccoli valori di $h$ e, dopo aver raggiunto un massimo, decresce fino ad annullarsi per $h arrow.r 0$.

#figure(include "../figs/dispensa-meccanica-dei-fluidi-2-fasi-202612021912-fig05.typ")

Questa deviazione produce una nuova intersezione con la retta del peso $P$ sul ramo crescente della curva $F_"L" (h)$, in corrispondenza di un'altezza $h_"eq"$ che costituisce una condizione di *equilibrio stabile*, proprio quella osservata nell'esperimento:
- se un'oscillazione della portata aumenta temporaneamente $F_"L" > P$, il cartoncino sale, $h$ diminuisce e, muovendosi lungo il ramo crescente della curva viscosa, $F_"L"$ si riduce fino a riportare il sistema all'equilibrio;
- viceversa, se $F_"L"$ cala momentaneamente al di sotto di $P$, il cartoncino scende, $h$ aumenta e la forza aerodinamica cresce nuovamente riportando il cartoncino nella posizione di equilibrio.

== Distacco dello strato limite ed evoluzione della scia

#domanda-esame(numero: 32)[Spiegare il concetto di separazione del flusso su un profilo alare e su un corpo tozzo. Quali fattori fisici la favoriscono o la ritardano?]

Per numeri di Reynolds molto piccoli ($"Re" << 1$, regime di Stokes), gli effetti viscosi dominano l'intero campo di moto e non si forma alcuno strato limite. Al crescere di $"Re"$ il trasporto convettivo prevale in una porzione sempre più ampia del dominio e, per $"Re" >> 1$, gli effetti diffusivi viscosi restano confinati in una regione sottile adiacente alla parete: lo strato limite, il cui spessore relativo scala come $delta slash L tilde.op "Re"^(-1/2)$. Per comprendere come l'insorgenza dello strato limite conduca alla nascita delle regioni di ricircolo e al distacco, occorre partire dalla distribuzione di pressione imposta dal campo di moto esterno.

=== Distribuzione di pressione nel moto a potenziale e gradiente favorevole/avverso
Consideriamo come riferimento la soluzione del moto a potenziale attorno a un corpo tozzo (un cilindro o una sfera), parametrizzandone la superficie tramite l'angolo $theta in [0, pi]$ (con $theta = 0$ al punto di ristagno anteriore, $theta = pi slash 2$ alla sommità e $theta = pi$ al punto di ristagno posteriore) e la coordinata curvilinea $s$ lungo la parete. Nel flusso esterno ideale e stazionario vale il teorema di Bernoulli:

#figure(include "../figs/dispensa-meccanica-dei-fluidi-2-fasi-202612021925-fig01.typ")
$
  p(s) + 1 / 2 rho U_e (s)^2 = "cost"
$
dove $U_e (s)$ è, come già visto, la velocità al bordo esterno dello strato limite. La geometria del corpo impone quindi due regioni qualitativamente opposte:
- *Lato sopravento* ($0 < theta < pi slash 2$): la corrente esterna accelera da $U_e = 0$ (ristagno, $p = p_"max"$) fino alla velocità massima $U_"max"$ (pressione minima $p_"min"$). Il gradiente di pressione è negativo,
  $
    (partial p) / (partial s) < 0,
  $
  ed è detto *favorevole*, poiché il fluido procede da pressioni maggiori verso pressioni minori e la spinta barica sostiene e accelera il moto nello strato limite.
- *Lato sottovento* ($pi slash 2 < theta < pi$): superata la sommità, la velocità esterna decresce da $U_"max"$ a $0$ e la pressione risale da $p_"min"$ a $p_"max"$. Il gradiente di pressione è positivo,
  $
    (partial p) / (partial s) > 0,
  $
  ed è detto *avverso* (o sfavorevole), poiché il fluido deve avanzare contro pressioni crescenti.



=== Meccanismo di distacco, flusso di ritorno e bolle di ricircolo

Finché lo strato limite evolve sul lato sopravento, il gradiente favorevole accelera il fluido compensando l'azione frenante della parete e mantiene lo strato limite aderente. #grid(
  columns: (1.05fr, 0.95fr),
  gutter: 1em,
  [Superato il punto di pressione minima ($theta = pi slash 2$), lo strato limite incontra il gradiente avverso ($partial p slash partial s > 0$). Sulla parete vige la condizione di aderenza ($u = 0$), per cui gli strati fluidi immediatamente adiacenti alla superficie dispongono di pochissima quantità di moto e sono i primi a cedere: l'azione frenante del gradiente avverso li rallenta progressivamente, il profilo di velocità si deforma fino ad annullare la propria derivata a parete e, oltre tale punto, si inverte (*inversione del profilo di velocità* $u(n)$ in prossimità della parete), generando un *flusso di ritorno* diretto verso monte.],
  [#fit-box[#include "../figs/cap8-fig05.typ"]],
)

Dall'analisi di scala della pressione dinamica del moto esterno, la variazione caratteristica di pressione lungo il corpo scala come:
$
  Delta p tilde.op rho U_infinity^2, quad [rho U_infinity^2] = "kg" / "m"^3 dot "m"^2 / "s"^2 = "kg" / ("m" dot "s"^2) = "Pa".
$
All'aumentare della velocità asintotica $U_infinity$ (e quindi di $"Re"$), le variazioni di pressione lungo la superficie crescono come $U_infinity^2$: il gradiente di pressione spinge più energicamente il fluido sul lato sopravento, ma lo contrasta con forza crescente sulla faccia sottovento, rendendo sempre più pronunciato il flusso di ritorno. 


Quando il flusso di ritorno si instaura, nella regione a valle si incontrano fluido proveniente da monte e fluido risalente da valle. In un fluido incomprimibile ($rho = "cost"$, $nabla dot arrow(u) = 0$) un accumulo locale di massa è fisicamente impossibile: il fluido è costretto ad allontanarsi dalla parete. La linea di corrente che seguiva la superficie si stacca dal corpo — fenomeno noto come distacco (o separazione) dello strato limite — racchiudendo a valle una coppia di regioni di ricircolo.

Le due bolle di ricircolo sono controrotanti e costituiscono veri e propri serbatoi della vorticità generata negli strati limite a monte e trasportata verso valle:
- nello strato limite superiore, la velocità cresce allontanandosi dalla parete; il gradiente di velocità imprime alle particelle fluide una *vorticità* in senso orario che, trasportata a valle, alimenta la rotazione oraria della bolla superiore;
- nello strato limite inferiore, per simmetria, la vorticità ha verso opposto e alimenta la rotazione antioraria della bolla inferiore.

Le due bolle condividono una *superficie di contatto* lungo l'asse di simmetria della scia: attraverso di essa entrano in contatto particelle fluide dotate di vorticità di uguale intensità ma segno opposto, consentendone l'*elisione* (dissipazione reciproca). Proprio questo equilibrio tra produzione di vorticità negli strati limite ed elisione lungo la superficie di contatto permette al campo di moto di rimanere *stazionario* finché $"Re"$ è sufficientemente basso.

=== Mancato recupero di pressione, resistenza di forma ed evoluzione per $5 lt.tilde "Re" lt.tilde 40$

La presenza della zona di ricircolo modifica profondamente l'andamento della pressione sulla faccia posteriore del corpo: a valle del punto di distacco il campo di moto non è più in grado di sostenere un gradiente di pressione longitudinale. Di conseguenza la pressione non recupera il valore $p_"max"$ previsto dal moto a potenziale, ma resta pressoché costante al basso valore assunto in corrispondenza del punto di distacco.

#nota[
  *Chiarimento fisico:* la pressione pressoché costante nella regione di scia *non* è una conseguenza della relazione dello strato limite $(partial p) / (partial n) = 0$ (che riguarda la direzione normale alla parete entro uno strato sottile), bensì del fatto che il campo di moto ricircolante a valle del distacco non riesce a sostenere un gradiente di pressione longitudinale.
]

#figure(include "../figs/dispensa-meccanica-dei-fluidi-2-fasi-202612021925-fig03.typ")

Il mancato recupero di pressione genera una differenza di pressione netta $Delta p$ tra faccia sopravento e faccia sottovento, tanto più elevata quanto più a monte avviene il distacco: questa asimmetria produce la *resistenza di forma*. Richiamando la definizione del coefficiente di resistenza $C_"D"$ tramite la forza totale di resistenza $F_"D"$,
$
  F_"D" = 1 / 2 rho U_infinity^2 S thin C_"D",
$
dove $S$ è l'area frontale di riferimento (con $[F_"D"] = "N"$ e quindi $[C_"D"] = 1$), l'espressione integrale adimensionale di $C_"D"$ (ricavata nel regime ad alto numero di Reynolds), proiettata lungo la direzione della corrente $hat(i)$, evidenzia i due contributi fisici:
$
  C_"D" = 2 / pi integral_(tilde(S)) (- tilde(p) arrow(n) + 1 / "Re"_a tilde(bold(tau)) dot arrow(n)) dot hat(i) dif tilde(S),
$
valida per la sfera con $S = pi a^2$, dove $tilde(p)$ è la pressione adimensionale, $tilde(bold(tau))$ il tensore degli sforzi viscosi adimensionale e $arrow(n)$ la normale uscente dalla superficie adimensionale $tilde(S)$. Il primo termine rappresenta la resistenza di pressione (di forma), il secondo la resistenza viscosa (di attrito), tenendo presente che dentro lo strato limite gli sforzi adimensionali $tilde(bold(tau))$ scalano come $"Re"^(1 slash 2)$, sicché il contributo d'attrito decresce solo come $"Re"^(-1 slash 2)$.

Poiché la comparsa dello strato limite e delle bolle di ricircolo è incompatibile con il moto puramente viscoso di Stokes, la curva reale di $C_"D" ("Re")$ si discosta progressivamente dalla legge $C_"D" = 24 slash "Re"$. Per il cilindro, nell'intervallo $5 lt.tilde "Re" lt.tilde 40$:
- all'aumentare di $"Re"$, il punto di distacco risale sempre più a monte;
- le due bolle di ricircolo si allungano per estendere la superficie di contatto necessaria a elidere la maggiore vorticità prodotta negli strati limite;
- l'incremento della resistenza di forma è parzialmente compensato dal calo del contributo viscoso ($tilde.op "Re"^(-1 slash 2)$), appiattendo l'andamento complessivo di $C_"D" ("Re")$.

=== Instabilità della scia di von Kármán e media temporale di $C_"D"$

Al crescere ulteriore di $"Re"$, le bolle raggiungono attorno a $"Re" approx 40$ una lunghezza di circa $2 D$ e perdono stabilità, dando origine al rilascio alternato periodico della scia di von Kármán. Fino a $"Re" approx 40$ il campo è stazionario e $C_"D"$ è costante; oltre $"Re" gt.tilde 40$ il campo diventa instazionario e nei diagrammi $C_"D" ("Re")$ si riporta la *media temporale* valutata su più cicli di distacco. Tra $"Re" tilde.op 10^2$ e $"Re" tilde.op 10^5$ la scia diviene progressivamente turbolenta e il valore medio di $C_"D"$ resta su un plateau quasi costante fino a $"Re" approx 10^5$.

=== Corpo tozzo, profilo alare e fattori che governano la separazione

Il fenomeno della separazione assume manifestazioni e conseguenze aerodinamiche diverse in funzione della geometria del corpo e dello stato dello strato limite:
- *Corpo tozzo (sfera, cilindro):* la forte curvatura genera un intenso gradiente di pressione avverso ($(partial p) / (partial s) > 0$) subito a valle della sommità, provocando un distacco precoce, una scia ampia e un marcato mancato recupero di pressione (*resistenza di forma*).
- *Profilo alare e fenomeno dello stallo:* a piccoli angoli d'incidenza, la geometria affusolata mantiene un gradiente avverso dolce e confina il distacco in prossimità del bordo d'uscita (garantendo bassa resistenza e alta portanza); ad angoli d'incidenza elevati, invece, il gradiente avverso sul dorso si acuisce e il punto di separazione risale verso il bordo d'attacco, generando una scia estesa e provocando lo *stallo* (brusco crollo della portanza e impennata della resistenza).

Più in generale, *favoriscono la separazione* un gradiente di pressione avverso intenso ($Delta p tilde.op rho U_infinity^2$), uno strato limite laminare (caratterizzato da un profilo di velocità meno pieno e scarsa quantità di moto in prossimità della parete) e un'elevata curvatura o incidenza; al contrario, *ritardano la separazione* la profilatura aerodinamica, la transizione a uno strato limite turbolento (inducibile anche mediante rugosità superficiale o *vortex generators*) e l'aspirazione a parete (*suction*), strategie analizzate nel paragrafo seguente.

== Crisi della resistenza e controllo dello strato limite

#domanda-esame(numero: 33)[Tracciare la dipendenza del coefficiente di resistenza di una sfera dal numero di Reynolds. Che cosa causa la cosiddetta "crisi" del coefficiente di resistenza?]

La curva sperimentale del coefficiente di resistenza $C_"D" ("Re"_D)$ di una sfera liscia in scala bilogaritmica attraversa tre regimi caratteristici:
- *Tratto viscoso di Stokes ($"Re"_D lt.eq 1$):* il coefficiente segue la legge teorica $C_"D" = 24 / "Re"_D$, ossia una retta decrescente di pendenza $-1$, in ottimo accordo con i dati fino a $"Re"_D approx 1$.
- *Regime intermedio e plateau subcritico:* oltre $"Re"_D approx 2 div 3$ la curva sperimentale risale progressivamente sopra la retta di Stokes con la comparsa delle bolle di ricircolo (attorno a $"Re"_D approx 20$) e della scia instabile, assestandosi poi su un ampio plateau quasi costante ($C_"D" approx 0.5$ come media temporale nell'intervallo $10^3 lt.eq "Re"_D lt.eq 2 times 10^5$).
- *Crisi della resistenza:* attorno a un numero di Reynolds critico $"Re"_c approx 3 times 10^5$ per la sfera liscia (e $"Re"_c approx 2 times 10^5$ per il cilindro), il coefficiente di resistenza subisce un crollo improvviso e marcato — noto come *crisi della resistenza* (_drag crisis_) — passando bruscamente da circa $0.5$ a circa $0.1$ (riducendosi di un fattore $approx 5$), per poi risalire leggermente a $"Re"_D$ ancora più elevati.

#figure(include "../figs/dispensa-meccanica-dei-fluidi-2-fasi-202612021925-fig02.typ")

=== Transizione dello strato limite alla turbolenza e meccanismo della crisi

Per comprendere la caduta brusca di $C_"D"$ occorre distinguere la natura della scia da quella dello strato limite:
- *Regime subcritico* ($"Re" < "Re"_c$): benché la scia a valle sia già fortemente turbolenta, lo *strato limite* che si sviluppa sulla parte anteriore del corpo rimane *laminare* (con spessore decrescente come $delta slash D tilde.op "Re"^(-1/2)$).
- *Regime supercritico* ($"Re" gt.eq "Re"_c$): la transizione alla turbolenza investe lo stesso *strato limite*.

#nota-attenzione(titolo: "Attenzione — Scia turbolenta contro strato limite turbolento")[La crisi della resistenza non coincide con la comparsa della turbolenza nella scia (che avviene già a numeri di Reynolds molto più bassi), bensì con la transizione alla turbolenza dello *strato limite* sulla superficie anteriore del corpo.]

La turbolenza rende molto più efficiente il trasporto trasversale di quantità di moto rispetto alla sola diffusione viscosa molecolare (come verrà formalizzato nel capitolo sulla turbolenza). Di conseguenza, a parità di parete e di corrente esterna, il profilo di velocità $u(n)$ nello strato limite cambia radicalmente forma: rispetto al profilo laminare, il profilo turbolento è molto più *pieno* e omogeneo in quasi tutto lo spessore, concentrando il forte gradiente di velocità in una fascia sottilissima immediatamente adiacente alla parete. A parità di distanza dalla parete, le particelle fluide nello strato limite turbolento possiedono dunque una velocità (e una quantità di moto) sensibilmente superiore rispetto al caso laminare.

Disporre di una maggiore quantità di moto in prossimità della parete consente allo strato limite turbolento di *contrastare più a lungo il gradiente di pressione avverso* sulla faccia sottovento. La catena causale della crisi della resistenza è quindi:
+ transizione dello strato limite da laminare a turbolento a $"Re" approx "Re"_c$;
+ profilo di velocità $u(n)$ più pieno vicino alla parete;
+ spostamento del punto di distacco più a valle lungo la superficie del corpo;
+ netta riduzione dell'ampiezza della scia turbolenta e maggiore recupero di pressione sulla faccia posteriore;
+ drastica diminuzione di $Delta p$, abbattimento della resistenza di forma e crollo di $C_"D"$.

#figure(include "../figs/dispensa-meccanica-dei-fluidi-2-fasi-202612021925-fig04.typ")

Il confronto tra regime subcritico ($"Re" < "Re"_c$, strato limite laminare) e regime supercritico ($"Re" > "Re"_c$, strato limite turbolento) mostra con evidenza come lo spostamento del punto di distacco verso valle restringa drasticamente la scia. Sulla curva $p(theta)$ ciò corrisponde a un prolungamento del tratto di recupero di pressione lungo la faccia posteriore, che avvicina la pressione a valle al valore del moto a potenziale e riduce l'integrale di pressione che determina la resistenza di forma. Così la dinamica di una pellicola fluida sottilissima (decine di micrometri–millimetro a $"Re" tilde.op 10^5$) controlla l'intero comportamento aerodinamico macroscopico del corpo: *agire sulla piccola scala consente di modificare la grande scala*.

#block(breakable: false)[=== Strategie di controllo del distacco

Poiché spostare il più possibile a valle il punto di distacco riduce drasticamente la resistenza di forma e i consumi energetici, in aerodinamica si adottano diverse strategie di controllo dello strato limite:

- *Profilatura aerodinamica (profilo alare):* la strategia più diretta consiste nel modificare la geometria macroscopica del corpo. Un profilo alare, oltre a generare portanza, è disegnato con una parte posteriore affusolata affinché il gradiente avverso sia dolce e il distacco avvenga quasi al bordo di uscita, minimizzando la scia e i consumi di carburante.]
- *Rugosità superficiale (geometria di piccola scala):* rendere la superficie rugosa anziché aerodinamicamente liscia introduce perturbazioni locali che destabilizzano lo strato limite laminare, anticipandone la transizione alla turbolenza a numeri di Reynolds molto inferiori (anche di un ordine di grandezza). Poiché le irregolarità modificano la geometria di piccola scala, anche il valore di $C_"D"$ dopo la crisi differisce da quello del corpo liscio.
  - *Esempio — Pallina da golf:* le fossette superficiali anticipano la crisi della resistenza al tipico regime di volo della pallina. Per una pallina di diametro $D approx 4.3 "cm" = 4.3 times 10^(-2) "m"$ in aria ($nu approx 1.5 times 10^(-5) "m"^2 slash "s"$) lanciata a $U_infinity approx 30 div 75 "m" slash "s"$, il numero di Reynolds vale:
    $
      "Re" = (U_infinity D) / nu approx ((30 div 75) dot 4.3 times 10^(-2)) / (1.5 times 10^(-5)) approx 9 times 10^4 div 2 times 10^5.
    $
    In questo intervallo una sfera liscia sarebbe ancora in regime subcritico ($C_"D" approx 0.5$), mentre la pallina bitorzoluta viaggia già in regime supercritico a bassa resistenza, coprendo gittate molto maggiori.
  - *Esempio — Pallone liscio (Super Tele):* un pallone completamente liscio calciato con forza parte in regime supercritico (basso $C_"D"$); rallentando per attrito scende improvvisamente sotto $"Re"_c$ ed entra in regime subcritico, dove la forza di resistenza aumenta bruscamente di un fattore $4 div 5$. Questa frenata repentina altera la traiettoria rendendola imprevedibile.
- *Generatori di vortici* (*vortex generators*): piccole appendici disposte sui profili alari degli aeromobili con la medesima funzione della rugosità: favoriscono la transizione alla turbolenza dello strato limite a numeri di Reynolds più bassi, ritardando il distacco e riducendo resistenza e consumi.
- *Aspirazione a parete* (*suction*): consiste nell'aspirare una piccola portata di fluido attraverso la superficie solida per rimuovere gli strati a bassa quantità di moto e mantenere lo strato limite aderente alla parete. Una piccola spesa energetica locale necessaria all'aspirazione evita il distacco e consente un risparmio energetico complessivo molto maggiore.

#mappa-decisionale[Mappa decisionale — Regimi di moto attorno a un corpo al variare di Re][
  #table(
    columns: (auto, 1fr, 1fr),
    [*Regime*], [*Dinamica dominante*], [*Campo di moto e resistenza*],
    [$"Re" << 1$ (Stokes)], [Scale diffusive (@eq:ns-adim), dinamica lineare, nessuno strato limite], [Linee quasi simmetriche; @eq:legge-stokes ($K = 6 pi$, $C_"D" = 24 / "Re"_D$)],
    [$5 lt.tilde "Re" lt.tilde 40$], [Emerge l'inerzia; gradiente avverso e flusso di ritorno], [Distacco e 2 bolle di ricircolo stazionarie; $C_"D"$ sopra Stokes],
    [$"Re" gt.tilde 40$], [Instabilità della scia per non linearità convettiva], [Scia periodica di von Kármán; $C_"D"$ inteso come media temporale],
    [$10^3 lt.tilde "Re" < "Re"_c$], [Strato limite laminare sottile (@eq:scala-delta, @eq:prandtl)], [Scia turbolenta ampia, scarso recupero di pressione; plateau $C_"D" approx 0.5$],
    [$"Re" >= "Re"_c$], [Transizione dello strato limite a turbolento (profilo più pieno)], [Distacco ritardato, scia stretta; crisi della resistenza ($C_"D" approx 0.1$)],
  )
]


