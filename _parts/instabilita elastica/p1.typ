#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Instabilità elastica

#domanda-esame(numero: 30)[Definire l'instabilità elastica e ricavare il carico critico euleriano (con opportuno disegno).]
== Stabilità dell'equilibrio e carico critico euleriano

Per introdurre il concetto di stabilità dell'equilibrio conviene richiamare il modello elementare di una sfera rigida appoggiata su tre superfici diverse:
- nel punto più basso di una superficie concava l'equilibrio è _stabile_, poiché una piccola perturbazione genera un richiamo che riporta la sfera nella posizione iniziale;
- nel punto più alto di una superficie convessa l'equilibrio è _instabile_, poiché una minima perturbazione allontana definitivamente la sfera dalla configurazione iniziale;
- su un piano orizzontale l'equilibrio è _indifferente_, poiché esistono infinite configurazioni di equilibrio adiacenti a quella di partenza.

Un comportamento analogo si manifesta in una trave snella soggetta a compressione assiale (*asta di Eulero*). Fino a un determinato valore del carico assiale, l'asta mantiene una configurazione rettilinea stabile anche in presenza di piccoli disturbi laterali; al raggiungimento di un valore di soglia, detto *carico critico*, la configurazione rettilinea diventa instabile e l'asta si inflette lateralmente. Tale fenomeno prende il nome di *instabilità elastica* (o _carico di punta_) e può verificarsi a tensioni sensibilmente inferiori ai limiti di snervamento o di rottura del materiale.

=== Asta di Eulero e carico critico

Per determinare analiticamente il carico critico studiamo il modello dell'asta appoggiata-cernierata soggetta a compressione centrata.

#figrid(
  [
    Consideriamo una trave rettilinea di lunghezza $l$, vincolata con un carrello in $A$ e una cerniera in $B$, compressa da una forza assiale $P$ applicata lungo l'asse $x$. Nell'ipotesi di #ipotesi[materiale lineare elastico e piccoli spostamenti], assumiamo che esista una configurazione equilibrata perturbata caratterizzata dallo spostamento trasversale $y (x)$ nel piano $x y$ e dal conseguente accorciamento assiale $u$ dell'estremo $A$.
  ],
  [
    #include "../../figs/instabilita-elastica/materiale-c11-p1-01.typ" /* figura materiale-c11-p1-01, pagina 5: Asta di Eulero orizzontale lunga $l$ con carrello in $A$ (spostamento assiale $u$), cernie */
  ],
)

Nella configurazione inflessa, il carico assiale $P$ produce in ogni sezione di ascissa $x$ un momento flettente $M_(f z) (x) = - P y (x)$. Richiamando l'equazione differenziale della linea elastica in campo elastico lineare, imponiamo l'equilibrio flessionale:

$ (dif^2 y (x)) / (dif x^2) = (M_(f z) (x)) / (E I_z) = (- P y (x)) / (E I_z) $

dove $E$ è il modulo di elasticità longitudinale del materiale e $I_z$ è il momento d'inerzia della sezione trasversale rispetto all'asse $z$. Introducendo il parametro ausiliario $alpha^2 = P \/ (E I_z)$, l'equazione diventa un'equazione differenziale ordinaria lineare omogenea del secondo ordine a coefficienti costanti:

$ (dif^2 y (x)) / (dif x^2) + alpha^2 y (x) = 0 $

L'integrale generale dell'equazione è espresso in forma trigonometrica mediante due costanti di integrazione $C_1$ e $C_2$:

$ y (x) = C_1 sin (alpha x) + C_2 cos (alpha x) $

Le costanti si determinano imponendo le condizioni al contorno cinematiche agli estremi vincolati. L'appoggio in $A$ ($x = 0$) impone uno spostamento trasversale nullo:

$ y (0) = C_2 = 0 ==> y (x) = C_1 sin (alpha x) $

