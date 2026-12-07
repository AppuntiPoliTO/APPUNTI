#import "../../template.typ": *
#import "../../figs/_helpers.typ": fig-safe

= Ruote dentate e trasmissioni ad ingranaggi

== Trasmissione di potenza e coppia tramite ruote dentate

Gli ingranaggi trasmettono moto rotatorio, coppia e potenza tra alberi attraverso il contatto diretto di superfici sagomate (*denti a profilo coniugato*). La ruota che impone il moto è detta *conduttrice*, *motrice* o *pignone* (in genere la più piccola); quella trascinata è la ruota *condotta*.

Rispetto alle trasmissioni flessibili (cinghie e pulegge), l'accoppiamento tramite ruote dentate garantisce:
- *Interasse fisso e preciso.* La distanza tra gli assi rimane costante, senza slittamenti né allungamenti elastici.
- *Elevate coppie e potenze.* La rigidezza strutturale dei denti consente carichi gravosi e regimi di rotazione elevati.
- *Precisione cinematica.* Il rapporto tra le velocità angolari è rigorosamente definito e costante nel tempo.
- *Versatilità geometrica.* Permette di collegare alberi paralleli, incidenti (concorrenti) o sghembi.

In base alla disposizione relativa degli assi e alla forma della dentatura si distinguono quattro architetture principali:
- *Ruote cilindriche a denti diritti (spur gears).* Collegano alberi paralleli con denti paralleli all'asse di rotazione; costituiscono il paradigma analitico per tutte le altre geometrie.
- *Ruote cilindriche a denti elicoidali.* Collegano alberi paralleli tramite denti inclinati lungo un'elica; offrono un ingranamento graduale e silenzioso, a fronte della presenza di una componente di carico assiale (§3.5.2 e §3.6.2).
- *Ruote coniche.* Collegano alberi incidenti (tipicamente a $90°$) con corpo troncoconico e denti diritti o elicoidali.
- *Vite senza fine e ruota elicoidale.* Collegano alberi sghembi (in genere ortogonali); consentono altissimi rapporti di riduzione in ingombri contenuti.

Altre configurazioni industriali comprendono l'accoppiamento *rocchetto-dentiera* (trasformazione moto rotatorio-lineare, analogo al taglio dei denti con utensile *creatore*) e le *ruote ipoidi* (compatte e silenziose, ma con geometria avanzata fuori dagli scopi del corso).

#figure(
  grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.6em,
    [#fig-safe(include "../../figs/ecm-c3-p1-01.typ", max-h: 3.6cm, caption: [Ruote cilindriche a denti diritti (assi paralleli).])],
    [#fig-safe(include "../../figs/ecm-c3-p1-02.typ", max-h: 3.6cm, caption: [Ruote cilindriche a denti elicoidali (assi paralleli).])],
    [#fig-safe(include "../../figs/ecm-c3-p1-03.typ", max-h: 3.6cm, caption: [Ruote coniche (assi incidenti).])],
    [#fig-safe(include "../../figs/ecm-c3-p1-04.typ", max-h: 3.6cm, caption: [Vite senza fine e ruota elicoidale (assi sghembi).])],
  ))


=== Azione coniugata e profilo ad evolvente di cerchio

=== Azione coniugata tra profili generici

Un ingranamento regolare richiede continuità di contatto senza saltellamenti né interruzioni della trasmissione. Ciò si ottiene quando i fianchi dei denti realizzano un'*azione coniugata*, ossia mantengono *costante il rapporto delle velocità angolari* in ogni istante della rotazione.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Nel punto istantaneo di contatto $C$, i due profili condividono lo stesso piano tangente. La forza di contatto si trasmette lungo la normale comune $a b$, detta *retta d'azione* (o *retta di pressione*).

    Affinché il rapporto di trasmissione resti costante, la retta d'azione deve intersecare la congiungente i centri $O O'$ sempre nello stesso punto fisso $P$ (*punto primitivo*). Le circonferenze ideali centrate in $O$ e $O'$ e tangenti in $P$ sono le *circonferenze primitive* di raggi $r_A$ e $r_B$: esse modellano la trasmissione come il rotolamento puro di due cilindri senza strisciamento.
  ],
  [#fig-safe(include "../../figs/ecm-c3-p1-05.typ", max-h: 5.5cm)],
)

=== Generazione e proprietà del profilo ad evolvente

Con profili coniugati generici, la retta d'azione passa sempre per $P$ ma può oscillare attorno a esso, variando nel tempo la direzione della forza scambiata. Il *profilo ad evolvente di cerchio* elimina questo problema: tutti i punti di contatto giacciono su un'*unica retta d'azione fissa*.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Geometricamente, l'evolvente di cerchio è la traiettoria descritta da un punto solidale a una retta generatrice (o a un filo teso) che rotola senza strisciare su una circonferenza fissa di raggio $r_b$, detta *circonferenza di base*.

    Ogni normale all'evolvente coincide con la retta generatrice nella corrispondente posizione di svolgimento ed è quindi sempre tangente al cerchio di base.
  ],
  [#fig-safe(include "../../figs/ecm-c3-p1-06.typ", max-h: 4.8cm)],
)

