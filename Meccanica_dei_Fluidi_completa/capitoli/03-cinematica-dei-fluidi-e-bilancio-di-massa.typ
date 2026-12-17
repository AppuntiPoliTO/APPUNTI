#import "../template.typ": *
#show: conf
#show figure: set text(size: 9pt)
= Cinematica dei fluidi e bilancio di massa

== Ipotesi del continuo e grandezze macroscopiche

Per studiare un fluido continuo trascurandone la natura corpuscolare, introduciamo la *scala macroscopica* $L$. Affinché l'ipotesi di continuo sia valida, il cammino libero medio delle molecole $l$ deve essere trascurabile rispetto a $L$:

#grid(
  columns: (0.95fr, 1.05fr),
  column-gutter: 1.3em,
  align: (left + horizon, center + horizon),
  [
    In condizioni ordinarie il cammino libero medio $l$ vale $6 dot 10^(-8) thin ["m"]$ nell'aria e $3 dot 10^(-10) thin ["m"]$ nell'acqua. Il rapporto tra $l$ e la scala macroscopica $L$ definisce il *numero di Knudsen*:
    $ "Kn" = l / L lt.double 1 $ <eq:knudsen>
    Sotto questa ipotesi di separazione di scale ha senso definire le grandezze macroscopiche del fluido.
  ],
  [
    #figure(include "../figs/03-cinematica-dei-fluidi-e-bilancio-di-massa/03-cinematica-dei-fluidi-e-bilancio-di-massa-fig01.typ")
  ]
)

Le grandezze macroscopiche si definiscono mediando le proprietà microscopiche delle molecole ($alpha$) su un volumetto di controllo $cal(V)$. La densità locale è il rapporto tra la massa totale delle molecole e il volume:

$ rho = m / cal(V) quad "dove" quad m = sum_alpha m_alpha $

Analogamente, la velocità macroscopica $arrow(u)$ è data dal rapporto tra la quantità di moto complessiva delle molecole e la massa totale:

$ arrow(u) = (sum_alpha m_alpha arrow(u)_alpha) / m $

== Particella fluida e approcci descrittivi

#domanda-esame(numero: 7)[Che cos'è una particella fluida?]

Sul presupposto dell'#ipotesi[ipotesi del continuo] (#ipotesi[$"Kn" = l / L << 1$], @eq:knudsen), definiamo la *particella fluida* come un volumetto elementare di dimensione caratteristica $d$ intermedia tra la scala molecolare e quella macroscopica ($l << d << L$). Poiché $d >> l$, essa racchiude un numero elevatissimo di molecole e consente di definire in modo regolare le grandezze medie locali ($rho = m / cal(V)$ e $arrow(u)$); poiché $d << L$, può essere trattata come un "punto materiale" macroscopico che trasla nel dominio con la velocità locale del fluido $arrow(u) equiv (dif arrow(x)) / (dif t)$. Il suo contorno è attraversato da scambi molecolari isotropi a bilancio netto nullo, sicché racchiude macroscopicamente sempre la stessa massa fluida.

Per rappresentare l'evoluzione dei campi fisici nel tempo si adottano due approcci complementari: l'*approccio lagrangiano* e l'*approccio euleriano*.

#domanda-esame(numero: 2)[Definire traiettorie e linee di corrente.]

=== Approccio lagrangiano

Nell'approccio lagrangiano si seguono le singole particelle lungo le loro *traiettorie*. La posizione di ciascuna particella è individuata dalla sua posizione iniziale $arrow(a)$ al tempo $t_0$:

$ arrow(x) = arrow(x)(arrow(a), t) $

Mantenendo fissa l'etichetta $arrow(a)$ della particella, la sua velocità e la sua accelerazione si ottengono derivando rispetto al tempo la legge oraria:

$ u_i = ( (partial x_i) / (partial t) )_arrow(a) , wide a_i = ( (partial^2 x_i) / (partial t^2) )_arrow(a) $