La cerniera in $B$ ($x = l$) fornisce la seconda condizione al contorno:

$ y (l) = C_1 sin (alpha l) = 0 $

Quest'ultima equazione ammette due possibilità distinte:
- $C_1 = 0$, che restituisce la soluzione banale $y (x) = 0$, corrispondente all'asta che rimane rettilinea e non si inflette;
- $sin (alpha l) = 0$ con $C_1 != 0$, che ammette configurazioni inflesse non banali quando $alpha l = n pi$, con $n = 1, 2, 3, dots$ intero positivo.

Sostituendo la condizione $alpha = n pi \/ l$ nella definizione di $alpha^2$, si ricava lo spettro dei carichi assiali per i quali esiste una configurazione di equilibrio inflessa:

$ alpha^2 = P / (E I_z) = (n^2 pi^2) / l^2 ==> P_"cr" = (n^2 pi^2 E I_z) / l^2 $

La soluzione di interesse applicativo è la *prima forma di inflessione*, corrispondente al minimo carico critico ($n = 1$), poiché l'asta raggiunge l'instabilità non appena il carico eguaglia tale valore:

$ P_"cr" = (pi^2 E I_z) / l^2 $

Analizzando le configurazioni di equilibrio al variare del carico assiale, si distinguono due condizioni:
- per $P < P_"cr"$ (_condizioni subcritiche_), l'unica configurazione possibile è quella rettilinea non inflessa, che risulta stabile;
- per $P gt.eq P_"cr"$ (_condizioni critiche_), la configurazione rettilinea diventa instabile e diviene possibile anche la configurazione inflessa, innescata da una qualsiasi piccola perturbazione trasversale o imperfezione geometrica.

=== Influenza dei vincoli e lunghezza libera d'inflessione

La derivazione precedente si riferisce al caso fondamentale di asta appoggiata-cernierata, ma può essere generalizzata a qualsiasi condizione di vincolo introducendo la *lunghezza libera d'inflessione* $l_0$:

$ P_"cr" = (pi^2 E I_z) / l_0^2 $

Fisicamente, $l_0$ rappresenta la distanza tra due *punti di flesso* consecutivi della deformata elastica (sezioni a curvatura e momento flettente nulli, $M_f = 0$), ossia la lunghezza della semionda sinusoidale equivalente dell'asta incernierata agli estremi. Nella figura seguente sono riportati i quattro schemi di vincolo fondamentali con la rispettiva deformata elastica tratteggiata e i punti di flesso evidenziati.

#fig-safe(include "../../figs/instabilita-elastica/materiale-c11-p1-02.typ", max-h: 9.2cm, caption: [I quattro schemi di vincolo fondamentali dell'asta di Eulero con deformata elastica tratteggiata, lunghezza libera d'inflessione $l_0$ e carico critico $P_"cr"$.]) /* figura materiale-c11-p1-02: Quattro schemi di vincolo 2x2 con deformate tratteggiate */

_Nota: lo studio è stato impostato nel piano $x y$, ma nella realtà l'inflessione avviene sempre nel piano di minore rigidezza flessionale, ossia rispetto all'asse principale d'inerzia della sezione con momento d'inerzia minimo._

#domanda-esame(numero: 31)[Definire la snellezza e ricavare la snellezza limite; tracciare l'iperbole di Eulero e spiegare cosa accade sotto la snellezza limite.]
== Tensione critica, snellezza e iperbole di Eulero

Dividendo il carico critico euleriano per l'area $A$ della sezione trasversale, si ottiene la *tensione critica* di compressione che induce l'instabilità elastica:

$ sigma_"cr" = P_"cr" / A = (pi^2 E I_z) / (A l_0^2) $

Per separare il contributo del materiale da quello puramente geometrico e vincolare, si introduce il *raggio d'inerzia* della sezione trasversale $rho_z = sqrt(I_z \/ A)$ e si definisce la *snellezza* dell'asta (parametro adimensionale geometrico):

