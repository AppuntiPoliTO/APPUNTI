#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Funzioni radiali

=== Definizione e caratterizzazione

Le *funzioni radiali* costituiscono una classe frequente nelle applicazioni e particolarmente semplice da studiare, perché ogni proprietà bidimensionale si riconduce a una funzione di una *sola variabile reale*. L'intera trattazione si estende senza modifiche a $RR^3$ e a $RR^n$.

*Definizione.* Una funzione $f: RR^2 -> RR$ si dice *radiale* se il valore $f(P)$ dipende #ipotesi[soltanto dalla distanza euclidea] di $P = (x, y)$ dall'origine $(0, 0)$. Se $(x_1, y_1)$ e $(x_2, y_2)$ hanno la stessa distanza dall'origine, risulta $f(x_1, y_1) = f(x_2, y_2)$: $f$ assume valore costante su ogni circonferenza centrata in $(0, 0)$.

*Caratterizzazione in una variabile.* In simboli, $f$ è radiale se e solo se esiste una funzione *profilo* $g: [0, +oo) -> RR$ tale che:

$ f(P) = g(|P|), quad "ossia" quad f(x, y) = g(sqrt(x^2 + y^2)) $

dove $|P| = sqrt(x^2 + y^2)$ è la distanza di $P$ da $(0, 0)$. Una funzione si riconosce come radiale quando $x$ e $y$ compaiono nell'espressione esclusivamente nella somma di quadrati $x^2 + y^2$.

- *Esempio 1.* $f(x, y) = sin sqrt(x^2 + y^2)$ è radiale su $RR^2$, con profilo $g(R) = sin R$.
- *Esempio 2.* $f(x, y) = e^(sqrt(x^2 + y^2)) / sqrt(x^2 + y^2)$ è radiale sul dominio $D = RR^2 without {(0, 0)}$, poiché dipende solo da $|P|$.
- *Esempio 3.* $f(x, y) = 1 / (x^2 + y^2 + 1)$ è radiale su tutto $RR^2$, con $g(R) = 1 / (R^2 + 1)$.

*Controesempio.* La funzione $f(x, y) = x sqrt(x^2 + y^2)$ _non_ è radiale perché compare il fattore isolato $x$: i punti $(1, 0)$ e $(0, 1)$ distano entrambi $1$ dall'origine, ma $f(1, 0) = 1 != 0 = f(0, 1)$.

=== Curve di livello e grafico

La *simmetria radiale* rispetto all'origine determina sia le curve di livello nel piano sia la forma tridimensionale del grafico.

*Curve di livello.* Le curve di livello di $f(x, y) = g(sqrt(x^2 + y^2))$ sono sempre *circonferenze concentriche* centrate nell'origine (eventualmente degenerate in $(0, 0)$). Infatti $f(x, y) = c$ diventa $g(sqrt(x^2 + y^2)) = c$; invertendo localmente $g$ si ottiene $x^2 + y^2 = (g^(-1)(c))^2$, circonferenza di centro $(0, 0)$.

*Esempio.* Per $f(x, y) = cos sqrt(x^2 + y^2)$, il livello $f(x, y) = 1$ è formato dall'origine ($r = 0$) e dalle circonferenze $r = 2 k pi$ ($k >= 1$); a raggio $pi / 2$ si ha quota $0$, a raggio $pi$ quota $-1$, e in generale $x^2 + y^2 = (arccos c)^2$.

*Grafico nello spazio.* Il grafico di una funzione radiale $z = f(x, y)$ è sempre una *superficie di rotazione* attorno all'asse $z$ (invariante per rotazioni attorno a $z$). Ruotando $(x, y)$ attorno all'origine, $|P|$ non cambia e quindi la quota $z = f(x, y)$ resta costante lungo ogni parallelo orizzontale.

- *Campana regolare:* $f(x, y) = 1 / (x^2 + y^2 + 1)$ raggiunge il massimo $1$ sull'asse $z$ e decresce simmetricamente verso $0$ al crescere di $r = sqrt(x^2 + y^2)$.
- *Singolarità nell'origine:* $f(x, y) = 1 / sqrt(x^2 + y^2)$ ($D = RR^2 without {(0, 0)}$) diverge a $+oo$ avvicinandosi all'asse $z$, formando un imbuto simmetrico attorno a $z$.

