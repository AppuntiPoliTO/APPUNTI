#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Chiusura delle equazioni mediate e ipotesi di Boussinesq

Riprendiamo le equazioni di Navier-Stokes mediate alla Reynolds (RANS) per un fluido newtoniano incomprimibile a densità costante:

$
rho ( (partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) ) = - (partial overline(p)) / (partial x_i) + partial / (partial x_j) (overline(tau)_(i j) - rho overline(u'_i u'_j))
$

dove il tensore degli sforzi viscosi medi è dato da:

$
overline(tau)_(i j) = 2 mu overline(D)_(i j) = mu ( (partial overline(u)_i) / (partial x_j) + (partial overline(u)_j) / (partial x_i) )
$

Come visto, il sistema formato dalle $3$ equazioni della quantità di moto e dall'equazione di continuità mediata contiene $10$ incognite: le $3$ componenti della velocità media $overline(u)_i$, la pressione media $overline(p)$ e le $6$ componenti indipendenti del tensore simmetrico degli sforzi di Reynolds $-rho overline(u'_i u'_j)$. Risolvere il *problema della chiusura* significa introdurre relazioni costitutive aggiuntive che esprimano le $6$ correlazioni turbolente in funzione delle sole grandezze medie, riconducendo il sistema a $4$ equazioni in $4$ incognite.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Dal punto di vista fisico, gli sforzi di Reynolds rappresentano flussi turbolenti di quantità di moto dovuti al moto erratico delle particelle fluide. Questo comportamento richiama per analogia il moto disordinato delle molecole responsabile degli sforzi viscosi: in entrambi i casi elementi in moto caotico scambiano quantità di moto tra regioni adiacenti del fluido. Tuttavia, mentre la diffusione molecolare avviene alla scala microscopica, il trasporto turbolento si manifesta su scala macroscopica ed è di natura puramente _convettiva_, non diffusiva.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p3-01.typ") /* figura meccanica_dei_fluidi-c10-p3-01: 1. Scopo: illustrare l'analogia e la differenza di scala tra il trasporto diffusivo moleco */
  ],
)

Nonostante la diversa natura fisica dei due meccanismi, l'*ipotesi di Boussinesq* applica al flusso turbolento di quantità di moto lo stesso schema costitutivo del tensore viscoso newtoniano. Si assume cioè che il tensore degli sforzi di Reynolds sia proporzionale al tensore velocità di deformazione del campo medio $overline(D)_(i j)$:

$
-rho overline(u'_i u'_j) = 2 mu_t overline(D)_(i j) = mu_t ( (partial overline(u)_i) / (partial x_j) + (partial overline(u)_j) / (partial x_i) )
$

dove il fattore di proporzionalità $mu_t$ è la *viscosità turbolenta* (o *viscosità dinamica turbolenta*), spesso denominata anche *coefficiente di diffusione turbolenta*. Con questa relazione le $6$ componenti incognite del tensore degli sforzi di Reynolds vengono espresse in funzione dei gradienti del campo medio $overline(u)_i$, già presenti tra le incognite del problema, introducendo in prima approssimazione una sola nuova grandezza scalare $mu_t$. Dividendo per la densità $rho$ si definisce la *viscosità cinematica turbolenta*:

$
nu_t = mu_t / rho
$

#nota[
  *Natura fisica della viscosità turbolenta.* La denominazione «coefficiente di diffusione turbolenta» è un ossimoro concettuale, poiché accosta la turbolenza (fenomeno macroscopico e convettivo) alla diffusione (fenomeno microscopico e molecolare). A differenza della viscosità molecolare $mu$, che è una _proprietà del fluido_ legata alle interazioni chimico-fisiche tra le molecole, la viscosità turbolenta $mu_t$ non è una proprietà del fluido bensì una _proprietà del campo di moto_: al variare della geometria o delle condizioni del flusso cambia anche il valore di $mu_t$.
]

== Ordine di grandezza della viscosità turbolenta

