#import "@preview/cetz:0.3.4": canvas, draw
#set page(margin: 1.5cm)
#set text(lang: "it", size: 11pt)
#set par(justify: true)
#let nota(body) = block(
  width: 100%, fill: luma(240), inset: 8pt, radius: 3pt, breakable: false, body,)
#let circ = sym.degree
#let varphi = $phi$

#set heading(numbering: "1.")
= *Meccanica del Contatto (Teoria di Hertz)*

== Ipotesi del contatto hertziano
Si esamina il contatto tra due corpi premuti l'uno contro l'altro attraverso *superfici curve*. In linea puramente teorica (corpi rigidi) il contatto avverrebbe in un singolo punto o lungo una linea; nella realtà, a causa della *deformabilità elastica* dei materiali, esso si sviluppa su *aree finite*, benché di dimensioni molto piccole. Questo fenomeno, formulato per la prima volta da *Hertz (1881)*, è fondamentale nella progettazione di *cuscinetti volventi*, *ruote dentate*, sistemi *camma–punteria* e nel contatto *ruota–rotaia*.

Nel presente studio si considerano i risultati principali della teoria nei due casi notevoli di contatto *sfera–sfera* e *cilindro–cilindro* (lungo una generatrice). L'obiettivo è determinare l'estensione dell'*area di impronta* e l'andamento della *pressione di contatto* sotto carico, così da valutare lo stato tensionale interno nei punti critici e verificare la resistenza strutturale rispetto a snervamento, rottura o innesco di fatica superficiale e usura (come il fenomeno del _pitting_ sui fianchi dei denti degli ingranaggi).

=== Ipotesi della Teoria di Hertz
<ipotesi-della-teoria-di-hertz>
La formulazione del contatto hertziano si fonda su tre gruppi di assunzioni riguardanti geometria, materiale ed estensione dell'impronta:

- *Geometria:* i due corpi (modellati come superfici tridimensionali $Z_1$ e $Z_2$) vengono a contatto inizialmente in un *punto $O$ non singolare* delle rispettive superfici ed esiste un *piano tangente comune* ad entrambe, sul quale si sviluppa e si dilata l'area di impronta al crescere del carico.
- *Materiale:* i due corpi sono assunti *elastici* (si escludono deformazioni plastiche nella determinazione dell'impronta), *omogenei* (proprietà chimico-fisiche uniformi in tutto il volume, privi di porosità macroscopiche) e *isotropi* (modulo di Young $E$ e coefficiente di Poisson $nu$ indipendenti dalla direzione). Si assume inoltre la *totale assenza di attrito*: le superfici scambiano esclusivamente pressioni normali al piano tangente comune, senza azioni tangenziali né strisciamenti.
- *Dimensionalità dell'area (assunzione verificata a posteriori):* la superficie di contatto formatasi sotto carico deve risultare *sufficientemente piccola rispetto ai raggi di curvatura* dei corpi affinché lo stato tensionale locale non interferisca con lo stato di tensione globale della struttura, ma non infinitesima al punto da generare una singolarità tensionale priva di significato fisico.

#grid(
  columns: (0.7fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [*Superfici $Z_1$ e $Z_2$ a contatto* \
   Nell'intorno del punto iniziale di contatto $O$, la geometria locale delle due superfici $Z_1$ e $Z_2$ può essere approssimata tramite due *paraboloidi/ellissoidi osculatori*, ciascuno caratterizzato da due curvature principali giacenti su piani ortogonali.

   Si adotta un *sistema di riferimento locale* $(O, x, y, z)$ con origine nel punto di primo contatto $O$: l'*asse $z$* coincide con la direzione *normale* alle superfici (lungo cui agisce la forza di compressione $F$), mentre il *piano $x y$* rappresenta il *piano tangente comune* sul quale si genera l'impronta di contatto.
  ],
  [
    #include "figs/hertz/hertz-fig01.typ"
  ]
)

#pagebreak()
=== Geometria del Contatto e Curvature
<geometria-del-contatto-e-curvature>
Per descrivere la forma dell'area di contatto e l'intensità della pressione è necessario caratterizzare la *curvatura locale* delle due superfici nell'intorno infinitesimo del punto $O$. Al variare del piano di sezione passante per l'asse $z$, ciascuna superficie presenta due direzioni ortogonali di curvatura estrema (*curvatura massima* e *curvatura minima*), dette *curvature principali*.

Nella formulazione hertziana adottata nel corso, la curvatura principale è definita come la *metà del reciproco del raggio di curvatura* (ossia il reciproco del diametro locale, $1 \/ (2 R) = 1 \/ D$), da cui deriva il fattore *$1/2$* nelle relazioni seguenti; nei pedici la coordinata $z$ è omessa poiché rappresenta la normale comune a tutti i piani di sezione.

*Superficie $Z_1$* \
#grid(
  columns: (0.7fr, 1fr,),
  column-gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #box((include "figs/hertz/hertz-fig02.typ"))
  ],
  move(dy: -8pt)[
  #include "figs/hertz/hertz-fig03.typ"
  ]
)
Per la *superficie 1*, sezionando con i due piani principali $x z$ e $y z$ si ottengono i raggi di curvatura principali $R_(1 x)$ e $R_(1 y)$, dai quali si definiscono le curvature principali *$alpha_x$* e *$alpha_y$* in un intorno infinitesimo del punto $O$:
$ alpha_x = frac(1, 2) frac(1, R_(1 x)) quad arrow.r.double.long quad "curvatura massima" $
$ alpha_y = frac(1, 2) frac(1, R_(1 y)) quad arrow.r.double.long quad "curvatura minima" $

