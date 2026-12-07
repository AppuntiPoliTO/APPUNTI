#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Restrizioni, topologia e limiti

=== Restrizioni di funzioni

Data $f: D subset.eq RR^2 -> RR$, *restringere* $f$ significa valutarla su un sottoinsieme del dominio (tipicamente una curva o una retta). L'operazione riduce il numero di variabili per studiare l'andamento del grafico, i limiti o le derivate.

#v(0.8em)

*Restrizione a rette coordinate.* Fissando $x = x_0$, si valuta $f(x_0, y)$ sui punti $(x_0, y)$: $x_0$ è costante e $f$ diventa funzione della sola variabile $y$. Il suo grafico è la curva $(x_0, y, f(x_0, y))$ giacente sul grafico di $f$. Analogamente, fissando $y = y_0$ si ottiene $f(x, y_0)$, funzione della sola $x$ con grafico $(x, y_0, f(x, y_0))$ sulla stessa superficie.

#v(1em)

*Interpretazione geometrica per sezioni.* Restringere $f$ alla retta $x = x_0$ oppure $y = y_0$ equivale nello spazio tridimensionale a sezionare la superficie grafico $z = f(x, y)$ con il piano verticale $x = x_0$ oppure $y = y_0$. La curva di intersezione ottenuta coincide esattamente con il grafico della funzione ristretta.

#v(0.8em)

*Esempio di restrizioni.* Si consideri $f(x, y) = frac(x^2 y, x^2 + y^2)$ con dominio $D = RR^2 without {(0, 0)}$:
- sulla retta $x = 1$: $f(1, y) = frac(y, 1 + y^2)$ (funzione della sola $y$);
- sulla retta $y = 1$: $f(x, 1) = frac(x^2, x^2 + 1)$ (funzione della sola $x$);
- sulla bisettrice $y = x$ ($x != 0$): $f(x, x) = frac(x^3, 2 x^2) = x / 2$ (andamento lineare lungo il primo e terzo quadrante).

=== Limiti e continuità

L'estensione di limiti e continuità a più variabili mantiene la stessa struttura formale del caso unidimensionale, sostituendo gli intervalli con una nozione metrica di *distanza* e di *intorno*.

==== Distanza e intorni

- *In $RR$:* la distanza di $x$ dall'origine è $|x|$ e la distanza tra $x$ e $y$ è $|x - y|$.
- *In $RR^2$:* per $P = (x, y)$, la distanza dall'origine è il *modulo* (o *norma*) $|P| = norm(P) = sqrt(x^2 + y^2)$, per il teorema di Pitagora. Dati $P = (x, y)$ e $P_0 = (x_0, y_0)$, la distanza vale $|P - P_0| = sqrt((x - x_0)^2 + (y - y_0)^2)$.
- *In $RR^3$:* per $P = (x, y, z)$ e $P_0 = (x_0, y_0, z_0)$ si aggiungono le terze coordinate: $|P| = sqrt(x^2 + y^2 + z^2)$ e $|P - P_0| = sqrt((x - x_0)^2 + (y - y_0)^2 + (z - z_0)^2)$.

Le notazioni restano coerenti tra dimensioni: per un punto $P = (x, 0)$ sull'asse $x$ in $RR^2$, si ritrova $|P| = sqrt(x^2) = |x|$.

#v(0.8em)

*Intorno di raggio $r$.* Dati $P_0 in RR^2$ e $r > 0$, l'*intorno* (o palla aperta, dall'inglese *ball*) di centro $P_0$ e raggio $r$ è:

$ B_r(P_0) = {P in RR^2 | |P - P_0| < r} $

In coordinate diventa $(x - x_0)^2 + (y - y_0)^2 < r^2$: è il *disco aperto* centrato in $P_0$, privo della circonferenza di bordo per la disuguaglianza stretta.

#v(0.8em)