Da un punto di vista dimensionale, la viscosità cinematica turbolenta $nu_t$ ha le stesse dimensioni della viscosità cinematica molecolare $nu$:

$
[nu_t] = L^2 / T = (L / T) dot L
$

ovvero metri quadrati al secondo ($"m"^2 \/ "s"$), e può pertanto essere sempre interpretata come il prodotto di una scala di velocità per una scala di lunghezza. Nel caso della viscosità molecolare $nu$, la velocità caratteristica è la velocità di agitazione termica delle molecole $v_m$ e la lunghezza caratteristica è il cammino libero medio $l_m$: pur essendo $v_m$ elevata, $l_m$ è così piccolo che in aria risulta $nu tilde.op 10^(-5) "m"^2 \/ "s"$.

Per la viscosità cinematica turbolenta $nu_t$ si identificano analogamente due scale macroscopiche:
- una scala di velocità data dall'intensità caratteristica delle fluttuazioni di velocità $u'$ (o dalla deviazione standard $sigma_u$);
- una scala di lunghezza $l_t$ data dalla dimensione caratteristica dei vortici di più grande scala presenti nel campo di moto, che costituiscono le strutture responsabili del trasporto di quantità di moto tra regioni diverse del fluido.

Si ottiene quindi la stima dimensionale:

$
nu_t tilde.op u' dot l_t
$

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Per valutare l'ordine di grandezza di $nu_t$, consideriamo il caso di riferimento di un flusso in laboratorio attorno a un cilindro di diametro $D = 0.1 "m"$ investito da una corrente uniforme con velocità media $U_(oo) = 1 "m"\/"s"$ in aria ($nu tilde.op 10^(-5) "m"^2 \/ "s"$). Il numero di Reynolds del flusso è $"Re" = (U_(oo) D) \/ nu tilde.op 10^4$, un valore moderato rispetto ai regimi applicativi tipici ($10^5 - 10^6$). Nella scia a valle del cilindro i vortici di grande scala hanno dimensione imposta dal diametro del corpo ($l_t tilde.op D$) e spostano trasversalmente le particelle fluide con velocità fluttuante $u'$.
  ],
  [
    #fig-safe(include "../../figs/meccanica_dei_fluidi-c10-p3-02.typ") /* figura meccanica_dei_fluidi-c10-p3-02: 1. Scopo: mostrare la stima delle scale caratteristiche $u'$ e $l_t tilde.op D$ per la vis */
  ],
)

Sperimentalmente le fluttuazioni di velocità in una scia turbolenta hanno intensità inferiore di circa un ordine di grandezza rispetto alla velocità media, ossia $u' tilde.op 0.1 U_(oo) = 0.1 "m"\/"s"$. Assumendo $l_t tilde.op D = 0.1 "m"$, la viscosità cinematica turbolenta vale:

$
nu_t tilde.op u' dot l_t tilde.op 0.1 dot 0.1 = 10^(-2) "m"^2 \/ "s"
$

Confrontando questo valore con la viscosità cinematica molecolare dell'aria ($nu tilde.op 10^(-5) "m"^2 \/ "s"$), si ricava:

$
nu_t / nu tilde.op 10^(-2) / 10^(-5) = 10^3
$

Già a un numero di Reynolds moderato ($"Re" tilde.op 10^4$), la viscosità turbolenta supera di almeno tre ordini di grandezza quella molecolare. Poiché la viscosità quantifica l'efficienza del trasporto di quantità di moto, ciò mostra che la turbolenza trasporta quantità di moto, massa e calore con un'efficienza enormemente superiore rispetto alla diffusione molecolare. È questo il motivo per cui mescolare lo zucchero nel caffè con un cucchiaino (generando vortici che aumentano il coefficiente di trasporto di un fattore $10^3$) riduce il tempo di omogeneizzazione da circa un'ora ($3600 "s"$) a pochi secondi, e per cui nei reattori chimici si impiegano agitatori meccanici che producono scie turbolente interagenti.