#v(0.8em)

*Superficie $Z_2$* \
#v(0.6em)

#grid(
  columns: (0.7fr, 1fr),
  column-gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #box((include "figs/hertz/hertz-fig04.typ"))
  ],
  move(dy: -13pt)[
    #include "figs/hertz/hertz-fig05.typ"
  ]
)
Analogamente, per la *superficie 2* i raggi di curvatura nei piani principali $x z$ e $y z$ sono $R_(2 x)$ e $R_(2 y)$, che definiscono le curvature principali *$beta_x$* e *$beta_y$*:
$ beta_x = frac(1, 2) frac(1, R_(2 x)) quad arrow.r.double.long quad "curvatura massima" $
$ beta_y = frac(1, 2) frac(1, R_(2 y)) quad arrow.r.double.long quad "curvatura minima" $

#pagebreak()
=== Convenzione di segno
Nel valutare la geometria relativa dei due corpi a contatto (ad esempio nel piano $x z$), la teoria di Hertz adotta una precisa *convenzione di segno* sulle curvature per tenere conto dell'accostamento tra superfici convesse o concave:

#grid(
  columns: (1.6fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + top),
  [- *Corpo 1 convesso, corpo 2 convesso:* entrambi i raggi di curvatura sono considerati *positivi*, poiché i rispettivi centri di curvatura giacciono all'interno dei corpi stessi e le due superfici si trovano da lati opposti rispetto al piano tangente comune in $O$. Le curvature si sommano aumentando la concentrazione locale del contatto:
    $ alpha_x &= + frac(1, 2) frac(1, R_(1 x)) \
      beta_x &= + frac(1, 2) frac(1, R_(2 x)) $
  ],
  [
    #include "figs/hertz/hertz-fig06.typ"
  ]
)

#v(0.8em)

#grid(
  columns: (1.6fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + top),
  [
   - *Corpo 1 convesso, corpo 2 concavo:* il raggio di curvatura del corpo concavo viene assunto con *segno negativo*. In questa configurazione la superficie concava "avvolge" la superficie convessa del primo corpo (come una sfera o un rullo all'interno di una pista di cuscinetto), trovandosi dallo stesso lato del piano tangente. Il segno negativo riduce la curvatura relativa complessiva e riflette il fatto che le superfici sono già parzialmente conformi: a parità di carico l'impronta risulta più ampia e la pressione massima diminuisce sensibilmente.
    $ alpha_x &= + frac(1, 2) frac(1, R_(1 x)) \
      beta_x &= - frac(1, 2) frac(1, R_(2 x)) $
  ],
  [ #include "figs/hertz/hertz-fig07.typ"
  ]
)

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Ellisse di contatto*\
    Se i due corpi rigidi si avvicinassero di una quantità $h$ senza deformarsi, l'intersezione geometrica tra la superficie $Z_1$ e la superficie traslata $Z_2 + h$ individuerebbe un contorno ellittico nel piano tangente $x y$.

    Nella realtà elastica, quando i corpi vengono premuti uno contro l'altro *non vi è compenetrazione*: le superfici si appiattiscono elasticamente attorno al punto $O$ generando una superficie di contatto finita che la teoria di Hertz dimostra essere ancora esattamente un'ellisse, denominata *ellisse di contatto* (di semiassi $a$ e $b$).
  ],
   move(dx: 13pt)[
    #include "figs/hertz/hertz-fig08.typ"
  ]
)

