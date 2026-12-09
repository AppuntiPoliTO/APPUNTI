#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Criterio di Tresca

Nei #ipotesi[materiali a comportamento duttile], lo snervamento avviene per scorrimento delle dislocazioni lungo i piani in cui agisce la massima tensione tangenziale (inclinati di $45 degree$ rispetto alle direzioni principali estreme). Secondo l'ipotesi della massima tensione tangenziale, formulata da *Tresca*, il cedimento non avviene se la massima tensione tangenziale $tau_"max"$ dello stato multiassiale è minore o uguale alla tensione tangenziale limite $tau_l$ raggiunta nella prova di trazione monoassiale:

$ tau_"id" = tau_"max" lt.eq tau_l = sigma_l / 2 $

La tensione limite monoassiale $sigma_l$ coincide con la tensione di snervamento ($R_"eH"$ o $R_"p0.2"$) nella verifica allo snervamento, oppure con la tensione unitaria di rottura $R_m$ nel caso di rottura duttile.

Ordinando le tensioni principali dello stato tridimensionale in modo che $sigma_1 gt.eq sigma_2 gt.eq sigma_3$, la massima tensione tangenziale corrisponde al raggio del cerchio di Mohr più grande, $tau_"max" = |sigma_1 - sigma_3|\/2$. Sostituendo nella condizione di non cedimento si ottiene la tensione ideale di Tresca:

$ sigma_"id" = |sigma_1 - sigma_3| = max(|sigma_1 - sigma_2|, |sigma_2 - sigma_3|, |sigma_1 - sigma_3|) lt.eq sigma_l $

#fig-safe(include "../../figs/criteri-di-cedimento-statico/materiale-c10-p2-01.typ", caption: [Rappresentazione del criterio di Tresca mediante i cerchi di Mohr: il cedimento è evitato se il cerchio principale massimo resta entro le due rette orizzontali $tau = plus.minus sigma_l \/ 2$.]) /* figura materiale-c10-p2-01, pagina 2: Tre cerchi di Mohr per uno stato tensionale 3D con assi $sigma_N$ e $sigma_T$ e intersezio */

In uno stato di tensione piano ($sigma_3 = 0$), denotando con $sigma_1$ e $sigma_2$ le due tensioni principali non nulle nel piano (non necessariamente ordinate), la condizione $max(|sigma_1 - sigma_2|, |sigma_1|, |sigma_2|) lt.eq sigma_l$ si traduce nelle sei disuguaglianze lineari:
- nel primo e terzo quadrante ($sigma_1$ e $sigma_2$ concordi), $|sigma_1| lt.eq sigma_l$ e $|sigma_2| lt.eq sigma_l$;
- nel secondo e quarto quadrante ($sigma_1$ e $sigma_2$ discordi), $|sigma_1 - sigma_2| lt.eq sigma_l$.

Tali sei condizioni individuano nel piano $(sigma_1, sigma_2)$ un esagono irregolare centrato nell'origine, simmetrico rispetto alle bisettrici dei quadranti.

Nel caso ricorrente di sollecitazione composta di flesso-trazione e torsione, caratterizzato da una tensione normale $sigma$ e da una tensione tangenziale $tau$ in stato piano, le tensioni principali estreme valgono $sigma_(1,3) = sigma \/ 2 plus.minus sqrt((sigma \/ 2)^2 + tau^2)$ e $sigma_2 = 0$. Poiché $sigma_1 gt.eq 0$ e $sigma_3 lt.eq 0$, la tensione ideale di Tresca assume la forma:

$ sigma_"id" = |sigma_1 - sigma_3| = sqrt(sigma^2 + 4 tau^2) lt.eq sigma_l $

#domanda-esame(numero: 27)[Ipotesi del criterio di von Mises: ricavare la tensione ideale dall'energia di distorsione. Perché la componente idrostatica non conta nei materiali duttili?]
== Criterio di von Mises

Secondo l'ipotesi dell'energia di distorsione di *von Mises*, in un #ipotesi[materiale duttile, isotropo e lineare elastico] il cedimento non avviene finché l'energia specifica di distorsione $u_d$ accumulata nello stato di tensione multiassiale rimane minore o uguale al valore limite $u_(d,"lim")$ raggiunto nella prova di trazione monoassiale al limite $sigma_l$.

