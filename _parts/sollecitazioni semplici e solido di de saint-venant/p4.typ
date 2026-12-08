#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#domanda-esame(numero: 9)[Usare il metodo inverso per ricavare $sigma_(x x) = N \/ A$. Perché la soluzione vale solo lontano dalle basi?]
== Sforzo normale semplice

Per determinare la distribuzione delle tensioni nella trave di De Saint-Venant soggetta a una sola caratteristica di sollecitazione si applica il *metodo semi-inverso*, articolato in quattro passaggi:

- si formula un'ipotesi sul campo di spostamenti della sezione trasversale;
- si ricava il campo di deformazione mediante le equazioni di congruenza;
- si determina il campo di tensione tramite il legame costitutivo elastico lineare;
- si impongono le equazioni di equivalenza tra le tensioni e le caratteristiche di sollecitazione.

Consideriamo una trave rettilinea di asse $x$ e area trasversale $A$ soggetta al solo *sforzo normale* $N != 0$, con le restanti caratteristiche di sollecitazione nulle ($T_y = T_z = M_t = M_(f y) = M_(f z) = 0$). Assumiamo come ipotesi cinematica che le sezioni trasversali traslino rigidamente lungo l'asse $x$ di una quantità proporzionale alla coordinata assiale:

$ u (x) = k x $

dove $k$ è una costante incognita. Derivando il campo di spostamenti rispetto a $x$ otteniamo, per congruenza, la deformazione assiale uniforme:

$ epsilon_(x x) = (dif u) / (dif x) = k $

Nell'ipotesi di #ipotesi[materiale elastico lineare, omogeneo e isotropo], la legge di Hooke monoassiale fornisce la tensione normale associata:

$ sigma_(x x) = E epsilon_(x x) = E k = "costante" $

La tensione normale $sigma_(x x)$ prodotta dallo sforzo normale ha dunque distribuzione uniforme su tutta la sezione trasversale. L'unica componente di tensione che contribuisce allo sforzo normale è $sigma_(x x)$; imponendo l'equazione di equivalenza si ottiene:

$ N = integral_A sigma_(x x) dif A = integral_A E k dif A = E k A $

Ricavando la costante $k = N \/ (E A)$ e sostituendola nell'espressione di $sigma_(x x)$, perveniamo alla relazione cercata:

$ sigma_(x x) = N / A $

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Per verificare la coerenza della soluzione con le rimanenti caratteristiche di sollecitazione nulle, imponiamo le equazioni di equivalenza dei momenti flettenti $M_(f z) = 0$ e $M_(f y) = 0$:

    $ - integral_A sigma_(x x) y dif A = - N / A S_z = 0, quad integral_A sigma_(x x) z dif A = N / A S_y = 0 $

    Poiché $sigma_(x x) != 0$, le due uguaglianze sono soddisfatte solo se i momenti statici $S_z = integral_A y dif A$ e $S_y = integral_A z dif A$ si annullano, ossia se gli assi $y$ e $z$ sono baricentrici.
  ],
  [
    #fig-safe(image("../../figs/materiale-c6-p4-01.jpg")) /* figura materiale-c6-p4-01, pagina 6: Mostrare il concio di trave con terna destrorsa $x$, $y$, $z$ (asse $z$ uscente), freccia  */
  ],
)

Lo sforzo normale semplice deve pertanto avere retta d'azione passante per il baricentro della sezione trasversale; in caso contrario nascerebbe un momento flettente associato all'eccentricità del carico.

La soluzione $sigma_(x x) = N \/ A$ descrive esattamente lo stato tensionale solo se il carico esterno sulle basi è distribuito con la medesima legge uniforme. Nelle applicazioni reali le forze di estremità sono applicate in modo localizzato, alterando il campo di tensione in prossimità dei vincoli e dei punti di carico. Per il #ipotesi[principio di De Saint-Venant], tuttavia, le perturbazioni locali si smorzano rapidamente e, a una distanza dalle basi confrontabile con le dimensioni trasversali della sezione, la distribuzione delle tensioni dipende esclusivamente dallo sforzo normale risultante $N$ e coincide con $sigma_(x x) = N \/ A$.

