#import "../../figs/_helpers.typ": fig-safe, img-flag

== Funzioni radiali

=== Definizione e caratterizzazione

Le *funzioni radiali* costituiscono una classe frequente nelle applicazioni e particolarmente semplice da studiare, perché ogni proprietà bidimensionale si riconduce a una funzione di una sola variabile reale. L'intera trattazione si estende senza modifiche a $RR^3$ e a $RR^n$.

*Definizione.* Una funzione $f: RR^2 -> RR$ si dice *radiale* se il valore $f(P)$ dipende soltanto dalla distanza euclidea di $P = (x, y)$ dall'origine $(0, 0)$. Se $(x_1, y_1)$ e $(x_2, y_2)$ hanno la stessa distanza dall'origine, risulta $f(x_1, y_1) = f(x_2, y_2)$: $f$ assume lo stesso valore su ogni circonferenza centrata in $(0, 0)$.

*Caratterizzazione in una variabile.* In simboli, $f$ è radiale se e solo se esiste una funzione $g: [0, +oo) -> RR$ tale che:

$ f(P) = g(|P|), quad "ossia" quad f(x, y) = g(sqrt(x^2 + y^2)) $

dove $|P| = sqrt(x^2 + y^2)$ indica la distanza di $P$ da $(0, 0)$. Una funzione si riconosce come radiale quando $x$ e $y$ compaiono nell'espressione analitica esclusivamente nella somma di quadrati $x^2 + y^2$.

- *Esempio 1.* $f(x, y) = sin sqrt(x^2 + y^2)$ è radiale su $RR^2$, con profilo unidimensionale $g(R) = sin R$.
- *Esempio 2.* $f(x, y) = e^(sqrt(x^2 + y^2)) / sqrt(x^2 + y^2)$ è radiale sul proprio dominio $D = RR^2 without {(0, 0)}$, poiché dipende solo da $|P|$.
- *Esempio 3.* $f(x, y) = 1 / (x^2 + y^2 + 1)$ è radiale su tutto $RR^2$, con $g(R) = 1 / (R^2 + 1)$.

*Controesempio.* La funzione $f(x, y) = x sqrt(x^2 + y^2)$ *non* è radiale perché compare anche il fattore isolato $x$. I punti $(1, 0)$ e $(0, 1)$ distano entrambi $1$ dall'origine, ma $f(1, 0) = 1 != 0 = f(0, 1)$.

=== Curve di livello e grafico

La simmetria rispetto all'origine fissa sia la geometria delle curve di livello nel piano sia la forma tridimensionale del grafico.

*Curve di livello.* Le curve di livello di $f(x, y) = g(sqrt(x^2 + y^2))$ sono sempre *circonferenze concentriche* centrate nell'origine (eventualmente degenerate nel punto $(0, 0)$). Infatti l'equazione $f(x, y) = c$ ($c in RR$) diventa $g(sqrt(x^2 + y^2)) = c$; invertendo localmente $g$ si ottiene $x^2 + y^2 = (g^(-1)(c))^2$, equazione di una circonferenza di centro $(0, 0)$.

*Esempio.* Per $f(x, y) = cos sqrt(x^2 + y^2)$, il livello $f(x, y) = 1$ è formato dall'origine ($r = 0$) e dalle circonferenze $r = 2 k pi$ ($k >= 1$); a raggio $pi / 2$ si ha quota $0$, a raggio $pi$ quota $-1$, e in generale $x^2 + y^2 = (arccos c)^2$.

*Grafico nello spazio.* Il grafico di una funzione radiale $z = f(x, y)$ è sempre una *superficie di rotazione* attorno all'asse $z$, ossia invariante per rotazioni attorno all'asse $z$. Ruotando un punto $(x, y)$ attorno all'origine la sua distanza $|P|$ non varia, quindi la quota $z = f(x, y)$ resta costante lungo l'intero parallelo orizzontale.

*Esempio (campana regolare).* La funzione $f(x, y) = 1 / (x^2 + y^2 + 1)$ raggiunge il massimo $1$ sull'asse $z$ e decresce simmetricamente verso $0$ al crescere di $r = sqrt(x^2 + y^2)$. Ogni sezione orizzontale è una circonferenza centrata sull'asse $z$.

