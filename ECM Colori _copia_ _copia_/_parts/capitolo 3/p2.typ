#import "../../template.typ": *
#import "../../figs/_helpers.typ": fig-safe

== Determinazione dei carichi agenti su ruote dentate e alberi

Definita la geometria dell'ingranamento, il primo passo del calcolo strutturale è la determinazione delle forze scambiate tra i denti e trasmesse agli alberi di supporto. Si adotta la convenzione $F_(i j)$ per indicare la forza che la ruota $i$ esercita sulla ruota $j$, e $F_(x j)$ per la reazione esercitata dall'albero $x$ sulla ruota $j$ (permutando i pedici si ottiene l'azione opposta).

=== Ruote cilindriche a denti diritti

Separando il pignone (ruota 2, albero $a$) dalla ruota condotta (ruota 3, albero $b$), ciascun corpo è in equilibrio statico sotto l'azione della forza di contatto, della reazione vincolare dei cuscinetti e della coppia torcente. Lungo la *retta di pressione* (inclinata dell'angolo $alpha$) agiscono le forze di azione e reazione $F_(3 2)$ e $F_(2 3)$, uguali in modulo e opposte in verso.

#figure(include "../../figs/ecm-c3-p2-01.typ") 

Poiché la forza di contatto sul fianco e la reazione sull'albero ($F_(a 2)$ o $F_(b 3)$) hanno rette d'azione distanti pari al raggio primitivo $r = D / 2$, l'equilibrio alla rotazione richiede una *coppia torcente* ($M_(a 2)$ motrice sul pignone, $M_(b 3)$ resistente sull'utenza).

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    La risultante $F$ lungo la retta di pressione si scompone in due componenti ortogonali:
    - *Forza tangenziale* $F_t$: genera la coppia trasmessa e induce flessione sull'albero nel piano tangenziale.
    - *Forza radiale* $F_r$: induce flessione nel piano radiale ortogonale. Non produce lavoro utile ma è inevitabile ($alpha > 0$), poiché azzerarla comporterebbe condizioni cinematiche e di usura estreme sul fianco.
  
  ],
  [#fig-safe(include "../../figs/ecm-c3-p2-02.typ", max-h: 5.0cm)],
)
$ F_t = frac(2 M, D) = frac(P, v), quad F_r = F_t tan alpha $
    $ F = frac(F_t, cos alpha) = sqrt(F_t^2 + F_r^2) arrow.l.r.double F_t = F cos alpha, quad F_r = F sin alpha $

    Tenendo conto del rendimento $eta$ dell'ingranamento, la coppia in uscita vale $M_2 = eta i M_1$. Per un albero a sezione circolare ($I_x = I_y$), la flessione composta nei due piani ortogonali equivale a *flessione retta* lungo il piano della risultante.
=== Ruote coniche, elicoidali e vite senza fine

Quando la superficie del fianco del dente o il cono primitivo è inclinato rispetto agli assi di rotazione, la risultante di contatto $F$ si scompone in *tre componenti spaziali*: oltre a quella tangenziale $F_t$ (utile per la coppia) e radiale $F_r$, nasce una *spinta assiale* $F_a$ che deve essere assorbita dai cuscinetti (reggispinta o obliqui).

- *Ruote coniche (forze valutate al raggio primitivo medio $r_"av"$).* L'inclinazione del cono primitivo (semiangolo $gamma$ sul pignone, $Gamma$ sulla ruota) ripartisce la spinta ortogonale a $F_t$ tra componente radiale e assiale:
  $ F_t = frac(M_1, r_"av"), quad F_r = F_t tan alpha cos gamma, quad F_a = F_t tan alpha sin gamma, quad F = frac(F_t, cos alpha) $