#v(0.6em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Nell'accoppiamento tra due ruote, i due *cerchi di base* agiscono come due pulegge collegate da una cinghia incrociata tesa lungo la tangente comune $a P b$. Il punto generatore $g$ traccia contemporaneamente le due evolventi coniugate.

    Supponendo denti rigidi e geometricamente ideali, il profilo ad evolvente assicura:
    - *Contatto continuo e regolare*, con direzione costante della forza lungo $a P b$.
    - *Insensibilità a piccole variazioni d'interasse*: il rapporto di trasmissione resta comunque costante.
  ],
  [#fig-safe(include "../../figs/ecm-c3-p1-07.typ", max-h: 5.2cm)],
)

#block(breakable: false)[=== Relazioni cinematiche e angolo di pressione

Nel punto primitivo $P$, l'assenza di strisciamento impone l'uguaglianza delle velocità tangenziali delle due circonferenze primitive:

$ V = r_1 omega_1 = r_2 omega_2 arrow.double frac(omega_1, omega_2) = frac(r_2, r_1) = frac(D_2, D_1) $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    L'inclinazione della retta d'azione rispetto alla tangente comune alle primitive in $P$ definisce l'*angolo di pressione* $alpha$ (indicato nella letteratura anglosassone anche con $phi$). Nelle applicazioni industriali $alpha$ vale tipicamente $20°$ (fino a $25°$): valori maggiori aumenterebbero eccessivamente la componente radiale di spinta sugli alberi a scapito della componente tangenziale utile per la coppia.

    Dal triangolo rettangolo formato dal raggio primitivo $r$ (ipotenusa) e dal raggio di base $r_b$ (cateto ortogonale alla linea di pressione) seguono le relazioni dirette e inverse:

    $ r_b = r cos alpha arrow.l.r.double r = frac(r_b, cos alpha), quad D_b = D cos alpha arrow.l.r.double D = frac(D_b, cos alpha) $
  ],
  [#fig-safe(include "../../figs/ecm-c3-p1-08.typ", max-h: 4.5cm)],
)
]
=== Geometria e proporzionamento modulare

=== Circonferenze caratteristiche, passo e modulo

L'interasse $I$ tra due ruote esterne è la semisomma dei diametri primitivi ($I = (D_1 + D_2) / 2 = r_1 + r_2$). Poiché i denti devono essere troncati in sommità per evitare interferenze, il segmento teorico di contatto tra i cerchi di base si riduce al *segmento di ingranamento* effettivo $overline(a b)$, delimitato dalle intersezioni delle circonferenze di testa con la linea di pressione.

#figrid(
  [
    Ogni ruota è caratterizzata da quattro circonferenze principali, dall'esterno verso l'interno: *di testa* ($D_a$), *primitiva* ($D$), *di base* ($D_b$, origine dell'evolvente) e *di piede* ($D_f$, raccordo con la corona).

    La distanza misurata sulla circonferenza primitiva tra due punti omologhi di denti adiacenti è il *passo circolare* $p = (pi D) / z$, con $z$ numero di denti. Definendo il *modulo* $m = p / pi$ (in $"mm"$) si legano diametro primitivo, passo e numero di denti (relazioni dirette e inverse):

    $ D = m z = frac(p z, pi) arrow.l.r.double m = frac(D, z) = frac(p, pi), quad z = frac(D, m), quad p = pi m $

    Sulla circonferenza di base si definisce inoltre il *passo di base* $p_b = p cos alpha = pi m cos alpha$.
  ],
  [#include "../../figs/ecm-c3-p1-09.typ"],
)

#nota[
  *Grado di ricoprimento (rapporto di condotta).* Affinché il moto sia trasmesso con continuità senza vuoti di presa, quando una coppia di denti si stacca nel punto $b$ la coppia successiva deve essere già in contatto. Il rapporto tra la lunghezza del segmento di ingranamento e il passo di base definisce il *grado di ricoprimento* $epsilon_alpha = overline(a b) / p_b$, che deve soddisfare $epsilon_alpha > 1$ (valori tipici $1.2$–$1.6$). Quando $1 < epsilon_alpha < 2$, durante parte del ciclo risultano in presa due coppie di denti contemporaneamente.
]