Questo metodo traccia le particelle dal punto di iniezione: è intuitivo e utile per lo studio del trasporto di inquinanti, ma risulta matematicamente complesso da gestire per un intero campo fluido tridimensionale.

=== Approccio euleriano

Nell'approccio euleriano si osserva ciò che accade in punti fissi dello spazio al variare del tempo. Le grandezze, come la velocità, sono funzioni della posizione spaziale $arrow(x)$ e del tempo $t$:

$ arrow(u) = arrow(u)(arrow(x), t) $

I due punti di vista sono legati dalla definizione cinematica della traiettoria, secondo cui la velocità della particella coincide con la velocità euleriana nel punto occupato all'istante $t$:

$ (dif arrow(x)) / (dif t) = arrow(u)(arrow(x), t) quad ("velocità euleriana locale") $

Integrando il campo di velocità euleriano è possibile ricostruire le traiettorie delle particelle.

Il campo euleriano può essere visualizzato tramite le *linee di corrente* (*streamlines*), definite come le curve che, in un fissato istante $t$, sono tangenti in ogni punto al vettore velocità $arrow(u)$. Esse si ottengono imponendo che lo spostamento elementare $dif arrow(x)$ lungo la curva sia parallelo alla velocità:

$ arrow(u) times dif arrow(x) = arrow(0) $

Sviluppando il prodotto vettoriale mediante il determinante formale nelle componenti $(u, v, w)$ e $(dif x, dif y, dif z)$, si ottiene:

$ op("det") mat(delim: "|", hat(i), hat(j), hat(k); u, v, w; dif x, dif y, dif z) = mat(delim: "|", v dif z - w dif y; -u dif z + w dif x; u dif y - v dif x) = mat(delim: "|", 0; 0; 0) $

Confrontando le due curve, in #ipotesi[moto stazionario] ($arrow(u)$ indipendente dal tempo) traiettorie e linee di corrente coincidono; in moto instazionario, in generale, differiscono.

== Derivata materiale (o sostanziale)

#domanda-esame(numero: 3)[Scrivere la derivata materiale di una generica grandezza scalare. Qual è l'interpretazione fisica di questa derivata?]

Per una particella in moto, la definizione di accelerazione differisce tra i due approcci:
- in ambito lagrangiano, l'accelerazione è la derivata temporale della velocità della singola particella: $a_i = ((dif u_i) / (dif t))_arrow(a)$;
- in ambito euleriano, le derivate parziali rispetto al tempo indicano la variazione in un punto _fisso_ dello spazio, senza seguire il fluido.

Per valutare come cambia una proprietà generica $phi = phi(arrow(x), t)$ seguendo il moto della particella fluida nel campo euleriano, si utilizza il differenziale totale lungo la traiettoria:

$ dif phi = (partial phi) / (partial t) dif t + (partial phi) / (partial x_i) dif x_i quad <==> quad dif phi = (partial phi) / (partial t) dif t + dif arrow(x) dot nabla phi $

Dividendo per l'intervallo di tempo $dif t$ e ricordando che per una particella in moto $(dif x_i) / (dif t) = u_i$, si ottiene la *derivata lagrangiana (o materiale)*, indicata con $D / (D t)$:

$ (D phi) / (D t) equiv (partial phi) / (partial t) + u_i (partial phi) / (partial x_i) quad <==> quad (D phi) / (D t) = (partial phi) / (partial t) + arrow(u) dot nabla phi $ <eq:derivata_materiale>