== Equazioni RANS chiuse e indipendenza dal numero di Reynolds

Sostituiamo ora la chiusura di Boussinesq $-rho overline(u'_i u'_j) = 2 mu_t overline(D)_(i j)$ nell'equazione mediata della quantità di moto:

$
rho ( (partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) ) = - (partial overline(p)) / (partial x_i) + partial / (partial x_j) (2 mu overline(D)_(i j)) + partial / (partial x_j) (2 mu_t overline(D)_(i j))
$

I due termini sotto il segno di divergenza a secondo membro sono formalmente identici e possono essere raccolti in un unico termine:

$
rho ( (partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) ) = - (partial overline(p)) / (partial x_i) + partial / (partial x_j) [ 2 (mu + mu_t) overline(D)_(i j) ]
$

Dividendo entrambi i membri per la densità costante $rho$ ed esprimendo le viscosità in forma cinematica, otteniamo:

$
(partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) = - 1 / rho (partial overline(p)) / (partial x_i) + partial / (partial x_j) [ 2 (nu + nu_t) overline(D)_(i j) ]
$

Poiché nel pieno moto turbolento $nu tilde.op 10^(-5) "m"^2 \/ "s"$ rappresenta al più una correzione dell'uno per mille ($10^(-3)$) rispetto a $nu_t tilde.op 10^(-2) "m"^2 \/ "s"$, la viscosità molecolare risulta trascurabile rispetto a quella turbolenta ($nu + nu_t approx nu_t$) e l'equazione per il campo medio si riduce a:

$
(partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) = - 1 / rho (partial overline(p)) / (partial x_i) + partial / (partial x_j) (2 nu_t overline(D)_(i j))
$

_Nota: l'eliminazione di $nu$ è pienamente giustificata nelle regioni di turbolenza libera, come la scia; in prossimità delle pareti solide, all'interno dello strato limite, gli effetti della viscosità molecolare tornano invece a essere essenziali._

Consideriamo in prima approssimazione il caso molto particolare in cui $nu_t$ sia uniforme nello spazio ($nu_t = "cost"$). Portando $nu_t$ fuori dalla derivata ed esplicitando $2 overline(D)_(i j)$, l'ultimo termine diventa:

$
partial / (partial x_j) (2 nu_t overline(D)_(i j)) = nu_t partial / (partial x_j) ( (partial overline(u)_i) / (partial x_j) + (partial overline(u)_j) / (partial x_i) ) = nu_t (partial^2 overline(u)_i) / (partial x_j^2) + nu_t partial / (partial x_i) underbrace(( (partial overline(u)_j) / (partial x_j) ), = 0)
$

avendo invertito l'ordine di derivazione per il teorema di Schwarz e applicato l'equazione di continuità mediata $(partial overline(u)_j) \/ (partial x_j) = 0$. L'equazione del moto medio assume così la stessa identica forma matematica delle equazioni di Navier-Stokes laminari, con $nu_t$ al posto di $nu$:

$
(partial overline(u)_i) / (partial t) + partial / (partial x_j) (overline(u)_i overline(u)_j) = - 1 / rho (partial overline(p)) / (partial x_i) + nu_t (partial^2 overline(u)_i) / (partial x_j^2)
$

#nota[
  *Indipendenza dal numero di Reynolds.* Eliminando la viscosità molecolare $nu$ dalle equazioni mediate, il numero di Reynolds classico $"Re" = U L \/ nu$ scompare dal problema matematico, il che equivale ad assumere il limite asintotico $"Re" arrow.r oo$. Di conseguenza, quando si risolvono numericamente queste equazioni (ad esempio con un codice CFD commerciale come Fluent), i coefficienti aerodinamici adimensionali come $C_D$ e $C_L$ risultano indipendenti dalla velocità imposta (mentre le forze dimensionali continuano a scalare con il quadrato della velocità).
]