=== Proporzionamento modulare del dente

Definire il modulo $m$ fissa simultaneamente la scala della ruota ($D = m z$) e l'altezza radiale del dente secondo il *proporzionamento modulare* unificato. Nella zona di piede l'evolvente termina sul cerchio di base (o sopra di esso) e si innesta un *raccordo al piede* con la corona, critico per la concentrazione delle tensioni.

#table(
        columns: (auto, 1fr),
        stroke: 0.5pt + luma(180),
        inset: 4.5pt,
        [*Grandezza*], [*Relazione e significato*],
        [$D = m z$], [*Diametro primitivo*: riferimento cinematico dell'ingranamento],
        [$D_a = D + 2 h_a = m (z + 2)$], [*Diametro di testa*: circonferenza esterna di troncatura],
        [$D_f = D - 2 h_f = m (z - 2.5)$], [*Diametro di piede*: circonferenza di fondo del vano],
        [$D_b = D cos alpha = m z cos alpha$], [*Diametro di base*: origine geometrica dell'evolvente],
        [$h_a = m$], [*Addendum*: altezza radiale tra primitiva e testa],
        [$h_f = 1.25 m$], [*Dedendum*: profondità tra primitiva e piede],
        [$h = h_a + h_f = 2.25 m$], [Altezza totale radiale del dente],
        [$c = h_f - h_a = 0.25 m$], [Gioco radiale di fondo (e zona di raccordo al piede)],
        [$s = e = p / 2 = (pi m) / 2$], [Spessore teorico del dente $s$ e vano $e$ ($p = s + e$)],
        [$b$], [Larghezza di fascia (o di dentatura)],
      )


#v(0.4em)

#figure(include "../../figs/ecm-c3-p1-12.typ")

=== Requisiti cinematici, interasse e numero minimo di denti

=== Rapporto di trasmissione, interasse e gioco

Nel progetto di una coppia di ruote si fissano l'interasse $I$ e il *rapporto di trasmissione* $tau$ (rapporto tra velocità angolare in uscita e in ingresso):

$ tau = frac(omega_"out", omega_"in") = plus.minus frac(z_"in", z_"out") $

Per convenzione $tau < 0$ nelle *ruote esterne* (versi di rotazione discordi) e $tau > 0$ nelle *ruote interne* (versi concordi). Si utilizza spesso anche il *rapporto di ingranamento* $i$, sempre positivo e maggiore o uguale all'unità (con il pignone come ruota più piccola):

$ i = frac(omega_"pignone", omega_"ruota") = frac(z_"ruota", z_"pignone") = frac(1, abs(tau)) >= 1 $

Legando i diametri primitivi tramite $I$ e $i$ si ottengono le relazioni dirette e inverse di dimensionamento geometrico:

$ I_"est" = frac(D_1 + D_2, 2) = frac(m (z_1 + z_2), 2) arrow.l.r.double z_1 + z_2 = frac(2 I_"est", m), quad I_"int" = frac(D_2 - D_1, 2) = frac(m (z_2 - z_1), 2) $

$ ("per ruote esterne, noti " I " e " i): quad D_1 = frac(2 I, 1 + i), quad D_2 = frac(2 I i, 1 + i) = i D_1, quad z_1 = frac(2 I, m (1 + i)), quad z_2 = i z_1 $

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Fissato il diametro primitivo del pignone (vincolato al diametro dell'albero), quello della ruota discende da $I$ e $tau$. Per garantire l'ingranamento senza interferenza di passo, le due ruote devono avere *stesso passo e stesso modulo* ($m_1 = m_2$).

    In pratica si prevede un piccolo gioco circonferenziale tra i fianchi non attivi (*backlash*): ciò evita l'incastro del dente nel vano per dilatazioni termiche o errori di taglio e assicura il contatto su un solo fianco alla volta.
  ],
  [#fig-safe(include "../../figs/ecm-c3-p1-15.typ", max-h: 4.0cm)],
)

=== Interferenza e numero minimo di denti del pignone

L'evolvente esiste solo all'esterno del cerchio di base. Se la testa del dente della ruota condotta entra in contatto con la parte non ad evolvente (sotto il cerchio di base) del pignone, si genera *interferenza* (incastro e sottotaglio al piede).

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Sulla retta d'azione, il segmento effettivo di contatto $a b$ deve rimanere interamente compreso tra i punti di tangenza $T_1$ e $T_2$ con i cerchi di base.

    Sul pignone, la condizione di non interferenza impone che l'intersezione $a$ (tra la circonferenza di testa della ruota 2 e la linea di pressione) non oltrepassi $T_1$:

    $ a P < T_1 P $
  ],
  [#fig-safe(include "../../figs/ecm-c3-p1-16.typ", max-h: 4.5cm)],
)