Il primo termine $(partial phi) / (partial t)$ è il *tasso locale* di variazione a punto fisso, mentre il secondo termine $arrow(u) dot nabla phi$ è il *tasso convettivo* indotto dal moto del fluido attraverso i gradienti spaziali. A seconda del comportamento del campo di velocità euleriano, si definisce il moto:
- *Moto vario (instazionario)*: $arrow(u) = arrow(u)(arrow(x), t)$.
- *Moto permanente (stazionario)*: $arrow(u) = arrow(u)(arrow(x))$, in cui le derivate parziali temporali sono nulle (per la velocità si annulla l'accelerazione locale $(partial arrow(u))/(partial t) = arrow(0)$, ma non quella convettiva $(arrow(u) dot nabla) arrow(u)$ se il campo non è uniforme spazialmente).
- *Moto uniforme*: $arrow(u) = "cost"$, in cui i gradienti spaziali sono nulli.

== Moti di taglio (shear flow)

I campi di velocità in cui si verifica una forte variazione del moto in direzione ortogonale rispetto alla direzione principale del flusso sono definiti *moti di taglio* (in inglese, _shear flow_). Questa configurazione cinematica è caratterizzata da un elevato gradiente di velocità perpendicolare allo spostamento macroscopico.

#figure(
  include "../figs/03-cinematica-dei-fluidi-e-bilancio-di-massa/03-cinematica-dei-fluidi-e-bilancio-di-massa-fig02.typ"
)

== Bilancio di massa

#domanda-esame(numero: 8)[Che cos'è un volume materiale di fluido?]

Per studiare i bilanci macroscopici consideriamo un dominio $cal(D)$ delimitato da una superficie chiusa $cal(S)$. Distinguiamo:
- *Volume di controllo:* un dominio fisso nello spazio, in cui la velocità della superficie è $arrow(u)_S (arrow(x), t) = arrow(0)$ e il fluido ne attraversa il contorno.
- *Dominio materiale (o volume materiale):* un dominio fluido $cal(D)(t)$ delimitato da una superficie chiusa $cal(S)(t)$ che si muove e si deforma in ogni punto seguendo esattamente le particelle fluide, per cui la velocità della frontiera coincide con quella locale del fluido, $arrow(u)_S (arrow(x), t) = arrow(u)(arrow(x), t)$. Esso racchiude nel tempo sempre la medesima porzione macroscopica di fluido ($M = integral_(cal(D)(t)) rho dif cal(V) = "cost"$), senza flusso convettivo attraverso $cal(S)(t)$, pur continuando a subire scambi molecolari isotropi a bilancio netto nullo.

#grid(
  columns: (1.25fr, 0.75fr),
  column-gutter: 1.3em,
  align: (left + horizon, center + horizon),
  [
    Data una grandezza integrale $Phi(t) = integral_(cal(D)) phi(arrow(x), t) dif cal(V)$, il *teorema del trasporto di Reynolds* esprime la sua derivata temporale come somma della variazione locale e del flusso attraverso il contorno:
    $ (dif Phi) / (dif t) = integral_(cal(D)(t)) (partial phi) / (partial t) dif cal(V) + integral_(cal(S)(t)) phi arrow(u)_S dot arrow(n) dif cal(S) $ <eq:reynolds_generale>
    Imponendo $arrow(u)_S = arrow(u)$, il teorema (che generalizza la regola di Leibniz ai volumi tridimensionali mobili) consente di applicare al continuo le leggi lagrangiane di conservazione della massa e della quantità di moto.
  ],
  [
    #figure(include "../figs/03-cinematica-dei-fluidi-e-bilancio-di-massa/03-cinematica-dei-fluidi-e-bilancio-di-massa-fig03.typ")
  ]
)

=== Equazione di continuità

#domanda-esame(numero: 10)[Applicare il teorema di Reynolds e il principio di conservazione della massa per ottenere l'equazione di bilancio di massa del mezzo fluido in forma integrale e differenziale. Come è detta tale equazione?]

Il teorema del trasporto di Reynolds, espresso dall'@eq:reynolds_generale, permette di tradurre la conservazione della massa in forma integrale e differenziale.

Applichiamo il teorema di Reynolds a un #ipotesi[dominio materiale] $cal(D)(t)$ ($arrow(u)_S = arrow(u)$), ponendo $phi = rho$ (densità), la cui grandezza integrale è la massa $M = integral_(cal(D)(t)) rho dif cal(V)$. Poiché il dominio materiale contiene sempre le stesse particelle fluide, la massa si conserva e la sua derivata temporale è nulla, fornendo la *forma integrale* del bilancio di massa:

$ (dif M) / (dif t) = integral_(cal(D)(t)) (partial rho) / (partial t) dif cal(V) + integral_(cal(S)(t)) rho arrow(u) dot arrow(n) dif cal(S) = 0 $

Applicando il teorema della divergenza di Gauss all'integrale di superficie, lo trasformiamo in un integrale esteso al volume $cal(D)$:

$ integral_cal(D) lr([ (partial rho) / (partial t) + nabla dot (rho arrow(u)) ]) dif cal(V) = 0 $

Poiché questa relazione deve valere per qualsiasi volume arbitrario $cal(D)$, l'integrando deve essere nullo ovunque, fornendo la *forma differenziale*, detta *equazione locale di continuità*:

$ (partial rho) / (partial t) + nabla dot (rho arrow(u)) = 0 quad <==> quad (partial rho) / (partial t) + (partial (rho u_j)) / (partial x_j) = 0 $ <eq:continuita>

Nel caso particolare di #ipotesi[fluido incomprimibile] (o a densità costante), tale bilancio si riduce a $nabla dot arrow(u) = 0$ (vedi @eq:incomprimibilita).

==== Divergenza del campo di velocità e compressibilità

#domanda-esame(numero: 11)[Mostrare il legame tra la divergenza del campo di velocità e la compressibilità delle particelle fluide.]

Sviluppando la divergenza del prodotto $rho u_j$ nell'@eq:continuita con la regola di derivazione del prodotto, si isolano i termini della derivata materiale della densità:

$ underbrace((partial rho) / (partial t) + u_j (partial rho) / (partial x_j), (D rho) / (D t)) + rho (partial u_j) / (partial x_j) = 0 $

Riconoscendo nei primi due addendi la derivata lagrangiana $(D rho) / (D t) = (partial rho) / (partial t) + arrow(u) dot nabla rho$ e dividendo per $rho$, l'equazione di continuità assume la forma lagrangiana:

$ 1 / rho (D rho) / (D t) = - (partial u_j) / (partial x_j) quad <==> quad 1 / rho (D rho) / (D t) = - nabla dot arrow(u) $ <eq:continuita_lagr>

Considerando una particella fluida di massa costante $m = rho cal(V)$, la conservazione $(D m) / (D t) = 0$ implica $(1 \/ rho) (D rho) / (D t) = - (1 \/ cal(V)) (D cal(V)) / (D t)$, da cui discende direttamente il significato cinematico della divergenza:

$ nabla dot arrow(u) = 1 / cal(V) (D cal(V)) / (D t) $

La divergenza $nabla dot arrow(u)$ misura quindi il tasso relativo di dilatazione volumetrica della particella fluida:
- se $rho$ aumenta lungo il moto ($(D rho) / (D t) > 0$), risulta $nabla dot arrow(u) < 0$ e la particella fluida si contrae;
- se $rho$ diminuisce ($(D rho) / (D t) < 0$), risulta $nabla dot arrow(u) > 0$ e la particella fluida si espande.

*Trasporto macroscopico (convettivo) e microscopico (diffusivo).* Il dominio materiale "imbriglia" le particelle fluide, ma non le singole molecole, che attraversano continuamente il contorno; poiché il moto termico molecolare è caotico e isotropo, i flussi opposti si elidono statisticamente lasciando un flusso di massa netto nullo. Si distinguono così il trasporto *diffusivo* (alla scala molecolare, es. diffusione di un soluto in fluido fermo) e il trasporto *convettivo* (alla scala macroscopica, legato al moto d'insieme delle particelle fluide).

Se il fluido è #ipotesi[incomprimibile], la densità della particella si conserva lungo il moto ($(D rho) / (D t) = 0$), il che porta alla *condizione di incomprimibilità*:

$ nabla dot arrow(u) = 0 $ <eq:incomprimibilita>

#nota-attenzione(titolo: "Attenzione — Incomprimibilità e densità costante")[La condizione di incomprimibilità (@eq:incomprimibilita) impone $(D rho) / (D t) = 0$ lungo la traiettoria di ciascuna particella, non necessariamente $rho = "cost"$ ovunque nello spazio (è valida anche per fluidi stratificati per salinità o temperatura). Inoltre, nel teorema di Reynolds (@eq:reynolds_generale) non vanno confusi il volume di controllo fisso ($arrow(u)_S = arrow(0)$) e il dominio materiale ($arrow(u)_S = arrow(u)$).]

L'approssimazione di incomprimibilità è fisicamente accettabile quando il numero di Mach del flusso è piccolo, tipicamente #ipotesi[$"Ma" equiv U / c < 0.3$]. A questi regimi, la velocità delle onde acustiche ($c approx 330 thin ["m"\/"s"]$ nell'aria) è molto maggiore rispetto alla velocità convettiva del fluido: poiché le variazioni di densità sono indotte dalle onde di compressione acustiche, tale divario di scala disaccoppia gli effetti acustici dal moto macroscopico.

