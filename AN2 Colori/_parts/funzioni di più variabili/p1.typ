#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Funzioni di più variabili

== Domini, grafici e insiemi di livello

=== Definizioni e notazione

Nelle applicazioni fisiche e geometriche una grandezza dipende quasi sempre da più parametri contemporaneamente (ad esempio, l'area di un rettangolo di lati $x$ e $y$ è $A(x, y) = x y$). I concetti nuovi del calcolo differenziale emergono già nel passaggio da una a due variabili, per poi estendersi in modo analogo a dimensione arbitraria.

- *Dimensione 2.* Preso un punto $P = (x, y) in RR^2$ e un sottoinsieme $D subset.eq RR^2$, una funzione reale di due variabili associa a ogni coppia $(x, y) in D$ un numero reale $f(x, y) in RR$ (indicato anche con $f(P)$). L'insieme $D = "dom"(f)$ è il *dominio* di $f$, ossia il più grande sottoinsieme di $RR^2$ in cui l'espressione è calcolabile.
- *Dimensione 3 e generale.* In $RR^3$ i punti hanno coordinate $P = (x, y, z)$, con $f: D subset.eq RR^3 -> RR$ e $f(x, y, z) in RR$. In generale, in $RR^n$ si scrive $P = (x_1, x_2, dots, x_n) in RR^n$ e $f: D subset.eq RR^n -> RR$.

=== Calcolo del dominio

Il dominio $D$ si determina imponendo le consuete condizioni di esistenza: denominatori non nulli, radicandi di radici pari non negativi e argomenti dei logaritmi strettamente positivi.

- *Funzioni ovunque definite.* Per $f(x, y) = x^2 + y^2$ e $f(x, y) = e^(x - y) cos(x y)$ non compaiono restrizioni algebriche o analitiche, quindi $D = RR^2$.
- *Esclusione di un punto.* Per $f(x, y) = (2x + y) / (x^2 + y^2)$ il denominatore si annulla solo nell'origine, perciò $D = RR^2 without {(0, 0)}$.
- *Ruolo dell'insieme ambiente.* Per $f(x, y) = e^(x + y^2) / (x - 3)$ il denominatore impone $x != 3$, ossia $D = {(x, y) in RR^2 | x != 3}$ (il piano privato della retta verticale $x = 3$). Specificare sempre l'ambiente evita ambiguità: l'equazione $x = 3$ rappresenta un *punto* in $RR$, una *retta verticale* in $RR^2$ e un *piano* perpendicolare all'asse $x$ in $RR^3$.

*Semipiano da disequazione lineare.* Per $f(x, y) = sqrt(y - x + 1)$ il radicando non negativo impone $y - x + 1 >= 0$, cioè $y >= x - 1$. La scrittura lega le due coordinate nello spazio ambiente $RR^2$: tracciata la retta di frontiera $y = x - 1$, passante per $(1, 0)$ e $(0, -1)$, i punti con ordinata maggiore o uguale formano la retta stessa e il *semipiano superiore*.

*Regione delimitata da un'iperbole.* Per $f(x, y) = log(1 - x y)$ l'argomento del logaritmo impone $1 - x y > 0$, ovvero $x y < 1$. Scrivere direttamente $y < 1/x$ è errato perché il segno di $x$ non è fissato:

$ x > 0 => y < 1/x, quad x < 0 => y > 1/x $

Per $x = 0$ oppure $y = 0$ si ottiene $0 < 1$, sempre vera (entrambi gli assi appartengono a $D$). La disuguaglianza stretta esclude i due rami dell'iperbole $y = 1/x$: $D$ è la regione compresa tra essi.

#nota-attenzione(titolo: "Attenzione — Disequazioni con incognite al denominatore")[
  Nel calcolo di un dominio nel piano, *non dividere mai* per una variabile ($x$ o $y$) senza distinguerne il segno: per $x < 0$ il verso della disuguaglianza si inverte e il caso $x = 0$ va sempre verificato separatamente.
]

==== Esempi in tre variabili

In $RR^3$ la rappresentazione geometrica dei domini è più complessa, ma il procedimento analitico resta identico. Per $f(x, y, z) = e^(x^2 + y^2 + z^2)$, ad esempio, l'esponenziale è sempre definito e si ha $D = RR^3$.