*Esempio (singolarità nell'origine).* La funzione $f(x, y) = 1 / sqrt(x^2 + y^2)$ è definita su $RR^2 without {(0, 0)}$ e diverge a $+oo$ avvicinandosi all'asse $z$. Su ogni circonferenza del piano $x y$ la quota rimane uguale, formando una superficie a imbuto simmetrica rispetto all'asse $z$.

=== Problema inverso: superfici di rotazione

#v(0.5em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Impostazione.* Assegnata nel piano $y z$ una funzione $z = h(y)$ definita per $y >= 0$, si vuole determinare l'equazione cartesiana $z = f(x, y)$ della superficie generata dalla rotazione del grafico di $h$ attorno all'asse $z$.
  ],
  [
    #img-flag("appunti_an2-c1-p5-06", pagina: 5, src: "page_4_image_5.jpg", kind: "diagram", desc: "Assi 3D (x, y, z) con il grafico profilo z = h(y) nel semipiano x = 0, y >= 0 (piano yz) e freccia di rotazione attorno all'asse z che genera la superficie z = f(x, y)")
  ],
)

#v(1em)

*Derivazione.* L'incognita $f$ si determina imponendo due condizioni:

+ *Invarianza per rotazione:* poiché il grafico di $f$ è una superficie di rotazione attorno all'asse $z$, $f$ deve essere radiale, quindi $f(x, y) = g(sqrt(x^2 + y^2))$ per un'opportuna $g: [0, +oo) -> RR$.
+ *Sezione sul semipiano $x = 0, y >= 0$:* tagliando il grafico di $f$ con il piano $x = 0$ dalla parte $y >= 0$ si deve ritrovare la curva di partenza, cioè $f(0, y) = h(y)$ per $y >= 0$. Sostituendo nella forma radiale:

$ g(sqrt(0^2 + y^2)) = h(y) ==> g(sqrt(y^2)) = h(y) ==> g(|y|) = h(y) $

Poiché $y >= 0$, vale $|y| = y$ e dunque $g(y) = h(y)$. La funzione generatrice $g$ coincide con $h$: l'equazione della superficie di rotazione si ricava immediatamente tramite la sostituzione $y |-> sqrt(x^2 + y^2)$:

$ z = f(x, y) = h(sqrt(x^2 + y^2)) $

*Esempio 1.* Ruotando attorno all'asse $z$ il profilo $z = h(y) = (y + 1) / (y^2 + 1)$ ($y >= 0$), la sostituzione $y |-> sqrt(x^2 + y^2)$ produce:

$ z = (sqrt(x^2 + y^2) + 1) / (x^2 + y^2 + 1) $

La superficie vale $1$ sull'asse $z$ e decade a $0$ per $sqrt(x^2 + y^2) -> +oo$.

*Esempio 2.* Ruotando il grafico di $z = h(y) = |log y|$ ($y > 0$) attorno all'asse $z$, si ottiene la superficie:

$ z = |log sqrt(x^2 + y^2)| $

La quota si annulla sulla circonferenza unitaria $x^2 + y^2 = 1$ e diverge sia verso l'origine sia all'infinito. Per $x = 0$ e $y > 0$ si ritrova $z = |log sqrt(y^2)| = |log y|$.

=== Gradiente e direzione di massima crescita

*Gradiente della norma.* Per $P = (x, y) != (0, 0)$, la norma $|P| = sqrt(x^2 + y^2)$ è differenziabile e le sue derivate parziali valgono:

$ partial / (partial x) |P| = (2x) / (2 sqrt(x^2 + y^2)) = x / sqrt(x^2 + y^2), quad partial / (partial y) |P| = y / sqrt(x^2 + y^2) $

Raccogliendo $1 / |P|$ nel vettore gradiente si ottiene l'espressione compatta, analoga a $(|x|)' = x / |x|$ in una variabile:

$ nabla |P| = (x / |P|, y / |P|) = 1 / |P| (x, y) = P / |P| quad (P != 0) $

*Gradiente di una funzione radiale.* Sia $f(P) = g(|P|)$ con $g$ derivabile e $P != 0$. Derivando come funzione composta si ricava:

$ nabla f(P) = g'(|P|) nabla |P| = underbrace(g'(|P|), "fattore scalare") dot underbrace(P / |P|, "versore radiale") $

*Direzione radiale.* Il vettore $P / |P|$ è un versore diretto lungo la semiretta dall'origine verso $P$. Il gradiente $nabla f(P)$ giace quindi sempre sulla retta radiale per $P$: punta verso l'esterno se $g'(|P|) > 0$ e verso l'origine se $g'(|P|) < 0$.

*Massima crescita.* Poiché il gradiente indica la direzione in cui $f$ aumenta più rapidamente, una funzione radiale cresce (o decresce) al massimo tasso lungo i raggi uscenti dall'origine.