=== Problema inverso: superfici di rotazione

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Impostazione.* Assegnata nel piano $y z$ una funzione *profilo* $z = h(y)$ definita per #ipotesi[$y >= 0$], si vuole determinare l'equazione cartesiana $z = f(x, y)$ della *superficie di rotazione* generata ruotando il grafico di $h$ attorno all'asse $z$.
  ],
  [
    #img-flag("appunti_an2-c1-p5-06", pagina: 5, src: "page_4_image_5.jpg", kind: "diagram", desc: "Assi 3D (x, y, z) con il grafico profilo z = h(y) nel semipiano x = 0, y >= 0 (piano yz) e freccia di rotazione attorno all'asse z che genera la superficie z = f(x, y)")
  ],
)

*Derivazione.* L'incognita $f$ si ricava imponendo due condizioni:

+ *Invarianza per rotazione:* essendo il grafico invariante attorno all'asse $z$, $f$ è *radiale*, quindi $f(x, y) = g(sqrt(x^2 + y^2))$ per un'opportuna $g: [0, +oo) -> RR$.
+ *Sezione sul semipiano $x = 0, y >= 0$:* tagliando il grafico con $x = 0$ per $y >= 0$ si deve ritrovare $h$, cioè $f(0, y) = h(y)$:

$ g(sqrt(0^2 + y^2)) = h(y) ==> g(|y|) = h(y) ==> g(y) = h(y) quad (y >= 0) $

La funzione generatrice $g$ coincide quindi con $h$: l'equazione della *superficie di rotazione* si ottiene con la *sostituzione radiale* $y |-> sqrt(x^2 + y^2)$:

$ z = f(x, y) = h(sqrt(x^2 + y^2)) $

- *Esempio 1.* Ruotando attorno all'asse $z$ il profilo $z = h(y) = (y + 1) / (y^2 + 1)$ ($y >= 0$), si ottiene $z = (sqrt(x^2 + y^2) + 1) / (x^2 + y^2 + 1)$, con massimo $1$ sull'asse $z$ e decadimento a $0$ all'infinito.
- *Esempio 2.* Ruotando $z = h(y) = |log y|$ ($y > 0$) attorno all'asse $z$, si ottiene $z = |log sqrt(x^2 + y^2)|$, nulla sulla circonferenza unitaria $x^2 + y^2 = 1$ e divergente sia nell'origine sia all'infinito.

=== Gradiente e direzione di massima crescita

*Gradiente della norma.* Per #ipotesi[$P = (x, y) != (0, 0)$], la norma $|P| = sqrt(x^2 + y^2)$ è differenziabile e le sue derivate parziali valgono:

$ partial / (partial x) |P| = (2x) / (2 sqrt(x^2 + y^2)) = x / sqrt(x^2 + y^2), quad partial / (partial y) |P| = y / sqrt(x^2 + y^2) $

Raccogliendo $1 / (|P|)$ nel gradiente si ottiene l'espressione vettoriale (analoga a $(|x|)' = x / (|x|)$ in una variabile):

$ nabla |P| = (x / (|P|), y / (|P|)) = 1 / (|P|) (x, y) = P / (|P|) quad (P != 0) $

*Gradiente di una funzione radiale.* Sia $f(P) = g(|P|)$ con $g$ derivabile e $P != 0$. Per la regola della funzione composta:

$ nabla f(P) = g'(|P|) nabla |P| = underbrace(g'(|P|), "fattore scalare") dot underbrace(P / (|P|), "versore radiale") $

*Direzione radiale e massima crescita.* Il vettore $P / (|P|)$ è il *versore radiale* diretto dall'origine verso $P$. Il gradiente $nabla f(P)$ giace dunque sempre lungo la semiretta per $P$: punta verso l'esterno se $g'(|P|) > 0$ e verso l'origine se $g'(|P|) < 0$. Poiché il gradiente indica la direzione di *massima crescita*, una funzione radiale cresce (o decresce) più rapidamente proprio lungo i *raggi uscenti dall'origine*.