#v(0.5em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Il caso più gravoso (segmento $a P$ massimo) corrisponde al pignone che ingrana con una ruota di raggio infinito, ossia una *dentiera* (addendum rettilineo a distanza $m$ dalla primitiva). Dalla geometria in figura si ricava:

    $ a P = frac(m, sin alpha), quad T_1 P = frac(D_1, 2) sin alpha = frac(m z_1, 2) sin alpha $

    Sostituendo nella disuguaglianza $a P < T_1 P$, il modulo $m$ si semplifica e si ottiene la soglia minima:

    $ frac(m, sin alpha) < frac(m z_1, 2) sin alpha arrow.double z_1 > frac(2, sin^2 alpha) $
  ],
  [#fig-safe(include "../../figs/ecm-c3-p1-17.typ", max-h: 4.5cm)],
)

Per l'angolo di pressione standard $alpha = 20°$ si ottiene $z_1 > 2 / (sin^2(20°)) approx 17.1$, da cui il valore minimo di riferimento *$z_1 >= 17$* (o $18$ in senso stretto). Scelto $z_1$ intero, il numero di denti della ruota condotta $z_2$ va determinato tramite $i$ garantendo che entrambi i numeri siano interi.

#figrid(
  [
    Nel caso generale di due ruote finite con rapporto di ingranamento $k = z_"ruota" / z_"pignone" = i >= 1$ e angolo di pressione $alpha$, la letteratura (Giovannozzi) fornisce la formula esatta per ruote cilindriche a denti diritti:

    $ z_"pignone" = frac(2, (1 + 2 k) sin^2 alpha) (k + sqrt(k^2 + (1 + 2 k) sin^2 alpha)) $

    In alternativa è possibile leggere graficamente $z_"min"$ dal diagramma a lato in funzione di $alpha$ e del rapporto di trasmissione.
  ],
  [#include "../../figs/ecm-c3-p1-18.typ"],
)

#nota-attenzione[
  *Lettura del diagramma di Giovannozzi.* Nella formula analitica compare il rapporto di ingranamento $k = z_"ruota" / z_"pignone" = i >= 1$, mentre sull'asse verticale del grafico a lato si entra con il valore assoluto del rapporto di trasmissione $abs(tau) = z_"pignone" / z_"ruota" = 1 / i in [0, 1]$ (semipiano superiore per ruote esterne, inferiore per ruote interne; $|tau| = 0$ corrisponde al caso limite con dentiera).
]

=== Moduli unificati e larghezza di fascia

Per standardizzare utensili e produzioni, i moduli non si scelgono arbitrariamente ma secondo le serie unificate metriche (in $"mm"$):

#figure(
  table(
    columns: (auto, 1fr),
    stroke: 0.5pt + luma(180),
    inset: 5pt,
    [*Serie*], [*Valori unificati ($"mm"$)*],
    [*Moduli preferiti*], [1, 1.25, 1.5, 2, 2.5, 3, 4, 5, 6, 8, 10, 12, 16, 20, 25, 32, 40, 50],
    [*Moduli di uso comune*], [1.125, 1.375, 1.75, 2.25, 2.75, 3.5, 4.5, 5.5, 7, 9, 11, 14, 18, 22, 28, 36, 45],
  ),
  supplement: [Tabella],
  caption: [Serie unificate dei moduli normali secondo normativa metrica.],
)

#nota[
  *Sistema anglosassone (Diametral Pitch).* Nei cataloghi statunitensi si usa il *diametral pitch* $P_d = z / D_"pollici"$ (denti per pollice di diametro primitivo). La conversione diretta al modulo metrico in millimetri è $m = 25.4 / P_d$.
]