#v(0.6em)

#nota[
  *Importante per l'esame (segno delle curvature):* un corpo *convesso* entra sempre con segno *$+$*, mentre un corpo *concavo* (superficie avvolgente) entra sempre con segno *$-$*. In un accoppiamento conforme (es. sfera in sede concava con $D/d$ vicino a $1$), il termine $alpha + beta$ diventa piccolo e la pressione massima si abbatte drasticamente rispetto al contatto tra due corpi convessi.
]

#pagebreak()
=== Parametri dell'ellisse di contatto
Uno degli obiettivi principali della teoria di Hertz è determinare le dimensioni effettive dell'*ellisse di contatto*. A tal fine si definiscono le curvature sommate nei due piani principali, *$gamma_x = alpha_x + beta_x$* e *$gamma_y = alpha_y + beta_y$*, e si introduce il *parametro geometrico ausiliario* *$cos(tau)$*:
$ cos(tau) = frac(abs(gamma_x - gamma_y), gamma_x + gamma_y) = frac(abs((alpha_x - alpha_y) + (beta_x - beta_y)), alpha_x + alpha_y + beta_x + beta_y) $

Tale parametro viene indicato formalmente come un coseno poiché, per qualunque coppia di superfici, soddisfa sempre la limitazione:
$ 0 lt.eq frac(abs(gamma_x - gamma_y), gamma_x + gamma_y) lt.eq 1 $
Va prestata attenzione al fatto che *$tau$ è un parametro puramente geometrico* e *non ha alcun legame con le tensioni tangenziali*.

Applicando un carico normale $F$, l'impronta parte da un singolo punto (a carico nullo) e si estende elasticamente assumendo in generale forma ellittica (che degenera in un cerchio per $cos(tau) = 0$ o in un rettangolo per $cos(tau) = 1$).

#block(breakable: false)[
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    I *semiassi $a$ e $b$* dell'ellisse di contatto (orientati lungo gli assi principali del piano $x y$, con profilo semi-ellissoidale di pressione di picco $p_"max"$ al centro, mostrato in figura) dipendono da $cos(tau)$ tramite due *coefficienti adimensionali* *$a^*$* e *$b^*$* moltiplicati per un fattore di scala dimensionale *$f$*:
    $ cases(
      a = a^* dot f,
      b = b^* dot f
    ) $
    I valori di $a^*$ e $b^*$ si leggono direttamente dai diagrammi normalizzati in funzione di $cos(tau)$ riportati subito di seguito (per $0.9 lt.eq cos(tau) < 1$ i cataloghi forniscono un ingrandimento dedicato a causa della rapida variazione delle curve).
  ],
  [
    #include "figs/hertz/hertz-fig09.typ"
  ]
)
]
#v(0.6em)

Il *parametro dimensionale di scala $f$* condensa l'effetto del *carico normale* $F$, della *geometria complessiva* (somma delle curvature $alpha_x + alpha_y + beta_x + beta_y$) e della *cedevolezza elastica* dei due materiali (moduli di Young $E_alpha, E_beta$ e coefficienti di Poisson $nu_alpha, nu_beta$):
$ f = root(3, frac(3 F, 4 (alpha_x + alpha_y + beta_x + beta_y)) ( frac(1 - nu_alpha^2, E_alpha) + frac(1 - nu_beta^2, E_beta) )) $

#v(0.6em)
#align(center)[
#include "figs/hertz/hertz-fig10.typ"]

Nel diagramma precedente le linee rosse illustrano un esempio di lettura: entrando in ascissa con $cos(tau) approx 0.45$, si intercetta la curva inferiore leggendo sull'asse destro *$a^* approx 1.4$* e la curva superiore leggendo sull'asse sinistro *$b^* approx 0.75$*. Per $cos(tau) = 0$ le due curve convergono in $a^* = b^* = 1$; al tendere di $cos(tau) arrow.r 1$, invece, $a^* arrow.r infinity$ e $b^* arrow.r 0$.

=== Distribuzione delle pressioni
La distribuzione della pressione all'interno dell'area ellittica non è uniforme, ma segue un *profilo semi-ellissoidale*: la pressione raggiunge il proprio massimo *$p_"max"$* al centro dell'impronta (punto di primo contatto $O$) e si annulla lungo tutto il contorno ellittico. In un generico punto $(x, y)$ interno all'ellisse la pressione vale:
$ p(x, y) = p_"max" sqrt(1 - frac(x^2, a^2) - frac(y^2, b^2)) = frac(3, 2) frac(F, pi a b) sqrt(1 - frac(x^2, a^2) - frac(y^2, b^2)) $