*Esclusione di un piano.* Per $f(x, y, z) = sqrt(x^2 + y^2) / (z - 2)$ la radice è sempre definita ($x^2 + y^2 >= 0$), mentre il denominatore richiede $z != 2$. Il dominio $D = {(x, y, z) in RR^3 | z != 2}$ coincide con lo spazio privato del piano orizzontale $z = 2$, parallelo al piano $x y$ (unione dei due semispazi superiore e inferiore).

*Interno di una sfera.* Per $f(x, y, z) = log(4 - x^2 - y^2 - z^2)$ occorre $4 - x^2 - y^2 - z^2 > 0$, ossia $x^2 + y^2 + z^2 < 4$. Poiché $sqrt(x^2 + y^2 + z^2)$ misura la distanza dall'origine, $D$ è l'insieme dei punti strettamente *interni alla sfera* centrata in $(0, 0, 0)$ di raggio $2$ (superficie esclusa).

=== Rappresentazione tramite grafico

Per una funzione di due variabili $f: D subset.eq RR^2 -> RR$, il *grafico* è il sottoinsieme dello spazio tridimensionale definito da:

$ G(f) = {(x, y, z) in RR^3 | (x, y) in D, quad z = f(x, y)} $

A ogni punto $(x, y) in D$ sul piano orizzontale si associa la quota $z = f(x, y)$: invece di una curva nel piano come in una variabile, il grafico descrive in genere una *superficie* nello spazio.

*Esempio della semisfera.* Si consideri $f(x, y) = sqrt(1 - x^2 - y^2)$. Il radicando non negativo impone $x^2 + y^2 <= 1$: il dominio $D$ è il cerchio chiuso di centro l'origine e raggio $1$. Sul grafico vale $z = sqrt(1 - x^2 - y^2) >= 0$; poiché $z >= 0$, elevando al quadrato senza introdurre soluzioni spurie si ottiene $x^2 + y^2 + z^2 = 1$, cioè la *semisfera superiore* di raggio $1$.

#v(0.8em)

#align(center)[
  #img-flag("appunti_an2-c1-p1-08", pagina: 7, src: "page_6_image_11.jpg", kind: "diagram", desc: "Sistema di assi (x, y, z) in R^3 con il cerchio chiuso D di centro l'origine (0, 0) e raggio 1 (x^2 + y^2 <= 1) sul piano xy e la semisfera superiore z = sqrt(1 - x^2 - y^2) (x^2 + y^2 + z^2 = 1, z >= 0) con intercette a quota 1 sugli assi")
]

#v(1em)

*Parallelo in una variabile.* L'analogo unidimensionale $f(x) = sqrt(1 - x^2)$ ha dominio $|x| <= 1$ e grafico $x^2 + y^2 = 1$ con $y >= 0$, ossia la semicirconferenza superiore di raggio $1$.

*Limite dimensionale.* Il grafico di una funzione di $n$ variabili vive in $RR^(n+1)$ ($1 -> RR^2$, $2 -> RR^3$, $3 -> RR^4$). Da $3$ variabili in su il grafico non è più rappresentabile nello spazio tridimensionale.

=== Insiemi di livello

Data $f: D subset.eq RR^2 -> RR$, l'*insieme di livello* $c in RR$ è il sottoinsieme del dominio $D$ in cui la funzione assume valore costante $c$:

$ f^(-1)(c) = {(x, y) in D | f(x, y) = c} $

La scrittura $f^(-1)(c)$ indica la controimmagine insiemistica di $c$, non la funzione inversa. In due variabili questi insiemi sono generalmente curve nel piano, dette *curve di livello*.

*Paraboloide di rotazione.* Per $f(x, y) = x^2 + y^2$ ($D = RR^2$) l'equazione $x^2 + y^2 = c$ varia con $c$:
- $c < 0$: insieme vuoto ($emptyset$);
- $c = 0$: solo l'origine $(0, 0)$;
- $c > 0$: circonferenze concentriche di centro $(0, 0)$ e raggio $sqrt(c)$ (es. $r = 1$ per $c = 1$, $r = 2$ per $c = 4$).

Geometricamente, ciascuna curva nasce sezionando il paraboloide $z = x^2 + y^2$ con il piano orizzontale $z = c$ e proiettando sul piano $x y$.