#nota[La formula $sigma_(x x) = N \/ A$ vale sia per trazione ($N > 0$, $sigma_(x x) > 0$) sia per compressione ($N < 0$, $sigma_(x x) < 0$), purché in compressione l'elemento non sia soggetto a instabilità elastica.]

#domanda-esame(numero: 10)[Definire la flessione retta e ricavare l'asse neutro (con opportuno disegno).]
== Flessione retta e asse neutro

La *flessione pura* è la condizione di sollecitazione in cui, nelle sezioni trasversali della trave, l'unica caratteristica di sollecitazione presente è il momento flettente; se il momento flettente è accompagnato da taglio si parla invece di *flessione semplice*. La flessione pura si distingue in *flessione retta* e *flessione deviata*. Si ha flessione retta quando il momento flettente agisce in un *piano di sollecitazione* $pi$ contenente l'asse geometrico $x$ della trave e uno degli assi principali d'inerzia della sezione trasversale ($y$ oppure $z$).

Consideriamo una trave rettilinea a sezione costante, simmetrica rispetto all'asse $y$, caricata agli estremi da due momenti flettenti $M_(f z)$ uguali e contrari giacenti nel piano di sollecitazione $x y$ (intersezione con la sezione lungo l'asse di sollecitazione $y$). Per effetto della flessione, la trave si inflette e l'asse geometrico si dispone lungo una *linea elastica* approssimabile con un arco di circonferenza di raggio costante $R$, giacente nel piano di inflessione che, per simmetria, coincide con il piano di sollecitazione. Le fibre dal lato convesso si allungano (zona tesa), quelle dal lato concavo si accorciano (zona compressa), mentre le fibre la cui lunghezza rimane invariata appartengono all'*asse neutro* $n$, luogo dei punti della sezione in cui deformazione e tensione normale si annullano.

Applichiamo il metodo semi-inverso nel riferimento centrale principale d'inerzia $(G, x, y, z)$, con $M_(f z) != 0$ e $N = T_y = T_z = M_t = M_(f y) = 0$. Come ipotesi cinematica assumiamo che le sezioni trasversali rimangano piane e ruotino rigidamente di un angolo $alpha_z$ nel piano $x y$; lo spostamento assiale di un punto generico di ordinata $y$ è quindi:

$ u (x, y) = - alpha_z y $

Derivando rispetto a $x$ otteniamo, per congruenza, il campo di deformazione assiale:

$ epsilon_(x x) = (dif u) / (dif x) = - (dif alpha_z) / (dif x) y = - k_z y $

dove $k_z = (dif alpha_z) / (dif x)$ rappresenta la curvatura della linea elastica nel piano $x y$.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    La stessa relazione di congruenza si ricava per via geometrica isolando un concio inflesso di raggio di curvatura $R$ e centro $O$. La fibra neutra $A B$ conserva lunghezza $l$, mentre una fibra $C D$ posta a distanza $y$ dall'asse neutro assume lunghezza $l + Delta l$. Dalla similitudine dei settori circolari $O A B$ e $O C D$ segue:

    $ (l + Delta l) / l = (R - y) / R ==> epsilon_(x x) = (Delta l) / l = - y / R $

    Identificando la curvatura con $k_z = 1 \/ R$, si ritrova $epsilon_(x x) = - k_z y$.
  ],
  [
    #fig-safe(image("../../figs/materiale-c6-p4-02.jpg")) /* figura materiale-c6-p4-02, pagina 16: Mostrare il concio di trave inflesso con centro di curvatura $O$, raggio $R$, fibra neutra */
  ],
)

Nell'ipotesi di #ipotesi[materiale elastico lineare, omogeneo e isotropo], applicando la legge di Hooke otteniamo una distribuzione lineare di tensione normale sulla sezione trasversale:

$ sigma_(x x) = E epsilon_(x x) = - E k_z y $

Per determinare la posizione dell'asse neutro imponiamo l'equazione di equivalenza allo sforzo normale, che nella flessione pura è nullo:

$ N = integral_A sigma_(x x) dif A = - E k_z integral_A y dif A = - E k_z S_z = 0 $

Poiché in presenza di momento flettente la curvatura $k_z$ e il modulo elastico $E$ sono diversi da zero, la condizione è soddisfatta unicamente se il momento statico $S_z = integral_A y dif A$ è nullo. Ciò dimostra che l'asse neutro $z$ è un *asse baricentrico*: nella flessione retta esso passa per il baricentro $G$ della sezione ed è perpendicolare all'asse di sollecitazione $y$, coincidendo con l'asse principale d'inerzia $z$.

=== Formula di Navier e distribuzione delle tensioni

Per esprimere la tensione normale in funzione del momento flettente applicato $M_(f z)$, imponiamo l'equazione di equivalenza del momento rispetto all'asse $z$:

$ M_(f z) = - integral_A sigma_(x x) y dif A = E k_z integral_A y^2 dif A = E k_z I_z $

dove $I_z = integral_A y^2 dif A$ è il momento d'inerzia della sezione rispetto all'asse neutro $z$. Da questa relazione si ricava la curvatura $k_z = M_(f z) \/ (E I_z)$, con $E I_z$ rigidezza flessionale della sezione. Sostituendo $k_z$ nell'espressione di $sigma_(x x)$ si ottiene la *formula di Navier* per la flessione retta:

$ sigma_(x x) = - M_(f z) / I_z y $

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    La tensione normale varia linearmente con la distanza $y$ dall'asse neutro baricentrico $z$, sul quale si annulla, e raggiunge i valori estremi sulle fibre più lontane da esso. Un momento $M_(f z) > 0$ comprime le fibre con $y > 0$ ($sigma_(x x) < 0$) e tende le fibre con $y < 0$ ($sigma_(x x) > 0$). Nel caso analogo di flessione retta nel piano $x z$ con il solo momento $M_(f y) != 0$, lo stesso sviluppo conduce a:

    $ sigma_(x x) = M_(f y) / I_y z $

    con asse neutro coincidente con l'asse baricentrico $y$.
  ],
  [
    #fig-safe(image("../../figs/materiale-c6-p4-03.jpg")) /* figura materiale-c6-p4-03, pagina 19: Mostrare il concio di trave con terna $x$, $y$, $z$ (asse $z$ uscente), freccia curva del  */
  ],
)

#nota-attenzione(titolo: "Attenzione — Segni nella formula di Navier")[Nella terna destrorsa $(x, y, z)$ un momento positivo $M_(f z)$ genera compressione nel semipiano $y > 0$ (segno meno in $sigma_(x x) = - (M_(f z) \/ I_z) y$), mentre un momento positivo $M_(f y)$ genera trazione nel semipiano $z > 0$ (segno più in $sigma_(x x) = (M_(f y) \/ I_y) z$). Verificare sempre il verso delle fibre tese e compresse dal senso fisico di inflessione.]

=== Modulo di resistenza a flessione

_Integrazione (non presente nelle slide):_ per una sezione simmetrica rispetto all'asse neutro $z$, con fibra più distante a quota $y_"max"$, la massima tensione normale in valore assoluto è $sigma_(x x, "max") = abs(M_(f z)) \/ W_(f z)$, dove $W_(f z) = I_z \/ y_"max"$ è il *modulo di resistenza a flessione* (in $"mm"^3$). Per una sezione rettangolare di base $b$ e altezza $h$ e per una sezione circolare piena di diametro $d$ valgono i risultati:

$ W_(f z) = (b h^2) / 6, quad W_f = (pi d^3) / 32 $