La *pressione media* si ricava dividendo la forza applicata per l'area dell'ellisse ($A = pi a b$), ossia $p_"media" = frac(F, pi a b)$. Poiché il volume del semi-ellissoide è pari ai $2/3$ del cilindro ellittico circoscritto di altezza $p_"max"$, il picco di pressione al centro risulta esattamente pari a *$1.5$ volte la pressione media*:
$ p_"max" = frac(3, 2) frac(F, pi a b) = 1.5 dot p_"media" , quad quad p_"media" = frac(F, pi a b) $

Gran parte delle applicazioni meccaniche reali ricade in due casi particolari notevoli: il contatto *sfera–sfera* e il contatto *cilindro–cilindro*.

=== Contatto sfera–sfera
#block(breakable: false)[
#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1em,
  align: (left + top, center + horizon),
  [
    Nel contatto tra due sfere di diametri *$d$* e *$D$*, per perfetta simmetria sferica le curvature principali nei due piani ortogonali coincidono per ciascun corpo:
    $ alpha_x = alpha_y = frac(1, d) , quad quad beta_x = beta_y = frac(1, D) $
    Sostituendo nella definizione del parametro di Hertz, il numeratore si annulla identicamente e si ottiene *$cos(tau) = 0$*. Dal diagramma dei coefficienti segue che *$a^* = b^* = 1$*, quindi l'ellisse degenera in un *cerchio perfetto* di raggio $a$:
    $ cos(tau) = 0 quad arrow.r.long quad a^* = b^* = 1 quad arrow.r.long quad a = b = f $
  ],
  [#include "figs/hertz/hertz-fig11.typ"
  ]
)
]

    Il parametro di scala $f$ si semplifica quindi in:
    $ a = f = root(3, frac(3, 2) frac(F, 4 (alpha_x + beta_x)) ( frac(1 - nu_alpha^2, E_alpha) + frac(1 - nu_beta^2, E_beta) )) $
#v(0.4em)

Poiché l'area dell'impronta circolare è $A = pi a^2$, la distribuzione di pressione e i valori massimo e medio diventano:
$ p(x, y) = frac(3, 2) frac(F, pi a^2) sqrt(1 - frac(x^2, a^2) - frac(y^2, a^2)) , quad quad p_"max" = frac(3 F, 2 pi a^2) , quad quad p_"media" = frac(F, pi a^2) $

#nota[
  *Indicazione d'esame (casi limite di $cos(tau)$):* ricordare che *$cos(tau) = 0$* identifica il contatto *sfera–sfera* (impronta circolare, $a^* = b^* = 1$, $a = f$ e $p_"max" = 1.5 dot p_"media"$), mentre *$cos(tau) = 1$* identifica il contatto *cilindro–cilindro* ad assi paralleli (impronta rettangolare di lunghezza $L$ e larghezza $2 b$, in cui non si usano i grafici di $a^*$ e $b^*$).
]


=== Contatto cilindro–cilindro
Nel contatto tra due cilindri premuti lungo una generatrice (assi paralleli) di lunghezza assiale *$L$*, la curvatura lungo la direzione assiale $x$ è nulla (raggio infinito):

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (center + horizon, center + horizon),
  [
     #include "figs/hertz/hertz-fig12.typ"
  ],
  [
   #include "figs/hertz/hertz-fig13.typ"
  ]
)
Imponendo *$alpha_x = beta_x = 0$* nella definizione del parametro ausiliario, si ottiene *$cos(tau) = 1$*: di conseguenza $a^* arrow.r infinity$ e $b^* arrow.r 0$, quindi non si impiegano i grafici di $a^*$ e $b^*$. Fisicamente l'ellisse degenera in una *striscia rettangolare* di lunghezza $L$ e larghezza totale *$2 b$*:
$ alpha_x = beta_x = 0 quad arrow.r.long quad cos(tau) = 1 quad arrow.r.long quad (a^* arrow.r infinity , quad b^* arrow.r 0) $

La *semi-larghezza $b$* della striscia di contatto è fornita dalla formulazione specifica per il contatto lineare (dove $alpha_y = 1/d$ e $beta_y = 1/D$, con segno negativo se uno dei due cilindri è concavo):
$ b = sqrt( frac(4 F, pi dot L dot 2(alpha_y + beta_y)) ( frac(1 - nu_1^2, E_1) + frac(1 - nu_2^2, E_2) ) ) $

