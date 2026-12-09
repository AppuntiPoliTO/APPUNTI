#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#domanda-esame(numero: 13)[Ricavare il campo di tensione nella sezione circolare soggetta a torsione pura e definire il fattore di rigidezza torsionale $I_t$.]
== Torsione nella sezione circolare

Consideriamo una trave a sezione circolare, piena o cava, soggetta a due momenti torcenti uguali e contrari $M_x = M_t$ applicati alle basi. Per questa geometria il problema di De Saint-Venant ammette soluzione analitica esatta nell'ipotesi di #ipotesi[conservazione delle sezioni piane]: ogni sezione trasversale ruota rigidamente nel proprio piano attorno all'asse $x$ e su di essa agisce solo la tensione tangenziale $tau$.

Isoliamo un tronco di lunghezza $l$. La generica fibra longitudinale $A_0 B_0$, a distanza radiale $r$ dall'asse $x$, si dispone secondo un tratto di elica $A_0 B$ inclinato di un angolo $gamma$ (*scorrimento angolare*). Nell'ipotesi di #ipotesi[piccoli spostamenti], lo scorrimento si lega all'angolo di rotazione torsionale $theta$ tramite l'arco $B_0 B = r theta$:

$ gamma approx tan gamma = (B_0 B) / l = r theta / l $

Per materiale omogeneo, _isotropo_ ed _elastico lineare_, la legge di Hooke a taglio fornisce la tensione tangenziale $tau$ in funzione del modulo di elasticità tangenziale $G = E \/ (2 (1 + nu))$:

$ tau = G gamma = G r theta / l $

#fig-safe(include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig12.typ", caption: [Tronco circolare di lunghezza $l$ soggetto a momento torcente $M_t$ (sinistra) e sezione trasversale con forze tangenziali elementari (destra).]) /* figura materiale-c6-p6-01, pagina 7: Ridurre il ritaglio ai soli due schemi affiancati, eliminando eventuali testi di contorno  */

Su ogni area elementare $dif A$ a distanza $r$ dal baricentro agisce la forza tangenziale $dif F = tau dif A$, ortogonale al raggio. Imponendo l'equivalenza alla rotazione attorno all'asse $x$, si ottiene:

$ M_t = integral_A tau r dif A = G theta / l integral_A r^2 dif A = G I_p / l theta $

dove $I_p = integral_A r^2 dif A$ è il *momento d'inerzia polare* della sezione. Invertendo la relazione si ricavano l'angolo di torsione $theta$ e l'*angolo unitario di torsione* $theta_u = theta \/ l$:

$ theta = (M_t l) / (G I_p) quad ==> quad theta_u = M_t / (G I_p) $

Il termine $G I_p \/ l$ è la *rigidezza torsionale* del tronco. Sostituendo $theta \/ l = M_t \/ (G I_p)$ nella legge costitutiva, si ottiene il campo di tensione tangenziale:

$ tau = M_t / I_p r $

La tensione tangenziale cresce linearmente con $r$: è nulla sull'asse e massima sul bordo esterno, per $r = D \/ 2$ ($D$ diametro esterno). Introducendo il *modulo di resistenza torsionale* $W_t = I_p \/ (D \/ 2)$, la tensione massima vale $tau_"max" = M_t \/ W_t$, dove:
- sezione circolare piena ($I_p = pi D^4 \/ 32$): $W_t = pi D^3 \/ 16$;
- sezione circolare cava di diametri $D$ e $d$ ($I_p = pi (D^4 - d^4) \/ 32$): $W_t = pi (D^4 - d^4) \/ (16 D)$.

Per sezioni di forma qualunque si definisce in generale il *fattore di rigidezza torsionale* $I_t$ (con dimensioni di una lunghezza alla quarta) mediante la relazione:

$ theta_u = M_t / (G I_t) $

Nella sola sezione circolare (piena o cava), in assenza di ingobbamento, il fattore di rigidezza torsionale coincide con il momento d'inerzia polare, $I_t = I_p$.

#nota[Poiché nella sezione circolare le fibre centrali sono poco sollecitate ($tau prop r$), a parità di area una sezione cava offre $I_p$ e $W_t$ nettamente superiori rispetto a una sezione piena.]

== Sezioni rettangolari e aperte a parete sottile

Nelle sezioni non circolari l'ipotesi di conservazione delle sezioni piane non è valida: le sezioni subiscono *ingobbamento* fuori dal proprio piano e non si applica la formula $tau = M_t r \/ I_p$.

