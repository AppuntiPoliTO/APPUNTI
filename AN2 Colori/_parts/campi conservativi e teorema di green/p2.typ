#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Insiemi semplicemente connessi e Teorema di Green

=== Condizione sufficiente di conservatività

==== Controesempio: campo irrotazionale non conservativo

Ogni campo conservativo di classe $C^1$ è irrotazionale, ma il viceversa non vale in generale: esistono campi irrotazionali che non ammettono potenziale.

Si consideri il campo $F: RR^2 without {(0, 0)} -> RR^2$ definito da:

$ F(x, y) = (- y / (x^2 + y^2), quad x / (x^2 + y^2)) $

Il campo è di classe $C^infinity$ sul suo dominio ed è *irrotazionale*, poiché le derivate parziali incrociate coincidono in ogni punto diverso dall'origine:

$ (partial F_2) / (partial x) = (y^2 - x^2) / (x^2 + y^2)^2 = (partial F_1) / (partial y) => "rot" F = 0 $

Tuttavia, parametrizzando la circonferenza unitaria $gamma(t) = (cos t, sin t)$ per $t in [0, 2 pi]$ (centrata nell'origine e percorsa in verso antiorario), la circuitazione risulta non nulla:

$ integral.cont_gamma F dot dif ell = integral_0^(2 pi) (-sin t, cos t) dot (-sin t, cos t) dif t = integral_0^(2 pi) (sin^2 t + cos^2 t) dif t = 2 pi != 0 $

Poiché un campo conservativo ha circuitazione nulla lungo qualsiasi curva chiusa, $F$ *non è conservativo*. Per invertire la condizione necessaria occorre quindi aggiungere un'ipotesi topologica sul dominio di definizione.

==== Insiemi semplicemente connessi in $RR^2$ e $RR^3$

Sia $A subset.eq RR^n$ ($n = 2, 3$) un insieme aperto e connesso. Si dice che $A$ è *semplicemente connesso* se ogni curva chiusa contenuta in $A$ può essere deformata in modo continuo fino a ridursi a un singolo punto senza mai uscire da $A$.

Intuitivamente, una curva chiusa si comporta come un elastico chiuso immerso in $A$: lo si può stirare e contrarre liberamente, ma non lo si può spezzare né far passare attraverso punti esterni ad $A$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Casi nel piano ($RR^2$).* Tutto il piano $RR^2$, un rettangolo e in generale ogni *insieme convesso* (tale cioè che il segmento tra due suoi punti qualsiasi sia interamente contenuto nell'insieme) sono semplicemente connessi: ogni elastico interno può essere contratto a un punto restando nel dominio.
  ],
  [#img-flag("appunti_an2-c6-p2-01", pagina: 2, src: "page_1_image_11.jpg", kind: "diagram", desc: "Schema nel piano (x, y) di un insieme rettangolare aperto e connesso A in R^2: una curva chiusa contenuta in A viene deformata in modo continuo attraverso stadi intermedi fino a contrarsi a un singolo punto senza mai uscire da A")],
)

#v(0.8em)

Al contrario, $RR^2 without {"cerchio"}$ e $RR^2 without {(0, 0)}$ *non* sono semplicemente connessi: una curva chiusa che avvolge il buco (o il punto mancante nell'origine) non può contrarsi a un punto senza attraversarlo. Vale quindi la regola pratica bidimensionale: un aperto connesso di $RR^2$ è semplicemente connesso se e solo se *non ha buchi* (nemmeno di un singolo punto).

#v(0.8em)

*Casi nello spazio ($RR^3$).* Tutto $RR^3$ e i sottoinsiemi convessi (come un parallelepipedo) sono semplicemente connessi. Anche $RR^3 without {(0, 0, 0)}$ e $RR^3 without {"sfera"}$ *restano semplicemente connessi*: sfruttando la terza dimensione, qualsiasi curva chiusa può essere traslata oltre il punto o la sfera mancante e poi contratta a un punto.

#v(0.8em)

Per perdere la connessione semplice in $RR^3$ occorre rimuovere ostacoli che agganciano i lacci chiusi, come in $RR^3 without {"retta"}$ o in $RR^3 without gamma$ (dove $gamma$ è una circonferenza): una curva che si allaccia alla retta infinita o all'anello $gamma$ non può essere sfilata né contratta a un punto senza intersecarli.

==== Teorema della condizione sufficiente e schema decisionale

*Teorema (Condizione sufficiente di conservatività).* Sia $F: Omega -> RR^3$ (o $RR^2$) un campo vettoriale #ipotesi[di classe $C^1$] su un #ipotesi[aperto connesso $Omega$]. Se $Omega$ è #ipotesi[semplicemente connesso], allora:

$ F " irrotazionale" => F " conservativo" $

*Osservazione critica.* Il teorema esprime una condizione *solo sufficiente*. Se $F$ è irrotazionale ma $Omega$ *non* è semplicemente connesso, il teorema non si applica: $F$ può comunque risultare conservativo oppure no.

#v(0.6em)

*Esempio su dominio non semplicemente connesso.* Il campo $F: RR^2 without {(0, 0)} -> RR^2$ dato da

$ F(x, y) = (x / sqrt(x^2 + y^2), quad y / sqrt(x^2 + y^2)) $

è irrotazionale ($"rot" F = 0$) su un dominio con un buco nell'origine. La condizione sufficiente non permette di concludere, ma il campo è comunque *conservativo* perché ammette il potenziale esplicito $U(x, y) = sqrt(x^2 + y^2)$ (si verifica immediatamente che $nabla U = F$).

#v(0.8em)

*Procedura operativa per gli esercizi.* Dato $F in C^1(Omega)$ con $Omega$ connesso:
1. Si controlla se $Omega = "dom" F$ è semplicemente connesso. Se *no*, il test sufficiente non decide ("non so": occorre cercare direttamente un potenziale o una circuitazione non nulla, fermo restando che se $"rot" F != 0$ il campo non è conservativo per la condizione necessaria).
2. Se *sì*, si calcola $"rot" F$: se $"rot" F = 0$ il campo è *conservativo*, altrimenti *non è conservativo*.

=== Teorema di Green nel piano

Tutti i risultati di questa sezione valgono *esclusivamente in dimensione due* ($RR^2$).

==== Curve di Jordan, regioni di Jordan e orientamento

*Curva di Jordan.* Si chiama *curva di Jordan* ogni curva $gamma: [a, b] -> RR^2$ chiusa ($gamma(a) = gamma(b)$) e *semplice* (iniettiva sull'interno dell'intervallo, cioè priva di autointersezioni).

*Regione di Jordan.* Un sottoinsieme $D subset.eq RR^2$ è una *regione di Jordan* se il suo bordo $partial D$ è l'unione di un numero finito di curve di Jordan. Sono regioni di Jordan sia i domini delimitati da una sola curva semplice chiusa sia i domini con un numero finito di buchi delimitati da curve semplici chiuse.

*Controesempi.* Non sono regioni di Jordan un dominio a forma di "otto", il cui bordo presenta un'autointersezione (non è semplice), né un cerchio privato del suo centro: il punto isolato appartiene a $partial D$ ma, pensato come curva costante, non è una curva semplice.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Orientamento positivo del bordo.* Una regione di Jordan $D$ ha il bordo $partial D$ *orientato positivamente* se un osservatore che percorre ciascuna curva del bordo vede la regione $D$ sempre *alla propria sinistra*.
    - Se $partial D$ è una sola curva, l'orientamento positivo è il verso *antiorario*.
    - In presenza di buchi, la curva esterna si percorre in verso *antiorario*, mentre i bordi dei buchi interni vanno percorsi in verso *orario*.
  ],
  [#img-flag("appunti_an2-c6-p2-15", pagina: 9, src: "page_8_image_6.jpg", kind: "diagram", desc: "Regione di Jordan D nel piano (x, y) con buchi interni e bordo dD orientato positivamente: frecce in verso antiorario lungo la curva chiusa esterna e frecce in verso orario lungo i bordi dei buchi interni, in modo che la regione ombreggiata D resti sempre alla sinistra del verso di percorrenza")],
)

==== Enunciato del Teorema di Green e forma vettoriale

*Teorema di Green.* Sia $D subset.eq RR^2$ una #ipotesi[regione di Jordan] con bordo $partial D$ #ipotesi[regolare a tratti e orientato positivamente], e sia $F: D -> RR^2$, $F = (F_1, F_2)$, un campo #ipotesi[di classe $C^1$ su $D$]. Allora vale l'identità:

$ integral.cont_(partial D) F dot dif ell = integral_D ((partial F_2) / (partial x) - (partial F_1) / (partial y)) dif x dif y $

#v(0.8em)

Il teorema uguaglia un *integrale curvilineo di seconda specie* (lavoro/circuitazione lungo $partial D$) a un *integrale doppio* su $D$. Sebbene valga in entrambe le direzioni, nella pratica si usa soprattutto da sinistra a destra: quando $partial D$ è composto da più archi (ad esempio i quattro lati $gamma_1, gamma_2, gamma_3, gamma_4$ di un rettangolo), il calcolo di un unico integrale doppio su $D$ è molto più rapido rispetto a parametrizzare separatamente ogni tratto del bordo.

#v(0.8em)

*Rotore in $RR^2$ e scrittura compatta.* Per definire il rotore di un campo piano $F(x, y) = (F_1(x, y), F_2(x, y))$, lo si pensa immerso in $RR^3$ come $F(x, y, z) = (F_1(x, y), F_2(x, y), 0)$. Poiché $F_1$ e $F_2$ non dipendono da $z$, il determinante formale si riduce alla sola componente lungo $arrow(k)$:

$ "rot" F = det mat(delim: "|", arrow(i), arrow(j), arrow(k); partial_x, partial_y, partial_z; F_1, F_2, 0) = (0, 0, (partial F_2) / (partial x) - (partial F_1) / (partial y)) = ((partial F_2) / (partial x) - (partial F_1) / (partial y)) arrow(k) $

Il rotore di un campo bidimensionale è quindi sempre ortogonale al piano $(x, y)$. Poiché $"rot" F dot arrow(k) = (partial F_2)/(partial x) - (partial F_1)/(partial y)$, il Teorema di Green assume la forma vettoriale equivalente:

$ integral.cont_(partial D) F dot dif ell = integral_D "rot" F dot arrow(k) dif x dif y $

==== Circuitazione di campi irrotazionali attorno all'origine

Sia $F: RR^2 without {(0, 0)} -> RR^2$ un campo di classe $C^1$ e irrotazionale ($"rot" F = 0$), non necessariamente conservativo. Prese due curve chiuse semplici $gamma_1$ e $gamma_2$ che circondano l'origine ed entrambe orientate in verso antiorario, le rispettive circuitazioni coincidono:

$ integral.cont_(gamma_1) F dot dif ell = integral.cont_(gamma_2) F dot dif ell $

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Dimostrazione tramite Green.* Sia $D$ la regione anulare compresa tra la curva interna $gamma_1$ e quella esterna $gamma_2$, così che l'origine resti esterna a $D$ e $F$ risulti di classe $C^1$ su $D$. Indicando con $overline(gamma)_1$ la curva $gamma_1$ percorsa in verso opposto (orario), il bordo $partial D = overline(gamma)_1 union gamma_2$ è orientato positivamente (la regione $D$ rimane sempre a sinistra).
  ],
  [#img-flag("appunti_an2-c6-p2-19", pagina: 13, src: "page_12_image_10.jpg", kind: "diagram", desc: "Schema della dimostrazione nel piano (x, y): regione anulare D compresa tra la curva chiusa semplice interna gamma_1 e quella esterna gamma_2, con l'origine (0, 0) evidenziata come punto escluso esterno a D; il bordo dD = overline(gamma)_1 union gamma_2 è orientato positivamente con gamma_2 in verso antiorario e overline(gamma)_1 (gamma_1 percorsa in verso opposto) in verso orario, lasciando D sempre alla sinistra")],
)