Anche la larghezza di fascia $b$ è proporzionata al modulo tramite il *rapporto di fascia* $psi_b = b / m$, collocato per prassi nell'intervallo *$psi_b in [9, 14]$* (valore tipico di primo tentativo $psi_b approx 10$). La scelta definitiva della terna $(m, z, b)$ viene validata dalle verifiche strutturali a flessione al piede e a fatica da contatto (§3.7–3.10).

=== Estensione ad altre geometrie di ruote dentate

La ruota cilindrica a denti diritti funge da paradigma progettuale anche per ruote coniche ed elicoidali: si individua una sezione equivalente in cui i denti appaiono come denti diritti, si esegue il dimensionamento in quel piano e si proiettano i parametri sulla geometria reale di costruzione.

#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    stroke: 0.5pt + luma(180),
    inset: 4.5pt,
    [*Simbolo*], [*Nome*], [*Piano di misura e significato fisico*], [*Valori tipici*],
    [$alpha$], [Angolo di pressione], [Piano frontale (diritti): inclinazione della retta d'azione; regola $r_b = r cos alpha$ e spinta radiale $F_r = F_t tan alpha$], [$20°$ (std), $25°$],
    [$alpha_n, alpha_t$], [Pressione normale / trasversale], [Piano normale $n$ (utensile) vs frontale $t$ nelle elicoidali: $tan alpha_t = frac(tan alpha_n, cos beta)$ ($alpha_t > alpha_n$)], [$alpha_n = 20°$],
    [$beta$], [Angolo d'elica], [Inclinazione del dente rispetto all'asse della ruota; rende graduale il contatto ma genera spinta assiale $F_a = F_t tan beta$], [$0°$ (diritti), $15°$–$30°$],
    [$lambda, psi_w$], [Angolo di passo / elica vite], [Inclinazione dell'elica della vite sul piano normale ($lambda$) e rispetto all'asse ($psi_w = 90° - lambda$); $lambda = beta_G$ della ruota], [$lambda approx 5°$–$30°$],
    [$gamma, Gamma$], [Semiangoli coni primitivi], [Tra asse di rotazione e generatrice del cono primitivo di pignone ($gamma$) e ruota ($Gamma$)], [$gamma + Gamma = 90°$],
  ),
  supplement: [Tabella],
  caption: [Riepilogo sinottico degli angoli caratteristici negli ingranaggi.],
)

=== Ruote coniche

#figrid(
  [
    Nelle ruote coniche ad assi concorrenti a $90°$ ($gamma + Gamma = 90°$, ovvero $Sigma = gamma + Gamma$ nel caso generale), i semiangoli dei coni primitivi di pignone ($gamma$) e ruota ($Gamma$) soddisfano:

    $ tan gamma = frac(z_1, z_2) = frac(1, i) arrow.l.r.double gamma = arctan frac(z_1, z_2) $
    $ tan Gamma = frac(z_2, z_1) = i arrow.l.r.double Gamma = 90° - gamma $

    La lunghezza della generatrice esterna del cono primitivo $A_0$ e il *raggio primitivo medio* $r_"av"$ (a metà fascia, con $b <= A_0 / 3$) valgono:

    $ A_0 = frac(D_1, 2 sin gamma) = frac(D_2, 2 sin Gamma) = frac(1, 2) sqrt(D_1^2 + D_2^2) $
    $ r_"av" = frac(D_1, 2) - frac(b, 2) sin gamma $

  ],
  [#include "../../figs/ecm-c3-p1-19.typ"],
)
Secondo l'*approssimazione di Tredgold*, sul dorso del cono la forma del dente coincide con quella di una ruota cilindrica equivalente di raggio pari alla generatrice del *cono complementare* $r_v = D / (2 cos delta)$ ($delta = gamma, Gamma$), da cui il *numero di denti virtuale* (usato per interferenza e fattore di Lewis):

    $ z'_1 = frac(2 pi r_(v 1), p) = frac(z_1, cos gamma), quad z'_2 = frac(2 pi r_(v 2), p) = frac(z_2, cos Gamma) $
=== Ruote cilindriche a denti elicoidali

Nelle ruote elicoidali i denti sono inclinati dell'*angolo d'elica* $beta$ rispetto all'asse di rotazione (valori usuali $beta in [15°, 30°]$). Sezionando con il *piano normale* ($n$, ortogonale alla direzione del dente) si ritrova il profilo tagliato dall'utensile a denti diritti; il piano *trasversale* o frontale ($t$, ortogonale all'asse dell'albero) governa invece i diametri primitivi e l'interasse.