In questa configurazione la pressione varia lungo la larghezza $y$ secondo un *profilo semi-ellittico* (costante lungo la generatrice $L$), con pressione media $p_"media" = frac(F, 2 L b)$ e picco massimo $p_"max" = frac(4, pi) p_"media" approx 1.27 dot p_"media"$:
$ p(y) = frac(2 F, pi L b) sqrt(1 - frac(y^2, b^2)) , quad quad p_"max" = frac(2 F, pi L b) , quad quad p_"media" = frac(F, 2 L b) $

=== Analogia con le ruote dentate
Le relazioni del contatto hertziano trovano un'applicazione progettuale diretta nella verifica a *resistenza superficiale (_pitting_)* dei denti degli ingranaggi. Nel punto di contatto istantaneo, i fianchi a evolvente di cerchio dei due denti in presa sono infatti assimilabili con ottima approssimazione al contatto *cilindro–cilindro* lungo una generatrice.

Sostituendo l'espressione della semi-larghezza $b$ dentro $p_"max" = frac(2 F, pi L b)$ e riconducendo le grandezze geometriche ed elastiche ai parametri normalizzati delle ruote dentate, si ottiene la *formula di verifica a usura (pitting)* (espressa nel Sistema Internazionale, con lunghezze in $"mm"$):
$ sigma_"max,USURA" = Z_E sqrt( F_t K_0 K_v K_s K_H Z_R dot frac(1, L dot d_1 dot Z_I) ) $

Dove:
- *$Z_E$* condensa l'*effetto elastico* dei materiali ($E_1, nu_1, E_2, nu_2$) e *$Z_R$* lo *stato superficiale* (rugosità);
- *$F_t$* è la *forza tangenziale* trasmessa e *$K_0, K_v, K_s, K_H$* sono i *fattori correttivi* di carico;
- *$L$* è la *lunghezza assiale* del dente, *$d_1$* il *diametro primitivo del pignone* e *$Z_I$* il *coefficiente geometrico di resistenza al pitting* (raggi di curvatura dei profili a evolvente).

=== Tensioni sub-superficiali e cedimento
Nelle zone poste lungo e in prossimità della linea di carico, lo stato di tensione $sigma$ — sia in superficie sia all'interno del solido — è *biassiale o triassiale di compressione*. Il materiale fortemente compresso sotto l'impronta tenderebbe a dilatarsi trasversalmente per effetto Poisson, ma tale dilatazione è ostacolata dal materiale circostante non sollecitato, che esercita un forte *effetto di confinamento (vincolo tridimensionale)*.

Di conseguenza, il valore massimo della *tensione ideale di von Mises* ($sigma_"id"$, cui corrisponde la tensione tangenziale massima $tau_"max" = sigma_"id" / 2$) *non si verifica sulla superficie di contatto*, bensì *al di sotto della superficie*, a una profondità $z$ ben determinata lungo l'asse di carico (K.L. Johnson, _Contact Mechanics_, 1985):

#align(center)[
  #table(
    columns: 4,
    align: (left, center, center, center),
    stroke: 0.6pt,
    inset: 6pt,
    [*Area di contatto*], [*Profondità critica*], [*$sigma_"id,max" / p_"max"$*], [*$p_"max"$ a snervamento ($sigma_"id" = R_("eH")$)*],
    [*Circolare* (sfera–sfera)], [$z / a approx 0.48$], [$0.62$], [$p_"max" = R_("eH") / 0.62 approx 1.61 dot R_("eH")$],
    [*Rettangolare* (cilindro–cilindro)], [$z / b approx 0.78$], [$0.60$], [$p_"max" = R_("eH") / 0.60 approx 1.67 dot R_("eH")$],
  )
]

Il *cedimento per snervamento* si innesca dunque *sotto la superficie* nel punto in cui $sigma_"id"$ raggiunge il limite di snervamento del materiale ($sigma_"id" = R_("eH")$):
- per contatto *sfera–sfera*: $0.62 dot p_"max" = R_("eH") quad arrow.r.double quad p_"max" approx 1.61 dot R_("eH")$;
- per contatto *cilindro–cilindro*: $0.60 dot p_"max" = R_("eH") quad arrow.r.double quad p_"max" approx 1.67 dot R_("eH")$.