=== Applicazione: conservazione della massa in un condotto 1D

#block(breakable: false)[
  #grid(
    columns: (1.05fr, 0.95fr),
    column-gutter: 1.1em,
    align: (left + horizon, center + horizon),
    [
      Un importante risultato si ottiene applicando il bilancio di massa a un condotto a geometria variabile in #ipotesi[regime stazionario]. Scegliamo un volume di controllo fisso $cal(D)$ delimitato dalle due sezioni d'ingresso e d'uscita ($S_1, S_2$) e dalle pareti laterali ($S_w$). Integrando l'@eq:incomprimibilita sul volume e applicando il teorema di Gauss con normale esterna $arrow(n)$, si ha:
      $ integral_cal(D) nabla dot arrow(u) dif cal(V) = 0 quad arrow.r.double quad integral_cal(S) arrow(u) dot arrow(n) dif cal(S) = 0 $
    ],
    [
      #figure(fit-box(include "../figs/03-cinematica-dei-fluidi-e-bilancio-di-massa/03-cinematica-dei-fluidi-e-bilancio-di-massa-fig04.typ"))
    ]
  )

  Scomponendo l'integrale chiuso sulla frontiera $cal(S)$ nei tre contributi relativi a $S_1$, $S_2$ e $S_w$:

  $ integral_(S_1) arrow(u) dot arrow(n)_1 dif S_1 + integral_(S_2) arrow(u) dot arrow(n)_2 dif S_2 + integral_(S_w) arrow(u) dot arrow(n)_w dif S_w = 0 $

  Poiché le pareti laterali sono impermeabili, il flusso normale attraverso $S_w$ è nullo ($arrow(u) dot arrow(n)_w = 0$). Sulle sezioni di ingresso e uscita assumiamo velocità uniformi e allineate con la normale.
]

Scegliendo la normale $arrow(n)$ uscente dal volume, sulla sezione di ingresso $S_1$ il versore $arrow(n)_1$ ha verso opposto alla velocità, perciò il flusso si esprime in funzione della velocità media sulla sezione $u_1$:

$ integral_(S_1) arrow(u) dot arrow(n)_1 dif S_1 = -u_1 S_1 quad "con" quad u_1 = - 1 / S_1 integral_(S_1) arrow(u) dot arrow(n)_1 dif S_1 $

Analogamente, sulla sezione di uscita il flusso vale $+u_2 S_2$. Sostituendo nel bilancio di superficie si ottiene la conservazione della *portata volumetrica* $Q_v$:

$ -u_1 S_1 + u_2 S_2 = 0 quad arrow.r.double quad u_1 S_1 = u_2 S_2 = Q_v quad ["m"^3 / "s"] $ <eq:portata_condotto_1d>

Moltiplicando tale risultato per la densità costante $rho$, si definisce la *portata in massa* $dot(m)$:

$ dot(m) = rho u_1 S_1 = rho u_2 S_2 = rho Q_v quad ["kg" / "s"] $

La portata volumetrica $Q_v = integral_S arrow(u) dot arrow(n) dif S$ è dunque costante in ogni sezione trasversale $S$ del condotto, dove la velocità media vale $u = Q_v / S$.