Lo stato tensionale si studia con l'*analogia idrodinamica*: considerando un recipiente di pari contorno contenente un fluido in rotazione, la velocità del fluido è proporzionale alla tensione tangenziale di torsione e le linee di flusso ne riproducono l'andamento. Nella sezione rettangolare di lati $a gt.eq b$, la $tau$ è nulla al centro e negli spigoli e raggiunge il massimo nei punti medi dei lati lunghi $a$:

$ tau_"max" = alpha M_t / (a b^2) = M_t / I_t b $

con fattore di rigidezza torsionale $I_t = a b^3 \/ alpha$ e angolo unitario $theta_u = M_t \/ (G I_t)$. Il coefficiente $alpha$ dipende dal rapporto $a \/ b$ come in tabella.

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  align: center,
  [$a \/ b$], [$1$], [$1.5$], [$2$], [$3$], [$10$], [$infinity$],
  [$alpha$], [$4.80$], [$4.33$], [$4.06$], [$3.74$], [$3.20$], [$3$],
)

=== Sezioni aperte a parete sottile

I risultati del rettangolo allungato ($a >> b$, $alpha = 3$) valgono per le sezioni aperte a parete sottile (profilati a I, T, L, C, Z), in cui i flussi di $tau$ si richiudono lungo il contorno di ciascun singolo tratto rettilineo.

Scomponendo la sezione in $n$ tratti di lunghezza $a_i$ e spessore $b_i << a_i$, la continuità impone un unico angolo unitario $theta_(u, i) = theta_u$, da cui $M_(t, i) = M_t I_(t, i) \/ I_t$. Sommando i contributi $M_t = sum_(i = 1)^n M_(t, i)$ si ricavano il fattore di rigidezza torsionale complessivo e la tensione massima in ogni tratto:

$ I_t = sum_(i = 1)^n 1 / 3 a_i b_i^3 quad quad tau_("max", i) = M_t / I_t b_i $

La tensione tangenziale massima assoluta si manifesta quindi nel tratto di spessore maggiore.

#figure(
  include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig13.typ"
)

#nota-attenzione(titolo: "Attenzione — Sezioni non circolari")[Nelle sezioni rettangolari e aperte sottili non si può usare $I_p$ al posto di $I_t$: a causa dell'ingobbamento $I_t$ è molto minore di $I_p$ (scala con $b_i^3$), rendendo i profili aperti scarsamente rigidi a torsione.]

#domanda-esame(numero: 14)[Sezioni chiuse a parete sottile soggette a torsione: ipotesi e relazione per la tensione tangenziale (I formula di Bredt).]
== Sezioni chiuse a parete sottile e prima formula di Bredt

Consideriamo una trave con sezione chiusa a parete sottile di forma generica e spessore $s$ (costante o variabile) piccolo rispetto alle dimensioni della sezione. La trattazione si fonda sulle ipotesi di #ipotesi[parete sottile]:

#figrid(
  [
    - la tensione tangenziale $tau$ è uniforme lungo lo spessore $s$ e pari al valor medio $tau_m$ sulla linea mediana;
    - la tensione $tau$ è ovunque tangente alla linea mediana tra bordo interno ed esterno;
    - il *flusso di taglio* $q = tau s$ è costante lungo tutto il perimetro chiuso della sezione.
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig14.typ" /* figura materiale-c6-p6-02, pagina 20: Sezione chiusa a parete sottile di forma generica con linea mediana tratteggiata, area rac */
  ],
)

Su un tratto elementare di parete di lunghezza $dif l$ e area $dif A = s dif l$ agisce la forza tangenziale infinitesima $dif F = tau dif A = tau s dif l = q dif l$, tangente alla linea mediana.

#figrid(
  [
    Detto $delta$ il braccio di $dif F$ rispetto al baricentro della sezione (distanza dal baricentro alla retta tangente alla linea mediana), il triangolo elementare di base $dif l$ e altezza $delta$ ha area $dif Omega = (1 \/ 2) delta dif l$, da cui $dif l dot delta = 2 dif Omega$.
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig15.typ" /* figura materiale-c6-p6-03, pagina 22: Elemento infinitesimo di parete sottile di spessore $s$ e lunghezza $dif l$, con forza tan */
  ],
)

Il momento torcente infinitesimo rispetto all'asse $x$ della trave vale:

$ dif M_t = dif F dot delta = tau s dif l dot delta = 2 tau s dif Omega = 2 q dif Omega $