#fig-safe(
  include "../../figs/appunti_an2-c1-p1-10.typ",
  max-h: 5.2cm,
  caption: [Curve di livello nel piano $x y$ (sinistra) e sezione del paraboloide $z = x^2 + y^2$ con il piano $z = c$ (destra).],
)

*Applicazioni cartografiche e fisiche.* Le curve di livello rappresentano grandezze scalari su regioni piane senza disegnare grafici tridimensionali:
- *Isoipse:* curve di uguale quota del terreno su una carta topografica (es. $1500" m"$, $1700" m"$).
- *Isobare:* curve di uguale pressione atmosferica su una carta meteorologica (es. $950$, $1000$, $1010" hPa"$), dove anelli concentrici decrescenti segnalano una depressione.

*Superfici di livello in $RR^3$.* Per $f: D subset.eq RR^3 -> RR$, l'equazione $f(x, y, z) = c$ definisce in genere *superfici di livello* nello spazio. Per $f(x, y, z) = e^(x^2 + y^2 + z^2)$ ($D = RR^3$) l'equazione $e^(x^2 + y^2 + z^2) = c$ diventa:

$ x^2 + y^2 + z^2 = log c $

Per $c <= 0$ (e più in generale per $c < 1$, ove $log c < 0$) l'insieme è vuoto; per $c = 1$ si riduce all'origine, mentre per $c > 1$ si ottengono *sfere concentriche* di raggio $sqrt(log c)$.

*Iperboli di livello.* Per $f(x, y) = x y$ ($D = RR^2$) l'equazione $x y = c$ distingue tre casi:
- $c = 0$: $x = 0$ oppure $y = 0$, cioè gli *assi cartesiani*;
- $c > 0$: iperboli $y = c / x$ nel I e III quadrante (più distanti dall'origine al crescere di $c$);
- $c < 0$: iperboli $y = c / x$ nel II e IV quadrante.

Il fascio evidenzia le zone di positività e negatività e le direzioni di crescita o decrescita di $f$.

*Funzioni indipendenti da una variabile.* Se una funzione su $RR^2$ non dipende da una delle coordinate, le curve di livello degenerano in rette parallele a quell'asse:

- Per $f(x, y) = x^2$ (indipendente da $y$), $x^2 = c$ ($c > 0$) fornisce $x = plus.minus sqrt(c)$: *rette verticali*.
- Per $f(x, y) = y^2$ (indipendente da $x$), $y^2 = c$ ($c > 0$) fornisce $y = plus.minus sqrt(c)$: *rette orizzontali*.

==== Scheda rapida: superfici e quadriche notevoli in $RR^3$

Saper riconoscere a vista queste sei superfici è indispensabile per tracciare domini in $RR^3$, insiemi di integrazione negli integrali tripli e superfici per i flussi di Gauss e Stokes:

#table(
  columns: (1.35fr, 1.45fr, 1.8fr),
  table.header([*Superficie*], [*Equazione cartesiana*], [*Note geometriche e sezioni*]),
  [*Sfera (centro $O$)*], [$x^2 + y^2 + z^2 = R^2$], [Raggio $R > 0$; interno con $< R^2$, esterno con $> R^2$.],
  [*Sfera (centro $P_0$)*], [$(x - x_0)^2 + (y - y_0)^2 + (z - z_0)^2 = R^2$], [Sfera traslata di centro $P_0 = (x_0, y_0, z_0)$ e raggio $R$.],
  [*Ellissoide*], [$x^2 / a^2 + y^2 / b^2 + z^2 / c^2 = 1$], [Centro $O$ e semiassi $a, b, c > 0$ lungo $x, y, z$.],
  [*Cilindro circolare*], [$x^2 + y^2 = R^2$], [Asse $z$, raggio $R$; $z$ è libera ($z in RR$).],
  [*Cono circolare*], [$x^2 + y^2 - z^2 / c^2 = 0 quad (c > 0)$], [Falda sup. $z = c sqrt(x^2 + y^2)$, inf. $z = -c sqrt(x^2 + y^2)$; semiapertura $arctan c$.],
  [*Paraboloide circolare*], [$z = a(x^2 + y^2) quad (a > 0)$], [Asse $z$, vertice in $O$; sezioni orizzontali sono cerchi di raggio $sqrt(z / a)$.],
)

#tag-esame("Esami Cap. 1, 4, 7")
