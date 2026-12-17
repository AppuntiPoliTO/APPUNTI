#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Criteri di cedimento statico

== Cedimento strutturale e meccanismi di frattura

Si parla di *cedimento strutturale* quando una variazione di dimensione, forma o proprietà del materiale rende una struttura o un componente inadeguato a svolgere le funzioni di progetto. Il cedimento può manifestarsi come rottura vera e propria, con distacco delle parti, oppure come perdita di funzionalità dovuta a deformazioni eccessive. Il controllo del cedimento richiede di valutarne il tipo — _duttile_ per deformazione elastica o plastica, _fragile_ per frattura, oppure legato a modifiche metallurgiche, chimiche o nucleari del materiale —, i fattori influenzanti (carico, tempo, temperatura, ambiente) e la localizzazione (interna o superficiale).

La modalità duttile o fragile del cedimento dipende dal tempo di nucleazione della cricca e dalla sua velocità di propagazione. In ambito metallico si assume indicativamente un comportamento duttile per allungamenti a rottura $A gt.eq 5%$ e fragile al di sotto di tale soglia, sebbene anche materiali duttili possano cedere in modo fragile a basse temperature o sotto carichi impulsivi. Nel _cedimento fragile_ la rottura avviene per distacco dei legami interatomici lungo i *piani di clivaggio* ed è governata dalla crescita della cricca in *modo I* (apertura), guidata dalle componenti di tensione normale $sigma$. Nel _cedimento duttile_, invece, il moto delle dislocazioni lungo i piani di massima tensione tangenziale e la successiva plasticizzazione locale conducono alla coalescenza della cricca secondo i *modi II* (scorrimento) e *III* (lacerazione a taglio), governati dalle tensioni tangenziali $tau$. In entrambi i casi, quando la sezione resistente residua non è più in grado di sostenere il carico applicato, la propagazione diviene instabile e produce la rottura finale di schianto, pressoché priva di plasticizzazione.

#domanda-esame(numero: 26)[Definire il concetto di criterio di resistenza statico.]
== Criterio di resistenza statico e tensione ideale

Il *cedimento statico* è il cedimento che si verifica sotto carichi costanti nel tempo e costituisce il riferimento primario per il dimensionamento di un componente. Per preservare la funzionalità strutturale si assume come limite di resistenza statica l'inizio della plasticizzazione ($R_"eH"$ o $R_"p0.2"$) nei materiali duttili e la tensione unitaria di rottura ($R_m$) nei materiali fragili.

Le caratteristiche meccaniche del materiale sono determinate sperimentalmente mediante prove di trazione monoassiali (stato di tensione 1D), mentre lo stato tensionale presente nel punto più sollecitato di un componente reale è in generale multiassiale (3D). Un *criterio di cedimento* (o di resistenza statico) è una metodologia che riconduce lo stato di tensione multiassiale a uno stato monoassiale equivalente, associando alle componenti di tensione reali un unico scalare, detto *tensione ideale* (o equivalente) $sigma_"id"$, rappresentativo del medesimo grado di pericolo di cedimento:

$ sigma_"id" = sigma_"eq" = f(sigma_1, sigma_2, sigma_3) = g(sigma, tau) lt.eq sigma_"lim" $

La verifica statica si articola in quattro passaggi:
- determinazione in laboratorio delle proprietà monoassiali del materiale (limite $sigma_"lim"$);
- valutazione del tensore delle tensioni 3D nel punto più sollecitato del componente;
- calcolo della tensione ideale $sigma_"id"$ mediante il modello di cedimento scelto;
- confronto tra $sigma_"id"$ e il limite di resistenza statica $sigma_"lim"$ (si predice il cedimento quando $sigma_"id" gt.eq sigma_"lim"$).

Le funzioni $f$ (nel sistema principale) e $g$ (nel riferimento cartesiano) non sono univoche ma dipendono dal meccanismo di cedimento del materiale. Le teorie semi-empiriche principali sono l'ipotesi della massima tensione normale di Rankine per i materiali fragili, e le ipotesi della massima tensione tangenziale (Coulomb-Tresca-Guest) e dell'energia di distorsione (Huber-von Mises-Hencky) per i materiali duttili.

#nota[Le prove sperimentali mostrano che nei materiali duttili il danneggiamento è indotto dal solo *tensore deviatorico* (responsabile della variazione di forma e associato all'energia di distorsione), mentre il *tensore sferico* o idrostatico (responsabile della sola variazione di volume) non produce snervamento. Per questo i criteri per materiali duttili dipendono dalla massima tensione tangenziale $tau_"max"$ o dalla tensione tangenziale ottaedrica.]

== Criterio di Rankine

Nell'ipotesi di #ipotesi[materiale a comportamento fragile], in cui il cedimento è dominato dalla frattura di modo I, il *criterio di Rankine* (della massima tensione normale) stabilisce che il cedimento non avviene finché la massima tensione principale in valore assoluto (assumendo pari resistenza limite $sigma_l = R_m$ a trazione e a compressione) non supera $sigma_l$, mentre per materiali fragili con limiti distinti si impongono $sigma_"max" lt.eq R_(m, t)$ e $|sigma_"min"| lt.eq R_(m, c)$:

$ sigma_"id" = max(|sigma_1|, |sigma_2|, |sigma_3|) lt.eq sigma_l $

#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    In uno stato di tensione piano ($sigma_3 = 0$), assumendo pari resistenza limite $sigma_l$ a trazione e a compressione, il dominio di sicurezza nel piano delle tensioni principali $(sigma_1, sigma_2)$ è il quadrato delimitato dalle quattro rette $sigma_1 = plus.minus sigma_l$ e $sigma_2 = plus.minus sigma_l$. Ogni punto interno al dominio soddisfa simultaneamente le disuguaglianze $|sigma_1| lt.eq sigma_l$ e $|sigma_2| lt.eq sigma_l$.
  ],
  [
    #include "../../figs/criteri-di-cedimento-statico/materiale-c10-p1-01.typ" /* figura materiale-c10-p1-01, pagina 15: Dominio di resistenza di Rankine nel piano delle tensioni principali $sigma_1$ (ascissa) e */
  ],
)

Rappresentando lo stato tensionale mediante i cerchi di Mohr, il criterio impone $sigma_"max" = sigma_1 lt.eq R_m$. Nel caso ricorrente di sollecitazione composta di flesso-trazione e torsione, caratterizzato da una tensione normale $sigma$ e una tensione tangenziale $tau$, la tensione principale massima fornisce l'espressione della tensione ideale:

$ sigma_"id" = sigma / 2 + sqrt((sigma / 2)^2 + tau^2) lt.eq R_m $

_Nota: i dati sperimentali su materiali fragili quali ghise e ottoni confermano una buona rispondenza del criterio di Rankine nel primo quadrante (stati biassiali di trazione), mentre nel quarto quadrante (trazione-compressione) la resistenza reale tende a scostarsi dal limite teorico a causa della diversa resistenza a compressione dei materiali fragili._