In $RR^3$, $B_r(P_0) = {P in RR^3 | |P - P_0| < r}$ individua la *sfera piena* aperta $(x - x_0)^2 + (y - y_0)^2 + (z - z_0)^2 < r^2$ (superficie sferica esclusa). In $RR$, la stessa definizione restituisce l'intervallo aperto $B_r(x_0) = (x_0 - r, x_0 + r)$.

==== Punti interni, insiemi aperti e chiusi

*Punto interno.* Sia $D subset.eq RR^2$. Un punto $P_0 in D$ si dice *interno* a $D$ se #ipotesi[esiste $r > 0$ tale che $B_r(P_0) subset.eq D$]: attorno a $P_0$ è possibile centrare almeno un disco interamente contenuto in $D$.

#v(1em)

*Esempio di punto interno.* Nel quadrato $D = {(x, y) in RR^2 | |x| <= 1, |y| <= 1}$, il punto $P_0 = (3/4, 1/2)$ è interno: dista $1/4$ dal lato destro, quindi il disco $B_(1/8)(P_0)$ è tutto contenuto in $D$. Più in generale, sono interni tutti i punti con $|x| < 1$ e $|y| < 1$.

#v(1em)

*Punto non interno sul lato.* Nel medesimo quadrato $D$, il punto $P_0 = (1, 1/2) in D$ non è interno. Per qualsiasi raggio $r > 0$, la porzione destra del disco $B_r(P_0)$ esce dal quadrato, quindi non esiste alcun intorno contenuto in $D$.

#v(0.8em)