#figrid(
  [
    I parametri costruttivi normalizzati dell'utensile sono il *modulo normale* $m_n$ (scelto nelle serie unificate) e l'*angolo di pressione normale* $alpha_n$ ($= 20°$).

    Sul piano trasversale appaiono invece un passo circolare $p_t$, un modulo trasversale $m_t$ e un angolo di pressione frontale $alpha_t$ maggiorati per effetto dell'inclinazione $beta$. Lungo l'asse compare inoltre il *passo assiale* $p_x$.
  ],
  [#include "../../figs/ecm-c3-p1-20.typ"],
)

Dalla geometria sul cilindro primitivo seguono tutte le relazioni dirette e inverse tra piano normale ($n$), piano trasversale ($t$) e direzione assiale ($x$):

$ p_n = p_t cos beta arrow.l.r.double p_t = frac(p_n, cos beta), quad m_n = m_t cos beta arrow.l.r.double m_t = frac(m_n, cos beta), quad p_x = frac(p_t, tan beta) = frac(p_n, sin beta) $

$ tan alpha_n = tan alpha_t cos beta arrow.l.r.double alpha_t = arctan(frac(tan alpha_n, cos beta)) $

I diametri primitivi e l'interasse dipendono quindi da $m_t$ (e consentono di regolare l'interasse tramite $beta$ a parità di $m_n, z_1, z_2$):

$ D = m_t z = frac(m_n z, cos beta), quad I = frac(m_n (z_1 + z_2), 2 cos beta) arrow.l.r.double cos beta = frac(m_n (z_1 + z_2), 2 I) $

Il numero di denti virtuale $z'$ della ruota a denti diritti equivalente (usato nella tabella di Lewis) e il numero minimo reale di denti senza interferenza valgono:

$ z' = frac(z, cos^3 beta) > z, quad z_"min" = z'_"min" cos^3 beta = frac(2 cos^3 beta, sin^2 alpha_n) $

#nota-attenzione[
  *Altezza del dente nelle ruote elicoidali.* Addendum e dedendum restano proporzionati al *modulo normale unificato* $m_n$ ($h_a = m_n$, $h_f = 1.25 m_n$), mai al modulo trasversale $m_t$. Il diametro di testa vale quindi $D_a = D + 2 m_n = m_t z + 2 m_n$.
]

#figrid(
  [
    Per l'ingranamento tra assi paralleli, pignone e ruota devono avere lo stesso modulo normale $m_n$, lo stesso angolo $beta$ e *eliche discordi* (una destrorsa e l'altra sinistrorsa).

    A differenza dei denti diritti (contatto simultaneo lungo l'intera fascia), il contatto inizia in un punto e si estende gradualmente lungo una linea inclinata sul fianco: ciò riduce rumorosità e carichi dinamici, generando però due spinte assiali opposte $F_(a 1)$ e $F_(a 2)$ sugli alberi.
  ],
  [#include "../../figs/ecm-c3-p1-21.typ"],
)

=== Vite senza fine e ruota elicoidale

#figrid(
  [
    Nell'accoppiamento ad assi sghembi (tipicamente a $90°$) tra vite senza fine a $f$ filetti (principi) e ruota elicoidale a $N$ denti, l'ingranamento richiede che l'angolo di passo della vite $lambda$ soddisfi:

    $ lambda + psi_w = 90°, quad lambda = beta_G $

    dove $psi_w$ è l'angolo d'elica della vite e $beta_G$ quello della ruota. Questa architettura consente rapporti di riduzione elevatissimi (da $1/10$ a $1/500$):

    $ tau = frac(f, N) $

    Detti $p_x$ il passo assiale della vite ($= p_(t, G)$ della ruota) e $L = f p_x$ l'avanzamento (*lead*), valgono le relazioni geometriche dirette e inverse:

    $ tan lambda = frac(L, pi d_w) = frac(f p_x, pi d_w) arrow.l.r.double d_w = frac(f p_x, pi tan lambda) $

    $ d_G = frac(p_x N, pi) = m_x N, quad I = frac(d_w + d_G, 2) $
  ],
  [#include "../../figs/ecm-c3-p1-22.typ"],
)

#nota[
  *Strisciamento e irreversibilità.* Poiché i denti scivolano l'uno sull'altro lungo l'elica, il rendimento è inferiore rispetto alle ruote cilindriche o coniche. Quando l'angolo di passo è piccolo rispetto all'angolo d'attrito ($lambda < arctan f$), la trasmissione diventa *irreversibile* (*autobloccante*): la vite può trascinare la ruota, ma la ruota non riesce a mettere in rotazione la vite.
]
