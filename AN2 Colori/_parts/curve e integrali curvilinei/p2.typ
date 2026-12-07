#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Integrali curvilinei di prima e seconda specie

=== Integrali curvilinei di prima specie

Richiamata la nozione di curva parametrica $gamma: [a, b] -> RR^3$ e la formula della lunghezza $"Lungh"(gamma) = integral_a^b abs(gamma'(t)) dif t$, si estende il calcolo integrale alle funzioni scalari valutate lungo il sostegno di una curva.

==== Motivazioni fisiche e geometriche

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Area di una superficie cilindrica.* Sia $gamma$ una curva piana nel piano $x y$ e $f: RR^2 -> RR$ una funzione continua non negativa. Restringendo $f$ ai punti del sostegno di $gamma$ si ottiene una parete verticale curva avente per base il sostegno di $gamma$ e altezza $f(gamma(t))$ in ogni punto: l'integrale curvilineo ne misura l'area.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c5-p2-01.typ") /* figura appunti_an2-c5-p2-01, pagina 1: Sistema di assi 3D x, y, z: nel piano xy è tracciato il sostegno della curva piana gamma ( */
  ],
)

#v(0.6em)

*2. Massa di un filo non omogeneo.* Se il sostegno di una curva $gamma: [a, b] -> RR^3$ modella un filo metallico nello spazio e $f(x, y, z)$ ne esprime la *densità lineare di massa* variabile da punto a punto, integrando $f$ lungo $gamma$ si ricostruisce la *massa totale* del filo.

==== Definizione e formula di calcolo

Siano $gamma: [a, b] -> RR^3$ una curva #ipotesi[regolare] e $f: RR^3 -> RR$ una funzione #ipotesi[continua]. Si definisce *integrale curvilineo di $f$ lungo $gamma$* (o *integrale curvilineo di prima specie*) l'integrale definito in una variabile:

$ integral_gamma f(x, y, z) dif s = integral_a^b f(gamma(t)) abs(gamma'(t)) dif t $

Il dominio di integrazione $gamma$ e il differenziale d'arco $dif s$ distinguono questo oggetto da un integrale triplo, nonostante $f$ dipenda da tre coordinate. Esplicitando le componenti $gamma(t) = (x(t), y(t), z(t))$ si ottiene la formula operativa:

$ integral_gamma f(x, y, z) dif s = integral_a^b f(x(t), y(t), z(t)) sqrt((x'(t))^2 + (y'(t))^2 + (z'(t))^2) dif t $

*Caso piano ($RR^2$).* Per una curva piana $gamma: [a, b] -> RR^2$ e una funzione $f: RR^2 -> RR$, la formula si riduce omettendo la terza componente:

$ integral_gamma f(x, y) dif s = integral_a^b f(x(t), y(t)) sqrt((x'(t))^2 + (y'(t))^2) dif t $

*Osservazione ($f equiv 1$).* Integrando la funzione costante $f(x, y, z) = 1$, il fattore scalare scompare e si riottiene esattamente la lunghezza del sostegno di $gamma$:

$ integral_gamma 1 dif s = integral_a^b abs(gamma'(t)) dif t = "Lungh"(gamma) $

==== Esempio su curva regolare in $RR^3$

Si calcoli $integral_gamma (x^2 y) / z dif s$ lungo la curva $gamma: [1, 2] -> RR^3$ definita da $gamma(t) = (3t, 3t^2, 2t^3)$.

*1. Valutazione di $f$ e di $abs(gamma'(t))$.* Sostituendo le componenti $x(t) = 3t$, $y(t) = 3t^2$, $z(t) = 2t^3$ nella funzione integranda e derivando $gamma(t)$ rispetto a $t$ si ricava:

$ f(gamma(t)) = ((3t)^2 dot 3t^2) / (2t^3) = (27 t^4) / (2 t^3) = 27 / 2 t, quad gamma'(t) = (3, 6t, 6t^2) $

La norma euclidea del vettore tangente si semplifica riconoscendo un quadrato perfetto positivo su $[1, 2]$:

$ abs(gamma'(t)) = sqrt(9 + 36 t^2 + 36 t^4) = sqrt((3 + 6 t^2)^2) = 3 + 6 t^2 $

*2. Calcolo dell'integrale.* Inserendo i due fattori nella formula di definizione ci si riconduce all'integrale di un polinomio in $t$:

$ integral_gamma (x^2 y) / z dif s &= integral_1^2 (27 / 2 t) (3 + 6 t^2) dif t = 81 integral_1^2 (1 / 2 t + t^3) dif t \
&= 81 [t^2 / 4 + t^4 / 4]_1^2 = 81 (1 + 4 - 1 / 4 - 1 / 4) = 729 / 2 $

==== Curve regolari a tratti ed esempio sul semicerchio

Quando $gamma$ è soltanto *regolare a tratti* (come il bordo di un poligono, dotato di spigoli ai vertici), si suddivide il sostegno in archi regolari $gamma_1, dots, gamma_k$ e si applica l'*additività* dell'integrale. Ad esempio, sul bordo di un triangolo formato dai tre lati regolari $gamma_1, gamma_2, gamma_3$:

$ integral_gamma f dif s = integral_(gamma_1) f dif s + integral_(gamma_2) f dif s + integral_(gamma_3) f dif s $

#v(0.8em)

*Esempio.* Si calcoli $integral_gamma x^2 y dif s$, dove $gamma$ è il bordo del semicerchio superiore di centro $(0, 0)$ e raggio $2$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Scomposizione del bordo.* A causa dei due spigoli in $(-2, 0)$ e $(2, 0)$, la curva $gamma$ non è globalmente regolare. Si spezza il contorno nella semicirconferenza superiore $gamma_1$ e nel segmento $gamma_2 = [-2, 2]$ lungo l'asse $x$:

    $ integral_gamma x^2 y dif s = integral_(gamma_1) x^2 y dif s + integral_(gamma_2) x^2 y dif s $
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c5-p2-03.typ") /* figura appunti_an2-c5-p2-03, pagina 6: Piano cartesiano xy con il bordo del semicerchio superiore di centro (0, 0) e raggio 2 (y  */
  ],
)

#v(0.8em)

*2. Contributo della semicirconferenza $gamma_1$.* Parametrizzando l'arco con $gamma_1: [0, pi] -> RR^2$, $gamma_1(t) = (2 cos t, 2 sin t)$, il vettore tangente è $gamma_1'(t) = (-2 sin t, 2 cos t)$ con norma costante $abs(gamma_1'(t)) = 2$. Lungo $gamma_1$ si ha $f(gamma_1(t)) = 4 cos^2 t dot 2 sin t = 8 cos^2 t sin t$, quindi:

$ integral_(gamma_1) x^2 y dif s = integral_0^pi 8 cos^2 t sin t dot 2 dif t = 16 [- (cos^3 t) / 3]_0^pi = 16 (1 / 3 + 1 / 3) = 32 / 3 $

*3. Contributo del segmento $gamma_2$ e totale.* Parametrizzando il segmento sull'asse $x$ con $gamma_2: [-2, 2] -> RR^2$, $gamma_2(t) = (t, 0)$, la coordinata $y$ è identicamente nulla. Ne segue $f(gamma_2(t)) = t^2 dot 0 = 0$ e dunque $integral_(gamma_2) x^2 y dif s = 0$, per cui il risultato complessivo vale $integral_gamma x^2 y dif s = 32 / 3$.

=== Integrali curvilinei di seconda specie

Gli *integrali curvilinei di seconda specie* estendono l'integrazione lungo curve ai *campi vettoriali*.

==== Definizione e formula operativa

Siano $gamma: [a, b] -> RR^3$ una curva regolare e $F: RR^3 -> RR^3$, $F(x, y, z) = (F_1, F_2, F_3)$, un *campo vettoriale continuo*. Poiché la regolarità garantisce $gamma'(t) != arrow(0)$ per ogni $t$, resta definito in ogni punto il *versore tangente* normalizzato:

$ tau(t) = (gamma'(t)) / abs(gamma'(t)) $

#v(0.8em)

Si definisce *integrale curvilineo di seconda specie* (o *integrale di $F$ lungo $gamma$*) l'integrale di prima specie della funzione scalare ottenuta dal prodotto scalare $F dot tau$:

$ integral_gamma F dot dif ell = integral_gamma (F dot tau) dif s $

Sostituendo $tau(t) = gamma'(t) / abs(gamma'(t))$ nella definizione di prima specie, la norma $abs(gamma'(t))$ si elide e si ottiene la formula operativa:

$ integral_gamma F dot dif ell = integral_a^b (F(gamma(t)) dot (gamma'(t)) / abs(gamma'(t))) abs(gamma'(t)) dif t = integral_a^b F(gamma(t)) dot gamma'(t) dif t $

Esplicitando le tre componenti del campo $F$ e del vettore derivato $gamma'(t) = (x'(t), y'(t), z'(t))$:

$ integral_gamma F dot dif ell = integral_a^b [F_1(x(t), y(t), z(t)) x'(t) + F_2(x(t), y(t), z(t)) y'(t) + F_3(x(t), y(t), z(t)) z'(t)] dif t $

*Attenzione alla notazione.* In molti testi d'esame ed eserciziari del Politecnico di Torino l'integrale $integral_gamma F dot dif ell$ compare scritto come $integral_gamma F dot dif P$ (mentre in ambito fisico si usano anche $dif arrow(r)$ o $dif arrow(s)$). Si tratta di simboli equivalenti per lo stesso integrale di seconda specie.

==== Esempio di calcolo

Si calcoli $integral_gamma F dot dif ell$ per il campo $F: RR^3 -> RR^3$ definito da $F(x, y, z) = (e^x, x + y, y + z)$ lungo la curva $gamma: [0, 1] -> RR^3$, $gamma(t) = (t, t^2, t^3)$.

*1. Valutazione del prodotto scalare.* Calcolando $F$ lungo $gamma(t)$ e derivando la parametrizzazione si ha:

$ F(gamma(t)) = (e^t, t + t^2, t^2 + t^3), quad gamma'(t) = (1, 2t, 3t^2) $

Il prodotto scalare tra i due vettori produce la funzione scalare integranda:

$ F(gamma(t)) dot gamma'(t) = (e^t, t + t^2, t^2 + t^3) dot (1, 2t, 3t^2) = e^t + 2 t^2 + 2 t^3 + 3 t^4 + 3 t^5 $

*2. Integrazione su $[0, 1]$.* Applicando la formula operativa si ottiene:

$ integral_gamma F dot dif ell &= integral_0^1 (e^t + 2 t^2 + 2 t^3 + 3 t^4 + 3 t^5) dif t \
&= [e^t + 2 / 3 t^3 + 1 / 2 t^4 + 3 / 5 t^5 + 1 / 2 t^6]_0^1 = e + 2 / 3 + 1 / 2 + 3 / 5 + 1 / 2 - 1 = e + 19 / 15 $

==== Significato fisico: lavoro di una forza e circuitazione

L'integrale di seconda specie generalizza il concetto fisico di *lavoro* compiuto da una forza lungo una traiettoria arbitraria.

- *Forza costante e parallela allo spostamento.* Se una forza costante $F$ agisce nella stessa direzione di uno spostamento rettilineo $S$, il lavoro vale $L = abs(F) abs(S)$.

- *Forza costante non parallela allo spostamento.* Se $F$ rimane costante in modulo e direzione ma forma un angolo $theta$ con lo spostamento rettilineo $S$, solo la componente parallela a $S$ compie lavoro:

  $ L = F dot S = abs(F) abs(S) cos theta $

  In particolare, una forza ortogonale allo spostamento ($theta = pi / 2$) compie lavoro nullo ($L = 0$).

- *Caso generale: campo variabile lungo una curva.* Quando la forza $F$ cambia modulo e direzione da punto a punto (campo vettoriale) e il moto avviene lungo una traiettoria curva $gamma$, non è più possibile applicare un unico prodotto scalare globale.

#v(0.8em)

*Costruzione dell'integrale come limite del lavoro.* Si suddivide $[a, b]$ in intervallini piccoli $[t_n, t_(n+1)]$. Su ciascun archetto lo spostamento è approssimato dalla corda $S_n approx gamma(t_(n+1)) - gamma(t_n) approx gamma'(t_n)(t_(n+1) - t_n)$ e la forza è quasi costante pari a $F(gamma(t_n))$, sicché il lavoro elementare vale:

$ L_n approx F(gamma(t_n)) dot gamma'(t_n) (t_(n+1) - t_n) $

Sommando i contributi su tutti gli archetti e passando al limite per $n -> oo$ con ampiezza $t_(n+1) - t_n -> 0$, la somma di Riemann converge esattamente all'integrale curvilineo di seconda specie:

$ L = lim_(n -> oo) sum_n F(gamma(t_n)) dot gamma'(t_n) (t_(n+1) - t_n) = integral_a^b F(gamma(t)) dot gamma'(t) dif t = integral_gamma F dot dif ell $

Negli esercizi, la richiesta di *calcolare il lavoro compiuto da $F$ lungo $gamma$* equivale quindi al calcolo di $integral_gamma F dot dif ell$.

#v(0.8em)

*Circuitazione.* Se la curva $gamma$ è *chiusa* ($gamma(a) = gamma(b)$), l'integrale di seconda specie prende il nome di *circuitazione di $F$ lungo $gamma$* e viene spesso indicato con un cerchio sul simbolo di integrale:

$ integral.cont_gamma F dot dif ell $

=== Dipendenza dalla parametrizzazione

Siano $gamma_1: [a, b] -> RR^3$ e $gamma_2: [alpha, beta] -> RR^3$ due curve regolari aventi lo *stesso sostegno*, ossia due parametrizzazioni diverse del medesimo percorso geometrico.

*1. Integrale di prima specie.* L'integrale di una funzione scalare è *invariante* rispetto al cambio di parametrizzazione: dipende esclusivamente dal sostegno e non dalla legge oraria né dal verso di percorrenza.

$ integral_(gamma_1) f dif s = integral_(gamma_2) f dif s $

*2. Integrale di seconda specie.* L'integrale di un campo vettoriale dipende invece dall'*orientazione* con cui viene percorso il sostegno:

- *Stesso verso di percorrenza.* Se $gamma_1$ e $gamma_2$ percorrono il sostegno dallo stesso punto iniziale allo stesso punto finale ($gamma_1(a) = gamma_2(alpha)$ e $gamma_1(b) = gamma_2(beta)$), il valore dell'integrale resta invariato:

  $ integral_(gamma_1) F dot dif ell = integral_(gamma_2) F dot dif ell $

- *Verso opposto.* Se $gamma_1$ e $gamma_2$ percorrono il sostegno in direzioni opposte, l'integrale cambia segno (coerentemente con il fatto che invertire il moto inverte il lavoro della forza):

  $ integral_(gamma_1) F dot dif ell = - integral_(gamma_2) F dot dif ell $

*Specifica del verso negli esercizi.* Nel calcolo di $integral_gamma F dot dif ell$ il *verso di percorrenza* (ad esempio *antiorario* oppure *orario*) deve sempre essere specificato nel testo: senza questa indicazione il risultato rimane definito solo a meno del segno.

#nota-esame(titolo: "Confronto rapido — Prima specie vs Seconda specie")[
  - *1ª specie ($integral_gamma f dif s$):* integra $f(gamma(t)) abs(gamma'(t)) dif t$ (*con* la norma); *non* dipende dall'orientamento.
  - *2ª specie ($integral_gamma F dot dif ell = integral_gamma F dot dif P$):* integra $F(gamma(t)) dot gamma'(t) dif t$ (*senza* norma, $|gamma'|$ si semplifica); *cambia segno* invertendo il verso!
]