$ lambda = l_0 / rho_z $

Sostituendo $I_z \/ A = rho_z^2$ nella formula precedente, la tensione critica assume la forma dell'*iperbole di Eulero*:

$ sigma_"cr" = (pi^2 E) / lambda^2 $

La relazione di Eulero è valida solo finché il materiale rimane in campo lineare elastico. Considerando un materiale con comportamento elasto-plastico caratterizzato da una tensione limite $sigma_"lim"$ (tipicamente la tensione di snervamento $R_p$ o $R_"p0.2"$), la tensione critica non può superare $sigma_"lim"$. Imponendo la condizione limite $sigma_"cr" = sigma_"lim"$ si ricava la *snellezza limite*:

$ lambda_"lim" = pi sqrt(E / sigma_"lim") $

A differenza della snellezza geometrica $lambda$, la snellezza limite $lambda_"lim"$ è una grandezza puramente fisica che dipende unicamente dalle proprietà meccaniche del materiale ($E$ e $sigma_"lim"$). Riportando la tensione critica in funzione della snellezza in forma adimensionale rispetto ai valori limite, si ottiene una curva universale valida per qualsiasi materiale elasto-plastico.

#fig-safe(include "../../figs/instabilita-elastica/materiale-c11-p1-03.typ", caption: [Andamento adimensionale della tensione critica in funzione della snellezza: tratto a resistenza costante sotto $lambda_"lim"$ e iperbole di Eulero oltre $lambda_"lim"$.]) /* figura materiale-c11-p1-03, pagina 13: Grafico adimensionale di $sigma_cr / sigma_lim$ in funzione di $lambda / lambda_lim$ da $0 */

Il grafico evidenzia due regimi di collasso nettamente distinti:
- per $lambda > lambda_"lim"$ (_aste snelle_), il cedimento avviene per instabilità elastica a una tensione $sigma_"cr" < sigma_"lim"$ governata dall'iperbole di Eulero; poiché $sigma_"cr"$ dipende solo dal modulo di Young $E$ e dalla geometria ($lambda$), la sicurezza all'instabilità non aumenta scegliendo un materiale più resistente, ma solo impiegando un materiale con modulo elastico maggiore oppure riducendo la snellezza;
- per $lambda < lambda_"lim"$ (_aste tozze_), il materiale raggiunge il limite di snervamento o rottura prima che si manifesti l'instabilità elastica, pertanto la tensione massima sopportabile rimane limitata a $sigma_"lim"$.

#nota-attenzione(titolo: "Attenzione — Zona sotto la snellezza limite")[
  Per $lambda < lambda_"lim"$ la formula di Eulero non è applicabile perché prevede tensioni critiche superiori alla resistenza del materiale ($sigma_"cr" > sigma_"lim"$): in tale zona il cedimento avviene per resistenza e non per instabilità elastica. Inoltre, poiché il collasso per carico di punta ($lambda > lambda_"lim"$) è improvviso e catastrofico, si adotta sempre un coefficiente di sicurezza più elevato rispetto allo snervamento ($s_"inst el" > s_S$).
]

== Esempi applicativi

=== Esempio: Carico critico di prima e seconda forma

Consideriamo una trave appoggiata-cernierata di lunghezza $L = 2 "m"$ e modulo elastico $E = 200 thin 000 "MPa"$, con sezione rettangolare di dimensioni $b_1 = 50 "mm"$ e $b_2 = 20 "mm"$, soggetta a compressione assiale $F$. Si vogliono determinare i carichi critici di prima ($n = 1$) e seconda ($n = 2$) forma di inflessione.

L'inflessione avviene nel piano di minore rigidezza flessionale, quindi si calcola il momento d'inerzia minimo della sezione rettangolare:

$ I_z = (b_1 b_2^3) / 12 = (50 dot 20^3) / 12 approx 33 thin 333 thin "mm"^4 $