Integrando lungo l'intero contorno chiuso e portando fuori dall'integrale il flusso costante $q = tau s$, si ottiene:

$ M_t = integral.cont dif M_t = 2 q integral.cont dif Omega = 2 Omega q = 2 Omega tau s $

dove $Omega$ è l'area racchiusa dalla linea mediana della parete. Esplicitando $tau$ si ottiene la *prima formula di Bredt*:

$ tau = tau_m = M_t / (2 Omega s) $

Per pareti con spessore costante a tratti $s_i$, in ciascun tratto vale $tau_i = M_t \/ (2 Omega s_i)$: il flusso $q = M_t \/ (2 Omega)$ resta costante lungo il contorno, mentre la tensione tangenziale è inversamente proporzionale allo spessore.

#nota-attenzione(titolo: "Attenzione — Spessore critico: aperte vs chiuse")[Nelle sezioni chiuse sottili la tensione massima si raggiunge nel tratto più sottile ($tau_i prop 1 \/ s_i$), all'opposto delle sezioni aperte ($tau_("max", i) prop b_i$). Inoltre $Omega$ è sempre l'area delimitata dalla linea mediana, non dal bordo esterno né da quello interno.]

#domanda-esame(numero: 15)[Ricavare l'angolo unitario di rotazione torsionale e la II formula di Bredt.]
== Angolo unitario di torsione e seconda formula di Bredt

Per ricavare l'angolo unitario di torsione $theta_u$ di una sezione chiusa a parete sottile, uguagliamo per un tronco di lunghezza unitaria il lavoro esterno $L_e = (1 \/ 2) M_t theta_u$ all'energia elastica interna di deformazione tangenziale.

Nell'ipotesi di #ipotesi[materiale elastico lineare] ($gamma = tau \/ G$) e tensione uniforme nello spessore, l'energia elastica interna per unità di lunghezza vale:

$ U = 1 / 2 integral_A tau gamma dif A = 1 / (2 G) integral.cont tau^2 s dif l $

Sostituendo la prima formula di Bredt, $tau = M_t \/ (2 Omega s)$, l'integrale diventa:

$ U = 1 / (2 G) integral.cont (M_t^2) / (4 Omega^2 s^2) s dif l = (M_t^2) / (8 G Omega^2) integral.cont (dif l) / s $

Dal bilancio energetico $L_e = U$, ovvero $(1 \/ 2) M_t theta_u = (M_t^2 \/ (8 G Omega^2)) integral.cont (dif l) \/ s$, si ricava la *seconda formula di Bredt* per l'angolo unitario di torsione $theta_u$ e per l'angolo di rotazione totale $theta = theta_u l$ su un tronco di lunghezza $l$:

$ theta_u = M_t / (4 G Omega^2) integral.cont (dif l) / s, quad theta = theta_u l = (M_t l) / (4 G Omega^2) integral.cont (dif l) / s $

Confrontando con $theta_u = M_t \/ (G I_t)$ si identifica il fattore di rigidezza torsionale $I_t = 4 Omega^2 \/ integral.cont (dif l \/ s)$. Se la parete è composta da $n$ tratti di lunghezza $l_i$ e spessore costante $s_i$, la formula si riscrive come somma finita:

$ theta_u = M_t / (4 G Omega^2) sum_(i = 1)^n l_i / s_i $

#nota[A parità di area e spessore, una sezione chiusa è di ordini di grandezza più rigida a torsione della corrispondente sezione aperta: nella chiusa $I_t prop s$, mentre nell'aperta $I_t prop s^3$.]

=== Esempio: sezione scatolare rettangolare a parete sottile

#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    Data una sezione chiusa rettangolare di dimensioni esterne $l_1$ e $l_2$ e quattro pareti di spessori $s_1, s_2, s_3, s_4$ soggetta a $M_t$, l'area racchiusa dalla linea mediana vale:

    $ Omega = (l_1 - s_2 / 2 - s_4 / 2) (l_2 - s_1 / 2 - s_3 / 2) $

    Le tensioni tangenziali nei quattro tratti sono $tau_i = M_t \/ (2 Omega s_i)$ (per $i = 1, 2, 3, 4$) e l'angolo unitario di torsione, indicate con $l_(m 1), l_(m 2), l_(m 3), l_(m 4)$ le lunghezze medie dei quattro lati, risulta:

    $ theta_u = M_t / (4 G Omega^2) (l_(m 1) / s_1 + l_(m 2) / s_2 + l_(m 3) / s_3 + l_(m 4) / s_4) $
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig16.typ"
  ],
)