- *Ruote cilindriche a denti elicoidali.* L'angolo d'elica $beta$ orienta la normale al fianco fuori dal piano frontale, generando:
  $ F_t = frac(2 M, D), quad F_a = F_t tan beta, quad F_r = F_t frac(tan alpha_n, cos beta) = F_t tan alpha_t $
  $ F = frac(F_t, cos alpha_n cos beta) = sqrt(F_t^2 + F_r^2 + F_a^2) arrow.l.r.double F_t = F cos alpha_n cos beta, quad F_a = F cos alpha_n sin beta, quad F_r = F sin alpha_n $
- *Vite senza fine e ruota elicoidale.* Oltre alle tre componenti ortogonali di contatto legate agli angoli $alpha_n$ e $lambda$, lo strisciamento relativo genera una rilevante *forza d'attrito* $F_f = f F$ lungo l'elica, le cui proiezioni ($f F cos lambda$ e $f F sin lambda$) alterano sensibilmente la spinta assiale e il rendimento della coppia.

#nota[
  *Simmetria delle forze nelle ruote coniche a $90°$.* Poiché gli alberi sono ortogonali e $gamma + Gamma = 90°$ (quindi $cos Gamma = sin gamma$ e $sin Gamma = cos gamma$), la spinta assiale sul pignone coincide in modulo con la forza radiale sulla ruota e viceversa: $F_(a, "pignone") = F_(r, "ruota")$ e $F_(r, "pignone") = F_(a, "ruota")$.
]

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    stroke: 0.5pt + luma(180),
    inset: 4.5pt,
    [*Architettura*], [*Tangenziale $F_t$*], [*Radiale $F_r$*], [*Assiale $F_a$*],
    [Cilindriche diritti], [$2 M / D$], [$F_t tan alpha$], [$0$],
    [Cilindriche elicoidali], [$2 M / D$], [$F_t frac(tan alpha_n, cos beta) = F_t tan alpha_t$], [$F_t tan beta$],
    [Coniche ($90°$, a $r_"av"$)], [$M_1 / r_"av"$], [$F_t tan alpha cos gamma$], [$F_t tan alpha sin gamma$],
  ),
  supplement: [Tabella],
  caption: [Riepilogo delle componenti di forza scambiate per ciascuna architettura.],
)

#v(0.4em)

#figrid(
  [#include "../../figs/ecm-c3-p2-05.typ"],
  [
  
    #include "../../figs/ecm-c3-p2-04.typ"],
)

=== Relazioni fondamentali di trasmissione

In tutte le architetture, il passaggio tra potenza $P$, velocità angolare $omega$, coppia $M$ e forza tangenziale $F_t$ (con velocità periferica $v = omega D / 2$ sul diametro primitivo $D$) è governato dalle relazioni:

$ v = omega frac(D, 2), quad M = F_t frac(D, 2) = frac(P, omega), quad P = M omega = F_t v $

#nota[
  *Corrispondenza con la notazione anglosassone (AGMA / Shigley).* Nei testi e nelle norme statunitensi la forza risultante è spesso indicata con $W$ (*working action*), le componenti con $W_t, W_r, W_a$, gli angoli di pressione ed elica con $phi$ e $psi$, i diametri primitivi con $d$, la coppia (*torque*) con $T = W_t d / 2$ e la potenza con $H = T omega$.
]

#block(breakable:false)[=== Tipici danneggiamenti e rotture negli ingranaggi

L'analisi strutturale degli ingranaggi deve prevenire due meccanismi principali di cedimento, che colpiscono regioni distinte del dente e richiedono modelli di calcolo differenti:

- *Cedimento flessionale del dente (fatica e sovraccarico).* A fatica, la cricca si innesca al *piede del dente*, dove il raggio di raccordo ridotto crea un intaglio severo; la superficie di frattura mostra la tipica doppia faccia (zona di propagazione martellata e zona di rottura fragile finale). Per *sovraccarico statico*, invece, cedono spesso più denti contemporaneamente con superficie ruvida e omogenea, priva di segni di propagazione ciclica.
- *Usura e fatica da contatto (pitting).* La pressione hertziana fluttuante sul fianco durante l'ingranamento genera un picco di tensione tangenziale *sub-superficiale* ($z_0 approx 0.78 a$); le microcricche nucleano sotto la pelle e propagano fino alla superficie provocando il distacco di scaglie di materiale (*butteratura* o *pitting*). L'analisi di questo fenomeno richiede la *teoria del contatto di Hertz*.

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    align: (center + horizon, center + horizon),
    [#fig-safe(image("../../figs/ecm-c3-p2-06.jpg"), max-h: 3.4cm, caption: [Cedimenti flessionali: rottura a fatica al raccordo di piede e per sovraccarico.])],
    [#fig-safe(image("../../figs/ecm-c3-p2-07-clean.jpg"), max-h: 3.4cm, caption: [Usura superficiale e *pitting* da fatica da contatto hertziano sui fianchi.])],
  )
]]


Le normative tecniche internazionali (ANSI/AGMA 2001-D04, ISO 6336) strutturano il progetto su due verifiche parallele — *flessione a fatica* e *usura da contatto* — confrontando per ciascuna la tensione massima di esercizio corretta con la resistenza ammissibile del materiale mediante i rispettivi coefficienti di sicurezza ($S_F$ a flessione, $S_H$ a usura).

=== Calcolo a flessione: modello approssimato di Lewis

=== Complessità dello stato tensionale nel dente

L'analisi esatta delle tensioni nel dente è complessa per tre ragioni strutturali:
    1. *Geometria tozza e variabile.* L'altezza del dente non è molto maggiore del suo spessore e la sezione varia con profilo ad evolvente, discostandosi dalla trave snella di De Saint-Venant.
    2. *Intaglio al piede.* Il raccordo tra fianco e corona induce una forte concentrazione delle tensioni.
    3. *Carico mobile.* Durante la rotazione il punto di contatto migra lungo il fianco dalla testa al piede, variando braccio flettente e direzione locale.
=== Ipotesi di Lewis e formulazione della trave

Per ottenere una stima analitica di primo tentativo, W. Lewis schematizza il dente come una *mensola incastrata* alla circonferenza di piede, di lunghezza $l_0$, larghezza di fascia $b$ e spessore critico $t_0$, introducendo due semplificazioni *conservative*:
- *Posizione peggiore del carico.* La forza di contatto $F$ viene applicata nel punto più distante dalla radice (intersezione tra la retta d'azione in sommità e l'asse di simmetria del dente), nell'ipotesi che una sola coppia di denti sia in presa: si massimizza così il braccio del momento flettente.
- *Esclusione della componente radiale $F_r$.* La forza $F_r$ induce compressione assiale nel dente. Nel diagramma di Haigh una tensione media di compressione sposta il punto di lavoro nel semipiano sinistro, dove la resistenza a fatica è maggiore o invariata; trascurare $F_r$ lascia sul lato teso una trazione più elevata di quella reale, restando a favore di sicurezza.

#figrid(
  [
    Applicando la teoria elementare della flessione alla sezione critica $a$--$a$ di momento d'inerzia $I_"xx" = b t_0^3 / 12$, la tensione normale massima sul bordo teso vale:

    $ sigma_"max" = frac(M_x y_"max", I_"xx") = frac(F_t dot.c l_0 dot.c t_0 / 2, b t_0^3 / 12) = frac(6 F_t l_0, b t_0^2) $

    Resta da individuare la posizione esatta della sezione più sollecitata $a$--$a$ lungo l'altezza del dente, poiché la sezione trasversale non è costante.
  ],
  [#include "../../figs/ecm-c3-p2-09.typ"],
)

=== Solido di uniforme resistenza e fattore di forma

Per individuare la sezione critica sull'evolvente, Lewis confronta il profilo del dente con un *solido di uniforme resistenza*, ossia una trave a sezione variabile $t(x)$ in cui la tensione massima di flessione resta costante in ogni sezione $x$ al variare del momento flettente lineare $M(x) = F_t x$:

$ sigma_"max" = frac(6 F_t x, b t(x)^2) = "cost." arrow.double t(x)^2 = frac(6 F_t, b sigma_"max") x = k x $