#nota[
  *Importante per l'esame (perché $p_"max" > R_("eH")$):* grazie allo stato di compressione triassiale vincolata, un materiale riesce a sopportare pressioni massime di contatto hertziano *superiori al proprio limite di snervamento* (fino a circa *$1.61"–"1.67 dot R_("eH")$*), benché a prima vista ciò possa sembrare controintuitivo. Le prime cricche da fatica da contatto (*pitting* / *flaking*) nucleano proprio nella zona sub-superficiale critica ($z approx 0.48 a$ o $z approx 0.78 b$).
]

=== Pressione di riferimento e confronto applicativo
Per confrontare rapidamente l'intensità della concentrazione tensionale tra geometrie diverse, si definisce una *pressione nominale di riferimento* *$p_"rif"$*, ottenuta dividendo la forza $F$ per la macro-area proiettata del corpo di diametro $d$:
$ p_"rif" = frac(4 F, pi d^2) quad "(sfera–sfera)" , quad quad p_"rif" = frac(F, L dot d) quad "(cilindro–cilindro)" $

A parità di pressione di riferimento *$p_"rif" = 1 thin "MPa"$*, il confronto numerico tra contatto su piano (convesso–piano) e contatto in sede avvolgente concava con rapporto $D / d = 1.02$ mette in evidenza la drastica differenza tra sfere e cilindri:
#pagebreak()

#align(center)[
  #table(
    columns: 5,
    align: (left, center, center, center, center),
    stroke: 0.6pt,
    inset: 6pt,
    [*Grandezza ($p_"rif" = 1 thin "MPa"$)*], [*Sfera su piano*], [*Sfera in sede \ ($D \/ d = 1.02$)*], [*Cilindro su piano*], [*Cilindro in sede \ ($D \/ d = 1.02$)*],
    [*$p_"max"$*], [$2000 thin "MPa"$], [$150 thin "MPa"$], [$300 thin "MPa"$], [$40 thin "MPa"$],
    [*Rapporto $p_"max" \/ p_"rif"$*], [$2000$ volte], [$150$ volte], [$300$ volte], [$40$ volte],
  )
]

Da questo confronto emergono le implicazioni progettuali (ad esempio nella scelta dei cuscinetti):
- *Contatto cilindrico (cuscinetti a rulli):* distribuisce il carico lungo un'area rettangolare estesa, mantenendo il rapporto $p_"max" / p_"rif"$ molto più basso e consentendo di sostenere *carichi elevati* senza snervamento locale.
- *Contatto sferico (cuscinetti a sfere):* concentra la forza su una regione ristretta generando pressioni massime molto più elevate (non adatto a carichi estremi), ma la ridotta area di contatto minimizza l'attrito rendendolo preferibile per *alte velocità di rotazione*. In entrambi i casi, la *conformità della pista concava* ($D/d = 1.02$) abbatte drasticamente $p_"max"$.

=== Fatica da rotolamento (_Rolling Contact Fatigue_)
Nelle zone *non giacenti sull'asse di carico*, lo stato di tensione è ancora più complesso perché, oltre alle compressioni normali $sigma_y, sigma_z$, insorgono rilevanti *tensioni tangenziali* *$tau_(y z)$*. In particolare, nel contatto cilindrico alla profondità $z = -0.5 b$, la tensione tangenziale $tau_(y z)$ passa da un picco positivo di circa *$+0.3 dot p_"max"$* (nel punto $A$ prima del piano di carico, attorno a $y approx -b$) a un picco negativo di circa *$-0.3 dot p_"max"$* (nel punto $B$ oltre il piano di carico, attorno a $y approx +b$), annullandosi esattamente sull'asse di carico ($y = 0$).

Quando i due corpi sono in *moto relativo di rotolamento*, ogni volumetto di materiale sub-superficiale attraversa ciclicamente le zone $A$ e $B$: le tensioni tangenziali $tau_(y z)$ *invertono continuamente segno* (ciclo alterno simmetrico) innescando il fenomeno di *fatica da contatto da rotolamento* (_Rolling Contact Fatigue_), responsabile della nucleazione sub-superficiale delle cricche e del progressivo _pitting_ / _flaking_.

#nota[
  *Limiti del modello di Hertz:* la teoria classica di Hertz considera esclusivamente carichi *normali* e *trascura l'attrito* e ogni eventuale *strisciamento tangenziale* tra le superfici. Nei contatti reali (es. denti di ingranaggi al di fuori del punto primitivo o cuscinetti scarsamente lubrificati), le azioni tangenziali d'attrito alterano profondamente lo stato tensionale e spostano il punto di massima tensione ideale verso la superficie.
]

#pagebreak(weak: true)