Per comprendere perché la componente idrostatica non intervenga nello snervamento, scomponiamo il tensore delle tensioni $bold(sigma)$ nella somma del *tensore sferico* (o _idrostatico_) $bold(sigma)_m$ e del *tensore deviatorico* $bold(s)$:

$ bold(sigma) = bold(sigma)_m + bold(s), quad bold(sigma)_m = sigma_m bold(I), quad sigma_m = (sigma_1 + sigma_2 + sigma_3) / 3 $

Il tensore idrostatico $bold(sigma)_m$ esercita la medesima tensione normale $sigma_m$ in tutte le direzioni e genera unicamente una variazione di volume elastica, senza alcuna tensione tangenziale su alcun piano. Poiché nei materiali duttili metallici la deformazione plastica avviene per scorrimento delle dislocazioni a volume praticamente costante, una pressione idrostatica — anche molto elevata — non è in grado di attivare lo snervamento. Il danneggiamento e la plasticizzazione sono governati esclusivamente dal tensore deviatorico $bold(s)$, responsabile della variazione di forma (_distorsione_) del componente.

L'energia elastica specifica totale $u$ in uno stato tridimensionale espresso nelle direzioni principali si calcola mediante la legge di Hooke generalizzata:

$ u = 1 / 2 (sigma_1 epsilon_1 + sigma_2 epsilon_2 + sigma_3 epsilon_3) = 1 / (2 E) [sigma_1^2 + sigma_2^2 + sigma_3^2 - 2 nu (sigma_1 sigma_2 + sigma_2 sigma_3 + sigma_1 sigma_3)] $

La quota parte associata alla sola variazione di volume, ossia l'energia idrostatica specifica $u_v$, dipende dalla tensione media $sigma_m$ e dalla dilatazione cubica $e = (1 - 2 nu) (sigma_1 + sigma_2 + sigma_3) \/ E = 3 (1 - 2 nu) sigma_m \/ E$:

$ u_v = 1 / 2 sigma_m e = (1 - 2 nu) / (6 E) (sigma_1 + sigma_2 + sigma_3)^2 $

Sottraendo l'energia idrostatica dall'energia totale si ottiene l'energia specifica di distorsione $u_d = u - u_v$:

$ u_d = (1 + nu) / (6 E) [(sigma_1 - sigma_2)^2 + (sigma_2 - sigma_3)^2 + (sigma_1 - sigma_3)^2] $

Nella prova di trazione monoassiale equivalente, con $sigma_1 = sigma_"id"$ e $sigma_2 = sigma_3 = 0$, l'energia di distorsione vale $u_d^("1D") = (1 + nu) \/ (3 E) dot sigma_"id"^2$. Uguagliando $u_d^("3D") = u_d^("1D")$ e risolvendo rispetto a $sigma_"id"$ si ricava la tensione ideale di von Mises:

$ sigma_"id" = 1 / sqrt(2) sqrt((sigma_1 - sigma_2)^2 + (sigma_2 - sigma_3)^2 + (sigma_1 - sigma_3)^2) lt.eq sigma_l $