#figrid(
  [
    L'equazione definisce una *parabola* con vertice nel punto di applicazione della forza tangenziale $F_t$ e tangente al profilo reale del dente nella sezione $a$--$a$ al piede ($x = l_0$, $t(l_0) = t_0$).

    In ogni altra sezione il dente reale è più spesso della parabola inscritta e subisce quindi una tensione massima inferiore: la sezione di tangenza $a$--$a$ è dimostrata essere la *sezione critica*.
  ],
  [#include "../../figs/ecm-c3-p2-10.typ"],
)

Esprimendo spessore critico e braccio in funzione del modulo normale $m_n$ ($t_0 = K_1 m_n$, $l_0 = K_2 m_n$, dove $K_1, K_2$ sono costanti adimensionali dipendenti solo dalla forma del dente), la tensione nella sezione $a$--$a$ si riscrive isolando i parametri di scala:

$ sigma_"max" = frac(6 F_t l_0, b t_0^2) = frac(F_t, b m_n) dot.c frac(6 (l_0 / m_n), (t_0 / m_n)^2) = frac(F_t, b m_n) dot.c frac(6 K_2, K_1^2) = frac(F_t, b m_n) y_"Lw" = frac(F_t, b m_n Y) $

Il parametro adimensionale $y_"Lw" = 6 K_2 / K_1^2$ è il *coefficiente di Lewis* e il suo reciproco $Y = 1 / y_"Lw"$ è il *fattore di forma di Lewis*; entrambi dipendono unicamente dall'angolo di pressione $alpha_n$ e dal numero di denti $z$ (o virtuale $z'$). Imponendo $sigma_"max" <= sigma_"amm"$ si ricavano le *formule inverse di dimensionamento del modulo*:

$ m_n >= frac(F_t, b sigma_"amm" Y) quad ("oppure, fissato " b = psi_b m_n): quad m_n >= sqrt(frac(F_t, psi_b sigma_"amm" Y)) $

#figure(
  table(
    columns: (auto, auto, auto, auto, auto, auto),
    align: center,
    stroke: 0.5pt + luma(140),
    fill: (_, row) => if row == 0 { luma(235) } else { none },
    [*$z, z'$*], [*$Y$* ($alpha_n = 20°$)], [*$y_"Lw"$*], [*$z, z'$*], [*$Y$* ($alpha_n = 20°$)], [*$y_"Lw"$*],
    [12], [0,245], [4,08], [28], [0,352], [2,84],
    [13], [0,261], [3,83], [30], [0,358], [2,79],
    [14], [0,276], [3,62], [34], [0,371], [2,70],
    [15], [0,289], [3,46], [38], [0,383], [2,61],
    [16], [0,295], [3,39], [43], [0,396], [2,53],
    [17], [0,302], [3,31], [50], [0,408], [2,45],
    [18], [0,308], [3,25], [60], [0,421], [2,38],
    [19], [0,314], [3,18], [75], [0,434], [2,30],
    [20], [0,320], [3,13], [100], [0,446], [2,24],
    [21], [0,327], [3,06], [150], [0,459], [2,18],
    [22], [0,330], [3,03], [300], [0,471], [2,12],
    [24], [0,336], [2,98], [$infinity$ (dentiera)], [0,484], [2,07],
    [25], [0,346], [2,89], [—], [—], [—],
  ),
  supplement: [Tabella],
  caption: [Valori del fattore di forma $Y$ e del coefficiente di Lewis $y_"Lw"$ per angolo di pressione $alpha_n = 20°$.],
)

#nota-attenzione[
  *Numero di denti da inserire in tabella.* Per ruote cilindriche a denti diritti si entra in tabella con il numero di denti reale $z$; per ruote *elicoidali* e *coniche* è invece necessario entrare con il rispettivo *numero di denti virtuale* $z'$ ($z / (cos^3 beta)$ per elicoidali; $z / (cos delta)$ per coniche).
]