Essendo l'asta appoggiata-cernierata ($l_0 = L = 2000 "mm"$), applicando la formula di Eulero per $n = 1$ e $n = 2$ si ottengono:

$
  P_"cr,1" &= (pi^2 E I_z) / L^2 = (pi^2 dot 200 thin 000 dot 33 thin 333) / 2000^2 approx 16 thin 450 "N" \
  P_"cr,2" &= (2^2 pi^2 E I_z) / L^2 = (4 dot pi^2 dot 200 thin 000 dot 33 thin 333) / 2000^2 approx 65 thin 797 "N"
$

#fig-safe(
  include "../../figs/instabilita-elastica/materiale-c11-p1-04.typ",
  max-h: 3.6cm,
  caption: [Prima ($n = 1$) e seconda ($n = 2$) forma di inflessione per l'asta appoggiata-cernierata dell'esempio.],
)

=== Esempio: Dimensionamento di una trave incastrata compressa

Si vuole dimensionare la sezione di una trave incastrata a un estremo e libera all'altro, di lunghezza $L = 1 "m"$, compressa da un carico assiale $F = 23.5 "kN"$ e realizzata in acciaio S235JR ($E = 200 thin 000 "MPa"$, $R_"p0.2" = 235 "MPa"$), imponendo un coefficiente di sicurezza a cedimento duttile $s_S = 2$ e un coefficiente di sicurezza a instabilità elastica $s_"inst el" = 3$.

La verifica a snervamento ($sigma_"id" = F \/ A lt.eq R_"p0.2" \/ s_S$) fissa l'area minima della sezione:

$ A = F / (R_"p0.2" \/ s_S) = (23 thin 500) / (235 \/ 2) = 200 thin "mm"^2 $

La verifica a instabilità elastica ($F lt.eq P_"cr" \/ s_"inst el"$) richiede un carico critico minimo $P_"cr" = s_"inst el" F = 3 dot 23 thin 500 = 70 thin 500 "N"$. Per la trave incastrata-libera la lunghezza libera d'inflessione è $l_0 = 2 L = 2000 "mm"$, da cui segue il momento d'inerzia minimo necessario:

$ I_z = (P_"cr" l_0^2) / (pi^2 E) = (70 thin 500 dot 4 dot 1000^2) / (pi^2 dot 200 thin 000) approx 142 thin 863 thin "mm"^4 $

Per avere uguale resistenza all'inflessione in tutte le direzioni ($I_z = I_y$) e un elevato momento d'inerzia a parità di area contenuta, si sceglie una sezione quadrata cava di lato esterno $h$, spessore $t$ e lato interno $a = h - 2 t$. Imponendo simultaneamente i valori di $A$ e $I_z$ si ottiene il sistema:

$ cases(h^2 - a^2 = 200, (h^4 - a^4) / 12 = (h^2 - a^2) (h^2 + a^2) / 12 = 142 thin 863) $

Sostituendo la prima equazione nella seconda si ricava $h^2 + a^2 = (142 thin 863 dot 12) / 200 approx 8572 thin "mm"^2$, quindi $200 + 2 a^2 = 8572$, da cui:

$ a = sqrt((8572 - 200) / 2) approx 64.70 "mm" quad ==> quad h = sqrt(200 + 64.70^2) approx 66.23 "mm" $

Lo spessore teorico risulta $t = (h - a) \/ 2 = (66.23 - 64.70) \/ 2 = 0.765 "mm"$. Scegliendo la sezione commerciale quadrata cava $70 times 70 times 1 "mm"$ ($a = 68 "mm"$), entrambe le condizioni risultano verificate con margine:

$ A_"sez" = 276 thin "mm"^2 > 200 thin "mm"^2 quad , quad I_"sez" = 219 thin 052 thin "mm"^4 > 142 thin 863 thin "mm"^4 $