== Energia cinetica turbolenta e correzione sulla traccia

Il modello di Boussinesq nella forma $-rho overline(u'_i u'_j) = 2 mu_t overline(D)_(i j)$ presenta tuttavia una grave inconsistenza matematica quando si valuta la *traccia* del tensore, ossia la somma degli elementi sulla diagonale principale ($i = j$):

$
overline(u'_i u'_i) = overline(u'_1 u'_1) + overline(u'_2 u'_2) + overline(u'_3 u'_3)
$

Ricordando che la media temporale del quadrato della fluttuazione di ciascuna componente coincide per definizione con la sua *varianza*:

$
sigma_(u_i)^2 = overline((u_i - overline(u)_i)^2) = overline(u'_i^2) = overline(u'_i u'_i)
$

la traccia del tensore delle correlazioni è la somma delle tre varianze:

$
overline(u'_i u'_i) = sigma_(u_1)^2 + sigma_(u_2)^2 + sigma_(u_3)^2
$

Definiamo l'*energia cinetica turbolenta* per unità di massa $k_t$ come:

$
k_t = 1 / 2 overline(u'_i u'_i) = 1 / 2 (sigma_(u_1)^2 + sigma_(u_2)^2 + sigma_(u_3)^2)
$

Sotto l'ipotesi semplificativa di *isotropia della turbolenza* ($sigma_(u_1)^2 = sigma_(u_2)^2 = sigma_(u_3)^2 = sigma_u^2$), l'energia cinetica turbolenta per unità di volume vale $rho k_t = 3 / 2 rho sigma_u^2$. Fisicamente, $k_t$ misura l'energia cinetica immagazzinata nel moto fluttuante caotico ed è la grandezza motrice dei processi di mescolamento e trasporto turbolento.

Verifichiamo ora cosa prevede il modello di Boussinesq semplice per la traccia ($i = j$):

$
-rho overline(u'_i u'_i) = 2 mu_t overline(D)_(i i) = 2 mu_t (overline(D)_(1 1) + overline(D)_(2 2) + overline(D)_(3 3))
$

Poiché $overline(D)_(i j) = 1 / 2 ( (partial overline(u)_i) \/ (partial x_j) + (partial overline(u)_j) \/ (partial x_i) )$, sulla diagonale i fattori $2$ e $1\/2$ si elidono ($overline(D)_(1 1) = (partial overline(u)_1) \/ (partial x_1)$ e analogamente per le altre componenti), per cui si ottiene:

$
-rho overline(u'_i u'_i) = 2 mu_t ( (partial overline(u)_1) / (partial x_1) + (partial overline(u)_2) / (partial x_2) + (partial overline(u)_3) / (partial x_3) ) = 2 mu_t (partial overline(u)_i) / (partial x_i) = 0
$

per l'incomprimibilità del campo medio. Poiché $-rho overline(u'_i u'_i) = -2 rho k_t$, questa relazione impone $k_t = 0$, un risultato fisicamente assurdo che annullerebbe l'energia cinetica del moto turbolento.

Per rimuovere tale contraddizione si introduce nella chiusura di Boussinesq un termine correttivo isotropo proporzionale al delta di Kronecker $delta_(i j)$:

$
-rho overline(u'_i u'_j) = 2 mu_t overline(D)_(i j) - 2 / 3 rho k_t delta_(i j) = mu_t ( (partial overline(u)_i) / (partial x_j) + (partial overline(u)_j) / (partial x_i) ) - 2 / 3 rho k_t delta_(i j)
$

Verifichiamo la coerenza sulla traccia ($i = j$), ricordando che $delta_(i i) = delta_(1 1) + delta_(2 2) + delta_(3 3) = 3$:

$
-rho overline(u'_i u'_i) = 2 mu_t underbrace(overline(D)_(i i), = 0) - 2 / 3 rho k_t underbrace(delta_(i i), = 3) = -2 rho k_t
$

che risulta ora identicamente soddisfatta per definizione di $k_t = 1 / 2 overline(u'_i u'_i)$.

_Nota: nell'equazione della quantità di moto mediata il termine aggiuntivo compare sotto il segno di divergenza come $-partial / (partial x_j) (2 / 3 rho k_t delta_(i j)) = -partial / (partial x_i) (2 / 3 rho k_t)$, agendo dunque formalmente come un contributo aggiuntivo al gradiente di pressione._

== Modelli di turbolenza RANS e modello $k_t - epsilon$

Nei flussi reali la viscosità cinematica turbolenta non può essere considerata costante, ma varia punto per punto nello spazio: $nu_t = nu_t (arrow(x))$ (rimanendo indipendente dal tempo se il moto è statisticamente stazionario). Per determinare $nu_t (arrow(x))$ e chiudere le equazioni RANS sono stati sviluppati numerosi *modelli di turbolenza*.

Uno dei modelli più diffusi nella fluidodinamica computazionale è il *modello $k_t - epsilon$*, che parametrizza la viscosità turbolenta tramite due grandezze scalari locali:
- l'energia cinetica turbolenta per unità di massa $k_t$, con dimensioni $[k_t] = L^2 \/ T^2$;
- il *tasso di dissipazione dell'energia cinetica turbolenta* $epsilon$, che rappresenta la velocità con cui l'energia delle fluttuazioni viene dissipata in calore per attrito viscoso alle piccole scale, con dimensioni $[epsilon] = L^2 \/ T^3$.

A partire da $k_t$ ed $epsilon$ è possibile costruire dimensionalmente la scala di velocità delle fluttuazioni $u' tilde.op k_t^(1\/2)$ (dimensioni $L \/ T$) e la scala di lunghezza dei grandi vortici $l_t tilde.op k_t^(3\/2) \/ epsilon$ (dimensioni $L$). La viscosità cinematica turbolenta si esprime quindi, a meno di una costante empirica adimensionale, come:

$
nu_t tilde.op k_t^(1\/2) dot k_t^(3\/2) / epsilon = k_t^2 / epsilon
$

Per calcolare i campi incogniti $k_t (arrow(x))$ ed $epsilon (arrow(x))$ occorre affiancare alle equazioni RANS due ulteriori equazioni differenziali di trasporto. Nel caso dell'equazione evolutiva per $k_t$, il procedimento consiste in tre passaggi:
- si parte dall'equazione di Navier-Stokes istantanea scritta con la scomposizione $u_i = overline(u)_i + u'_i$ e si sottrae l'equazione mediata alla Reynolds, ottenendo un'equazione evolutiva per la sola fluttuazione $u'_i$ (il cui termine temporale è $(partial u'_i) \/ (partial t)$);
- si moltiplicano tutti i termini per $u'_i$, portando la fluttuazione dentro la derivata temporale come nel bilancio di energia meccanica:

  $
  u'_i (partial u'_i) / (partial t) = partial / (partial t) ( 1 / 2 u'_i u'_i )
  $

- si applica infine l'operatore di media all'intera equazione, ottenendo l'equazione di bilancio per $k_t = 1 / 2 overline(u'_i u'_i)$, in cui compaiono il termine evolutivo $(partial k_t) \/ (partial t)$, i termini di trasporto, i termini di produzione e il termine di dissipazione $epsilon$.

Anche questa equazione per le correlazioni doppie non è però chiusa: a causa della non linearità del termine convettivo, al suo interno compaiono *correlazioni triple* tra le fluttuazioni di velocità, che a loro volta devono essere modellate con ulteriori ipotesi empiriche. Analoghe chiusure empiriche sono necessarie per l'equazione di trasporto di $epsilon$. Nonostante questo impianto fortemente empirico, i modelli RANS implementati nei moderni codici di calcolo fluidodinamico (come Fluent) costituiscono lo strumento standard dell'ingegneria per la simulazione di flussi turbolenti complessi.