#v(0.8em)

Applicando il Teorema di Green su $D$ e sfruttando l'ipotesi $"rot" F = 0$ si ottiene:

$ integral.cont_(partial D) F dot dif ell = integral_D "rot" F dot arrow(k) dif x dif y = 0 $

Spezzando l'integrale sui due bordi e ricordando che invertire il verso di percorrenza cambia segno al lavoro:

$ integral.cont_(overline(gamma)_1) F dot dif ell + integral.cont_(gamma_2) F dot dif ell = 0 => - integral.cont_(gamma_1) F dot dif ell + integral.cont_(gamma_2) F dot dif ell = 0 => integral.cont_(gamma_1) F dot dif ell = integral.cont_(gamma_2) F dot dif ell $

La circuitazione di un campo irrotazionale su $RR^2 without {(0, 0)}$ lungo curve semplici che avvolgono l'origine non dipende quindi dalla forma della curva (vale $0$ se il campo è conservativo, altrimenti una stessa costante non nulla per tutte le curve antiorarie). Nei calcoli è pertanto lecito sostituire una curva chiusa complessa $gamma$ con una circonferenza $overline(gamma)$ centrata nell'origine e orientata nello stesso verso.

#nota-attenzione(titolo: [Trappola d'esame — Domini con buchi e buco in $RR^3$])[
  - In $RR^2 without {(0,0)}$ un campo irrotazionale può avere circuitazione non nulla attorno all'origine, ma *zero* su ogni curva chiusa che non racchiude l'origine (o su un dominio connesso che la esclude, es. $x > 0, y > 0$, dove il campo diventa conservativo!).
  - In $RR^3 without {(0,0,0)}$ l'insieme è ancora *semplicemente connesso*: $F$ irrotazionale in $RR^3 without {P}$ è comunque *conservativo*!
  - Se $partial D$ è percorso in senso *orario* in Green, ricorda il *segno meno* davanti all'integrale doppio.
]

#ponte[Il Teorema di Green è la versione bidimensionale del *Teorema di Stokes* (Cap. 7): lì l'integrale doppio su $D$ diventerà il flusso del rotore attraverso una superficie curva $Sigma subset.eq RR^3$.]