=== Limiti della formulazione semplificata

    La formula di Lewis restituisce solo una *tensione nominale convenzionale*, poiché non include l'effetto d'intaglio al raccordo di piede, gli urti dinamici d'imbocco e la condivisione del carico tra più coppie di denti.

    Le mappe numeriche FEM e fotoelastiche evidenziano infatti i picchi locali sia nel punto di contatto sia alla radice del dente. Per questo motivo le normative adottano la formula di Lewis come struttura di partenza, introducendo coefficienti correttivi sperimentali.


=== Approccio normativo (AGMA / ISO)

Le normative tecniche (AGMA, ISO, UNI) esprimono le verifiche nel Sistema Internazionale con lunghezze in $"mm"$. Entrambe le formulazioni partono da un modello analitico di base (Lewis per la flessione, Hertz per il contatto) moltiplicato per fattori correttivi sperimentali.

=== Verifica a fatica flessionale

La tensione massima di esercizio al piede del dente ha la struttura di un *Lewis modificato*, espresso rispetto al modulo trasversale $m_t$ (parametro costruttivo frontale; per denti diritti $m_t = m_n$):

$ sigma_"max,fatica" = F_t K_o K_v K_s K_H K_B frac(1, b m_t Y_J) $

Essa viene confrontata con la *tensione ammissibile a fatica* del materiale (che incorpora già il coefficiente di sicurezza $S_F$):

$ sigma_"amm,fatica" = frac(sigma_"FP", S_F) frac(Y_N, Y_theta Y_Z) , quad sigma_"max,fatica" <= sigma_"amm,fatica" $

dove $sigma_"FP"$ è la resistenza a fatica flessionale del materiale al piede del dente.

=== Verifica a usura da contatto (pitting)

La tensione massima di contatto riproduce la struttura della teoria di Hertz (radice quadrata del rapporto tra forza e geometria dell'impronta, scalata sulle proprietà elastiche $Z_E$), con $D_1$ diametro primitivo del pignone:

$ sigma_"max,usura" = Z_E sqrt(F_t K_o K_v K_s K_H Z_R frac(1, b D_1 Z_I)) $

Il confronto avviene con la *tensione ammissibile al contatto*, definita a partire dalla resistenza a fatica superficiale $sigma_"HP"$ e dal coefficiente di sicurezza a usura $S_H$:

$ sigma_"amm,contatto" = frac(sigma_"HP", S_H) frac(Z_N Z_W, Y_theta Y_Z) , quad sigma_"max,usura" <= sigma_"amm,contatto" $

#nota-attenzione[
  *Significato non lineare di $S_H$ rispetto a $S_F$.* Nella verifica a flessione $sigma_"max,fatica"$ è lineare in $F_t$, quindi $S_F$ misura direttamente il margine sul carico trasmissibile. Nella verifica a *pitting*, invece, $sigma_"max,usura" prop sqrt(F_t)$: di conseguenza, raddoppiare il margine sul carico ammissibile corrisponde a un incremento di $S_H$ pari solo a $sqrt(2) approx 1.41$ (e viceversa $S_H = 2$ equivale a un margine $4 times$ sul carico).
]

=== Significato fisico dei coefficienti correttivi

I coefficienti di carico ($K$) sono comuni a entrambe le verifiche; i termini $Y$ e $Z$ caratterizzano rispettivamente flessione e contatto:

- *$K_o$ (sovraccarico).* Tiene conto di picchi di potenza trasmessa, urti da motore o utenza e fattori di servizio.
- *$K_v$ (effetto dinamico).* Considera velocità periferica, urti inerziali all'imbocco dei denti, vibrazioni, errori di profilo e attrito.
- *$K_s$ (fattore dimensionale).* Introduce l'effetto scala in fatica: denti più grandi presentano una maggiore probabilità statistica di difetti interni.
- *$K_H$ (distribuzione del carico).* Valuta la non uniformità del carico lungo la fascia $b$, influenzata anche dalla posizione della ruota rispetto ai cuscinetti.
- *$K_B$ (spessore della corona).* Penalizza la sollecitazione flessionale quando la corona ha spessore ridotto rispetto all'altezza del dente.
- *$Y_J$ (fattore geometrico flessionale).* Rielaborazione normativa di Lewis ($Y_J = Y / K_f$): include l'effetto d'intaglio al piede e la condivisione del carico tra più coppie di denti.
- *$Y_N$, $Z_N$ (durata e durezza).* Riportano la resistenza sulla curva di Wöhler in funzione del numero di cicli di esercizio e della durezza superficiale (flessione e pitting).
- *$Y_theta$ (temperatura).* Corregge il limite di fatica quando il lubrificante supera i $120°"C"$ in condizioni di scambio termico ridotto.
- *$Y_Z$ (affidabilità).* Lega il calcolo alla dispersione statistica delle rotture a fatica: richiedere affidabilità superiori (es. $99\%$ anziché $90\%$) riduce la tensione ammissibile.
- *$Z_E$ (effetto elastico).* Racchiude i moduli di Young e i coefficienti di Poisson dei materiali di pignone e ruota secondo la teoria di Hertz.
- *$Z_R$ (stato superficiale).* Tiene conto della rugosità dei fianchi e delle eventuali tensioni residue.
- *$Z_I$ (fattore geometrico di pitting).* Esprime le curvature locali dei profili necessarie a definire l'impronta di contatto hertziana.
- *$Z_W$ (rapporto di durezza).* Il pignone ha meno denti e accumula più cicli della ruota; viene quindi temprato a durezza maggiore, richiedendo una correzione sull'accoppiamento elastico-superficiale.

=== Schema iterativo di progettazione di una coppia di ingranaggi

Note da specifica la potenza $P$, la velocità angolare del pignone $omega_1$, il rapporto di trasmissione $tau$, l'interasse $I$ e una scelta preliminare dei materiali, il dimensionamento procede per iterazioni successive:

#nota-metodo(titolo: "Procedura iterativa di dimensionamento")[
  1. *Diametri primitivi preliminari.* Si dimensiona l'albero a torsione (con ampio margine di sicurezza) e si fissa un diametro primitivo del pignone $D_1$ sufficientemente maggiore per consentire il calettamento; tramite $tau$ si determina $D_2$, verificandone la compatibilità con l'interasse $I = (D_1 + D_2) / 2$.
  2. *Azioni sul dente.* Da $P$ e $omega_1$ si calcola la coppia $M_1 = P / omega_1$, quindi la forza tangenziale $F_t = 2 M_1 / D_1$ (e le eventuali componenti $F_r, F_a$).
  3. *Numero minimo di denti e modulo di tentativo.* Fissato l'angolo di pressione $alpha$, dai criteri di non interferenza si ricava il numero minimo di denti del pignone $z_1$ e un modulo iniziale unificato $m approx D_1 / z_1$.
  4. *Iterazione a fatica flessionale.* Impostato $sigma_"max,fatica" <= sigma_"amm,fatica"$ con rapporto di fascia $psi_b = b / m in [9, 14]$, si assestano $b$ e $m$ per tentativi. Se la verifica non è soddisfatta, si aumenta prima la larghezza di fascia $b$ (entro gli ingombri assiali), poi il modulo $m$ e, se ancora insufficiente, si passa a un materiale più resistente.
  5. *Verifica al pitting e passaggio agli alberi.* Con i valori definitivi di $b$, $m$, $z_1, z_2$ e $D_1$ si esegue la verifica a usura da contatto. A convergenza si definisce la geometria finale della dentatura e si trasferiscono le forze risultanti al calcolo di alberi e cuscinetti.
]

#nota[
  *Limiti della trattazione di base.* Questa esposizione non copre aspetti costruttivi avanzati — quali il calcolo dei rendimenti dei riduttori, lo strisciamento specifico dei fianchi, la correzione dei profili (*profile shift*), le dentature non ad evolvente e le tabelle complete delle normative — approfonditi nei corsi specialistici successivi.
]