Al medesimo risultato si perviene uguagliando la *tensione tangenziale ottaedrica* $tau_"ott"$, ovvero la componente tangenziale agente sui piani ugualmente inclinati rispetto alle tre direzioni principali (legata biunivocamente all'energia di distorsione da $u_d = 3 (1 + nu) tau_"ott"^2 \/ (2 E)$):

$ tau_"ott"^("3D") = 1 / 3 sqrt((sigma_1 - sigma_2)^2 + (sigma_2 - sigma_3)^2 + (sigma_1 - sigma_3)^2) = tau_"ott"^("1D") = sqrt(2) / 3 sigma_"id" $

Da tale uguaglianza discende immediatamente la stessa espressione di $sigma_"id"$. Essendo un criterio di tipo energetico, la relazione è non lineare nelle tensioni principali e non è rappresentabile mediante i cerchi di Mohr.

#nota[La tensione ideale di von Mises dipende esclusivamente dalle differenze tra le tensioni principali ($sigma_1 - sigma_2$, $sigma_2 - sigma_3$, $sigma_1 - sigma_3$). Aggiungendo uno stato idrostatico arbitrario $p$ a tutte e tre le tensioni principali, tali differenze restano invariate, a conferma matematica che la componente idrostatica non influenza il criterio.]

In uno stato di tensione piano ($sigma_3 = 0$), l'espressione si riduce a:

$ sigma_"id" = sqrt(sigma_1^2 + sigma_2^2 - sigma_1 sigma_2) lt.eq sigma_l $

Questa equazione descrive, nel piano delle tensioni principali $(sigma_1, sigma_2)$, un'ellisse centrata nell'origine con semiassi inclinati di $45 degree$ rispetto agli assi coordinati.

Nel caso di sollecitazione composta di flesso-trazione e torsione $(sigma, tau)$ in stato piano, sostituendo le tensioni principali $sigma_(1,3) = sigma \/ 2 plus.minus sqrt((sigma \/ 2)^2 + tau^2)$ e $sigma_2 = 0$, si ottiene la formula operativa:

$ sigma_"id" = sqrt(sigma^2 + 3 tau^2) lt.eq sigma_l $

#domanda-esame(numero: 28)[Nello stato di tensione piano confrontare Tresca e von Mises (con disegno nel piano delle tensioni principali): quale è più conservativo e quando coincidono?]
== Confronto tra Tresca e von Mises

Entrambi i criteri si applicano ai materiali a comportamento duttile, ma conducono a stime differenti della sicurezza in gran parte degli stati di tensione multiassiali. Sovrapponendo nel piano delle tensioni principali $(sigma_1, sigma_2)$ i rispettivi domini di resistenza per uno stato di tensione piano ($sigma_3 = 0$), si osserva che l'esagono di Tresca è completamente inscritto nell'ellisse di von Mises.

#fig-safe(include "../../figs/criteri-di-cedimento-statico/materiale-c10-p2-02.typ", caption: [Confronto nel piano delle tensioni principali $(sigma_1, sigma_2)$ tra il dominio di Tresca (esagono, linea continua) e il dominio di von Mises (ellisse, linea tratteggiata).]) /* figura materiale-c10-p2-02, pagina 10: Piano delle tensioni principali $sigma_1$ (ascissa) e $sigma_2$ (ordinata) con intersezion */

Poiché l'area di sicurezza racchiusa dal criterio di von Mises è maggiore di quella racchiusa dal criterio di Tresca, a parità di stato tensionale il criterio di Tresca calcola una tensione ideale maggiore o uguale a quella di von Mises: il criterio di *Tresca è più conservativo* (più cautelativo), mentre il criterio di *von Mises è meno conservativo*.

Il confronto risulta immediato nello stato composto di flesso-trazione e torsione:

$ sigma_"id,T" = sqrt(sigma^2 + 4 tau^2) gt.eq sigma_"id,vM" = sqrt(sigma^2 + 3 tau^2) $

I due criteri forniscono esattamente la stessa previsione esclusivamente nei *sei vertici dell'esagono* di Tresca, dove l'ellisse e l'esagono si toccano:
- stati di trazione o compressione monoassiale: $(plus.minus sigma_l, 0)$ e $(0, plus.minus sigma_l)$;
- stati biassiali con tensioni principali uguali in modulo e segno (_stato equibiassiale_): $(sigma_l, sigma_l)$ e $(-sigma_l, -sigma_l)$.

Il massimo divario tra i due modelli si raggiunge in corrispondenza dello stato di *taglio puro* ($sigma_1 = -sigma_2 = tau$, $sigma_3 = 0$, lungo la bisettrice del secondo e quarto quadrante):
- per Tresca il cedimento avviene a $tau_l = sigma_l \/ 2 = 0.5 sigma_l$;
- per von Mises il cedimento avviene a $tau_l = sigma_l \/ sqrt(3) approx 0.577 sigma_l$.

Lo scarto relativo massimo tra le due tensioni ideali è dunque pari a $(2 - sqrt(3)) \/ sqrt(3) approx 15.5%$.

#nota-attenzione(titolo: "Attenzione — Quando Tresca e von Mises coincidono")[Tresca e von Mises non coincidono lungo interi tratti del dominio piano, ma solo nei sei vertici dell'esagono (stati monoassiali e stati equibiassiali $sigma_1 = sigma_2$). In ogni altro stato tensionale piano vale $sigma_"id,T" > sigma_"id,vM"$, con scarto massimo del $15.5%$ nel caso di taglio puro ($sigma_1 = -sigma_2$).]

I dati sperimentali raccolti su metalli duttili (alluminio, rame, nichel, acciai dolci e cementati) si distribuiscono mediamente lungo il contorno dell'ellisse di von Mises: von Mises descrive quindi con maggiore accuratezza lo snervamento reale, mentre Tresca offre un margine di sicurezza aggiuntivo ed è spesso preferito per la semplicità algebrica nei calcoli manuali.

#domanda-esame(numero: 29)[Trave a sezione circolare piena soggetta a flessione e torsione: punto più sollecitato, tensioni principali e tensione ideale di Tresca proporzionale a $sqrt(M_f^2 + M_t^2)$.]
== Flesso-torsione della sezione circolare piena

Consideriamo una trave a sezione circolare piena di diametro $D$ (raggio $R = D \/ 2$) soggetta simultaneamente a un momento flettente $M_f$ e a un momento torcente $M_t$, nell'ipotesi di #ipotesi[materiale duttile e comportamento lineare elastico] e trascurando il contributo del taglio (che è comunque nullo nei punti di massima tensione flessionale).

Per la sezione circolare piena, il momento d'inerzia assiale è $I = pi D^4 \/ 64$ e il momento d'inerzia polare è $I_p = 2 I = pi D^4 \/ 32$. I rispettivi moduli di resistenza a flessione e a torsione valgono:

$ W_f = I / R = (pi D^3) / 32, quad W_t = I_p / R = (pi D^3) / 16 = 2 W_f $

La tensione normale dovuta a $M_f$ varia linearmente con la distanza dall'asse neutro e raggiunge il valore massimo in modulo nei due punti del contorno esterno situati nel piano di sollecitazione flessionale (a distanza $R$ dall'asse neutro). La tensione tangenziale dovuta a $M_t$ varia linearmente con la distanza radiale dal baricentro e assume valore massimo e uniforme lungo l'intera circonferenza esterna. Di conseguenza, i *punti più sollecitati* della sezione sono i due punti sul contorno esterno alla massima distanza dall'asse neutro, dove coesistono i valori massimi di entrambe le tensioni:

$ sigma = M_f / W_f = (32 M_f) / (pi D^3), quad tau = M_t / W_t = (16 M_t) / (pi D^3) = M_t / (2 W_f) $

#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    Isolando un cubetto elementare nel punto più sollecitato, la faccia tangente alla superficie esterna della trave è scarica; la direzione radiale è pertanto una direzione principale a tensione nulla ($sigma_r = 0$). Lo stato tensionale è piano, caratterizzato dalla sola tensione normale assiale $sigma$ e dalla tensione tangenziale torsionale $tau$ sulla sezione trasversale.
  ],
  [
    #include "../../figs/criteri-di-cedimento-statico/materiale-c10-p2-03.typ" /* figura materiale-c10-p2-03, pagina 2: Cubetto elementare in stato di tensione piano di flesso-torsione con direzione principale  */
  ],
)

Nel riferimento locale formato dall'asse della trave, dalla direzione circonferenziale e dalla direzione radiale, il tensore delle tensioni è:

$ bold(sigma) = mat(sigma, tau, 0; tau, 0, 0; 0, 0, 0) $

Calcolando gli autovalori (o applicando la costruzione dei cerchi di Mohr), si ottengono le tre tensioni principali. Poiché $sqrt((sigma\/2)^2 + tau^2) gt.eq |sigma|\/2$, le radici sono ordinate come $sigma_1 gt.eq 0$, $sigma_2 = 0$ e $sigma_3 lt.eq 0$:

$ sigma_1 = sigma / 2 + sqrt((sigma / 2)^2 + tau^2), quad sigma_2 = 0, quad sigma_3 = sigma / 2 - sqrt((sigma / 2)^2 + tau^2) $

Applicando il criterio di Tresca, la massima tensione tangenziale è determinata dalla differenza tra $sigma_1$ e $sigma_3$, da cui si ricava la tensione ideale:

$ sigma_"id,T" = |sigma_1 - sigma_3| = sqrt(sigma^2 + 4 tau^2) $

Sostituendo le espressioni di $sigma = M_f \/ W_f$ e $tau = M_t \/ (2 W_f)$, il fattore $4$ si semplifica con il fattore $2^2$ proveniente dalla relazione geometrica $W_t = 2 W_f$:

$ sigma_"id,T" = sqrt((M_f / W_f)^2 + 4 (M_t / (2 W_f))^2) = 1 / W_f sqrt(M_f^2 + M_t^2) = 32 / (pi D^3) sqrt(M_f^2 + M_t^2) $

La tensione ideale di Tresca risulta quindi direttamente proporzionale a $sqrt(M_f^2 + M_t^2)$ (quantità nota come *momento flettente ideale*). Applicando invece il criterio di von Mises alla medesima sezione si ottiene:

$ sigma_"id,vM" = sqrt(sigma^2 + 3 tau^2) = 1 / W_f sqrt(M_f^2 + 3 / 4 M_t^2) $

_Nota: l'esatta proporzionalità a $sqrt(M_f^2 + M_t^2)$ è propria della sezione circolare (piena o cava) secondo Tresca, perché discende direttamente dall'identità geometrica $W_t = 2 W_f$._

== Coefficiente di sicurezza

Il *coefficiente di sicurezza* $"CS"$ (spesso indicato con $s$ o $n$) è definito come il rapporto adimensionale tra la grandezza limite ammessa dal materiale o dalla struttura e la corrispondente grandezza indotta dai carichi applicati. Il suo ruolo cambia a seconda della fase di calcolo:
- nella *verifica statica*, $"CS"$ è il risultato del calcolo e la verifica è superata se $"CS" > 1$;
- nella *progettazione statica*, $"CS" > 1$ è un parametro imposto a priori per dimensionare la geometria del componente.

A seconda del tipo di cedimento considerato, la condizione di sicurezza e la definizione di $"CS"$ assumono tre forme principali:
- *resistenza statica*: la tensione ideale non deve superare la tensione limite ammissibile, con $sigma_"lim" = sigma_S$ (snervamento) oppure $sigma_"lim" = sigma_R$ (rottura):
  $ sigma_"id" lt.eq sigma_"lim" / "CS" quad ==> quad "CS" = sigma_"lim" / sigma_"id" $
- *rigidezza (freccia massima)*: l'inflessione elastica $v$ non deve eccedere il limite prescritto $v_"lim"$ (tipicamente $l \/ 200 div l \/ 300$):
  $ v lt.eq v_"lim" quad ==> quad "CS" = v_"lim" / v $
- *instabilità elastica*: per un carico di compressione $P < 0$, il valore assoluto del carico applicato non deve superare il carico critico ridotto $P_"cr"\/"CS"$:
  $ abs(P) lt.eq P_"cr" / "CS" quad ==> quad "CS" = P_"cr" / abs(P) $

La scelta del valore di progetto di $"CS"$ dipende da tre fattori principali: il livello di confidenza sulle proprietà meccaniche del materiale, il grado di accuratezza dei modelli di calcolo e la conoscenza delle condizioni operative di servizio. La tabella seguente riassume i valori orientativi adottati nella pratica progettuale.

#block(breakable: false)[
  #set text(size: 9.5pt)
  #table(
    columns: (1.1fr, 2.2fr, 0.4fr),
    align: (left, left, center),
    fill: (_, row) => if row == 0 { c-tabella-head } else if calc.odd(row) { white } else { c-tabella-stripe },
    table.header(
      text(fill: c-tabella-head-text, weight: "bold")[Criterio di valutazione],
      text(fill: c-tabella-head-text, weight: "bold")[Condizione],
      text(fill: c-tabella-head-text, weight: "bold")[CS],
    ),
    [Prove sui materiali], [Lotti impiegati valutati sperimentalmente], [$1.5$],
    [Prove sui materiali], [Prove disponibili su materiali analoghi], [$2$],
    [Prove sui materiali], [Poche informazioni disponibili sui materiali], [$3$],
    [Modelli di calcolo], [Modelli analitici e numerici validati sperimentalmente], [$1.5$],
    [Modelli di calcolo], [Modelli di carico e tensioni accurati], [$2$],
    [Modelli di calcolo], [Modelli di carico e tensioni schematici], [$3$],
    [Condizioni operative], [Condizioni ambientali identiche a quelle di test], [$1.5$],
    [Condizioni operative], [Scarsa variabilità delle condizioni ambientali], [$2$],
    [Condizioni operative], [Moderata variabilità delle condizioni ambientali], [$3$],
  )
]