- *Insieme aperto:* $D subset.eq RR^2$ si dice *aperto* se #ipotesi[tutti i suoi punti sono interni] a $D$. Gli intorni $B_r(P_0)$ sono sempre aperti grazie alla disuguaglianza stretta; così pure $D_1 = {(x, y) in RR^2 | |x| < 1, |y| < 1}$ perché privo dei lati.
- *Insieme chiuso:* $D subset.eq RR^2$ si dice *chiuso* se il suo complementare $RR^2 without D$ è aperto (equivalentemente, #ipotesi[contiene il proprio bordo], $partial D subset.eq D$). Ad esempio, $RR^2 without D_1 = {(x, y) in RR^2 | |x| >= 1 " oppure " |y| >= 1}$ è chiuso.

#v(0.8em)

*Insiemi né aperti né chiusi.* Apertura e chiusura non esauriscono tutti gli insiemi. Il quadrato ${(x, y) in RR^2 | |x| <= 1, |y| < 1}$ include i lati verticali ma esclude quelli orizzontali: non è aperto (i punti sui lati verticali non sono interni) e non è chiuso (il complementare contiene i lati orizzontali, che non gli sono interni).

==== Punti di frontiera e bordo

*Punto di frontiera e bordo.* Dato $D subset.eq RR^2$, un punto $P_0 in RR^2$ si dice *di frontiera* per $D$ se non è interno né a $D$ né al complementare $RR^2 without D$. L'insieme dei punti di frontiera è la *frontiera* (o *bordo*) di $D$, denotata con $partial D$ (stesso simbolo della derivata parziale).

#v(0.8em)

- *Appartenenza al dominio:* un punto di frontiera può appartenere a $D$ oppure no. I due quadrati $D = {|x| <= 1, |y| <= 1}$ e $D_1 = {|x| < 1, |y| < 1}$ condividono lo stesso bordo (i quattro lati, $partial D = partial D_1$), ma vale $partial D subset.eq D$ mentre $partial D_1 inter D_1 = emptyset$.
- *Caratterizzazione dei chiusi:* $D$ è chiuso se e solo se contiene il proprio bordo ($partial D subset.eq D$). Tutte le definizioni topologiche date in $RR^2$ valgono in modo identico in $RR^3$ e $RR^n$ sostituendo il disco con la sfera piena.

==== Definizione di limite in due variabili

Siano $D subset.eq RR^2$, $f: D -> RR$ e #ipotesi[$P_0 in D union partial D$]. Si dice che $lim_(P -> P_0) f(P) = ell in RR$ (scritto anche $lim_((x, y) -> (x_0, y_0)) f(x, y) = ell$) se:

$ forall epsilon > 0, quad exists delta > 0 : quad P in D " e " 0 < |P - P_0| <= delta => |f(P) - ell| < epsilon $

La condizione #ipotesi[$0 < |P - P_0|$ esclude $P = P_0$] (il valore nel punto non interviene). In coordinate $P = (x, y)$ e $P_0 = (x_0, y_0)$, la definizione si esplicita come:

$ 0 < sqrt((x - x_0)^2 + (y - y_0)^2) <= delta => |f(x, y) - ell| <= epsilon $

Poiché la definizione differisce dal caso unidimensionale solo per la nozione di distanza, valgono tutte le proprietà già note dei limiti (unicità, permanenza del segno, algebra dei limiti). Il calcolo diretto risulta però più complesso.

==== Verifica ed esempi di non esistenza

*Verifica tramite maggiorazione.* Mostriamo che $lim_((x, y) -> (0, 0)) frac(2 x^2 y, x^2 + y^2) = 0$, dove $D = RR^2 without {(0, 0)}$ e $(0, 0) in partial D$. Sfruttando la disuguaglianza $x^2 <= x^2 + y^2$, si maggiora il modulo della funzione con una quantità proporzionale alla distanza dall'origine:

$ abs(frac(2 x^2 y, x^2 + y^2)) = frac(2 x^2 |y|, x^2 + y^2) <= frac(2 (x^2 + y^2) |y|, x^2 + y^2) = 2 |y| <= 2 sqrt(x^2 + y^2) $

Fissato $epsilon > 0$, scegliendo $delta = epsilon / 2$ si ottiene che $0 < sqrt(x^2 + y^2) <= delta$ implica $|f(x, y) - 0| <= 2 delta = epsilon$.

*Non esistenza tramite restrizioni.* Consideriamo $f(x, y) = frac(x y, x^2 + y^2)$ su $D = RR^2 without {(0, 0)}$:
- *Asse $x$ ($y = 0$):* $f(x, 0) = 0$ per ogni $x != 0$; se il limite esiste, deve valere $0$.
- *Bisettrice $y = x$:* $f(x, x) = frac(x^2, 2 x^2) = 1 / 2$ per ogni $x != 0$; se il limite esiste, deve valere $1 / 2$.

Per l'unicità del limite, $lim_((x, y) -> (0, 0)) f(x, y)$ *non esiste*.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Infinite direzioni di avvicinamento.* In $RR$ il punto $x$ può tendere a $x_0$ solo da destra o da sinistra. Nel piano $RR^2$ esistono infinite traiettorie verso $P_0$ (rette, curve o spirali): affinché il limite esista, $f(P)$ deve tendere al medesimo valore lungo qualsiasi percorso.
  ],
  [
    #img-flag("appunti_an2-c1-p2-13", pagina: 11, src: "page_10_image_9.jpg", kind: "diagram", desc: "Schema nel piano (x, y) di RR^2 con il punto P_0 = (x_0, y_0) e un punto P = (x, y) che tende a P_0 lungo infinite traiettorie possibili (rette, curve e spirali) con frecce dirette verso P_0")
  ],
)

#v(1em)

*Comportamento sulle rette per l'origine.* Restringendo $f(x, y) = frac(x y, x^2 + y^2)$ alla retta generica $y = m x$ ($x != 0$) si trova:

$ f(x, m x) = frac(m x^2, x^2 + m^2 x^2) = frac(m, 1 + m^2) $

La funzione è costante su ciascuna retta per l'origine, ma assume valori diversi al variare di $m$, confermando che il limite in $(0, 0)$ non esiste.
