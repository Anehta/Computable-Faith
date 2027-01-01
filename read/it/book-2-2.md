# Credo · 2 · Dall’esistenza a Cristo? · 41–72

[Guida di lettura](README.md) · [Leggiamo insieme (5)](lessons.md) · [Passaggi biblici (66)](scripture.md) · [Domande bibliche (265)](questions.md) · [Premesse (144)](premises.md) · [Conclusioni (49)](claims.md)

Italiano · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Indice delle lingue](../../LANGUAGES.md)

> Questa traduzione è in parte automatica e può contenere errori. Prima di insegnare o condividere il testo, confrontalo con l’originale. La sigla EN indica i brani in inglese.

Questa edizione conserva i numeri di pagina dell’originale. Per gli schemi, le formule e gli esperimenti consulta l’originale.

Pagine · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Come diciamo "almeno così tanti"?**

Prima assicurati di poter contare il numero richiesto di oggetti. Poi unite le domande più piccole in una tabella di risposte per numero.

Equality.fill\_depth Spectrum.lean 43

Chiedere in successione oggetti più distinti aggiunge lo stesso numero di quantificatori annidati.

Equality.makes\_space Spectrum.lean 50

Una volta che troviamo un certo numero di oggetti distinti, nessun elenco più breve può contenerli tutti.

Equality.fill\_correct Spectrum.lean 64

Dati alcuni oggetti distinti in mano, possiamo trovare il numero richiesto di quelli freschi esattamente quando la capacità totale è sufficiente.

Equality.atLeast\_correct Spectrum.lean 85

La frase che abbiamo scritto per "almeno questo numero" esprime davvero un limite inferiore al conteggio.

Equality.capacity Spectrum.lean 88

Una sala con un numero fisso di posti può ospitare un gruppo esattamente quando le persone non sono più numerose dei posti.

Equality.sharp Spectrum.lean 98

Per testare se c'è almeno un oggetto in più, fermare uno corto dà una risposta sbagliata. In generale non possiamo abbassare il vincolo sull'assegno.

Equality.word\_ok Spectrum.lean 109

Scrivere un programma sì o no come una frase logica conserva la sua risposta.

Equality.yes\_branch Spectrum.lean 112

Quando la condizione è soddisfatta, abbiamo bisogno solo della prima delle due risposte.

Equality.no\_branch Spectrum.lean 117

Quando la condizione fallisce, abbiamo bisogno solo della seconda risposta.

## 42

**Quali domande sono al di là della lingua stessa?**

Usiamo solo la logica di primo ordine, l'uguaglianza e le variabili senza ulteriore significato. Aggiungere nomi, colori o relazioni richiede un nuovo studio.

Equality.profile\_correct Spectrum.lean 126

Trasforma le risposte per ogni conteggio in una sequenza di domande. Per ogni conteggio oltre il limite prescelto, utilizzare nuovamente la risposta finale.

Equality.profile\_depth Spectrum.lean 140

Le domande sui conteggi rimangono entro il limite scelto per la nidificazione.

Equality.sizes\_only Spectrum.lean 153

In un linguaggio con uguaglianza sola, ogni frase senza variabili aperte può essere sostituita da una combinazione di soglie sul conteggio. Questo funziona in domini finiti e infiniti.

Equality.spectra Spectrum.lean 165

Elencare i valori di verità per ogni dimensione a partire da zero. Le frasi che usano solo l'uguaglianza esprimono esattamente le liste che alla fine smettono di cambiare.

Equality.formula\_fixed Spectrum.lean 189

Con un solo posto per identificare un oggetto e senza nomi o relazioni aggiuntive, rinominare tutto conserva il giudizio.

Equality. formulas\_cannot\_name Spectrum.lean 193

Se una formula di questo tipo seleziona esattamente un oggetto, non possono esserci due oggetti distinti per cominciare.

Equality.no\_parity Spectrum.lean 197

Nessuna singola frase che utilizza solo l'uguaglianza può testare se la dimensione è pari per ogni dimensione finita positiva.

Equality.nat\_room Spectrum.lean 205

Non importa quanti posti specifichiamo, ci sono abbastanza numeri naturali distinti per riempirli.

Equality.no\_finiteness Spectrum.lean 209

Qualsiasi frase che usa l'uguaglianza da sola che vale in ogni dominio non vuoto finito vale anche nel dominio infinito di tutti i numeri naturali.

## 43

**Esistente qui ed esistente ovunque**

La necessità è sempre relativa alle possibilità che ammettiamo. Trovare qualcosa qui non ci dà il diritto di assumere che ogni caso sia non vuoto.

Possibility.unavoidable Possibility.lean 21

Quando ogni cosa deve venire con tutto ciò di cui ha bisogno, un caso non è vuoto esattamente quando la fonte comune è presente.

Possibility.necessary\_iff Possibility.lean 25

Quando tutte le dipendenze sono rispettate, la fonte comune è presente in ogni caso esattamente quando ogni caso non è vuoto.

Possibility. one\_necessary\_source Possibility.lean 30

Combina le tre regole per una fonte comune con due condizioni per ogni mondo. Ogni mondo è non vuoto e contiene tutto ciò di cui i suoi membri hanno bisogno. Quindi una fonte unica è presente ovunque.

Possibility. path\_characterization Possibility.lean 42

Ogni elenco che rispetta le dipendenze e include A deve includere B esattamente quando possiamo seguire le dipendenze da A a B.

Possibility. robust\_necessity Possibility.lean 46

Tra tutti gli elenchi non vuoti che rispettano le dipendenze, la sola fonte comune è indispensabile per ogni elenco.

Possibility. no\_modal\_shortcut Possibility.lean 59

Anche con qualcosa qui e una fonte unica nel diagramma, consentendo una lista vuota esclude qualsiasi cosa sia presente ovunque.

Possibility.shifting Possibility.lean 69

A e B si alternano. Qualcuno è sempre presente, ma nessuno è sempre presente.

Possibility. common\_by\_omission Possibility.lean 82

Supponiamo che nessun elenco sia vuoto, possiamo combinare le assenze da due elenchi, e un elenco è finito. Almeno una persona non è mai assente.

Possibility.endless\_loss Possibility.lean 106

Continua ad alzare il punto di partenza dell'elenco dei numeri interi. Ogni elenco non è vuoto e possiamo continuare a restringere. Alla fine ogni numero intero cade.

Possibility. indistinguishable\_doubles Possibility.lean 114

Due persone possono sempre apparire insieme anche quando tutte le regole valgono. La sola presenza costante lascia aperta l'unicità.

## 44

**Se le persone sono presenti insieme, perché il loro numero è ancora incerto?**

Restringere l’elenco il più possibile dimostra solo che tutti quelli rimasti sono sempre presenti. Dobbiamo ancora chiederci se due di essi possano essere distinti.

Presence.minimum Presence.lean 23

Se possiamo combinare le assenze e avere una lista finita, una lista contiene esattamente le persone che sono sempre presenti.

Presence.iff\_minimum Presence.lean 49

Dato un elenco finito, possiamo combinare due set di assenze esattamente quando esiste un elenco contenente tutte e solo le persone sempre presenti.

Presence.unique\_pattern Presence.lean 55

Le condizioni di cui agli elenchi garantiscono che almeno una persona sia sempre presente. Tutte queste persone hanno in comune un modello di apparenza.

Presence.unique\_bearer Presence.lean 61

Richiedere un elenco che separi ogni coppia di persone distinte ci dà un'ulteriore garanzia che solo una persona è sempre presente.

Presence.joint\_room Presence.lean 72

Nell'esempio in cui una persona è facoltativa e tutte le altre sono sempre presenti, possiamo preservare le assenze da due elenchi contemporaneamente.

Presence.necessary\_room Presence.lean 80

In questo esempio tutti tranne la persona facoltativa sono sempre presenti.

Presence.mem\_enum Presence.lean 92

L'elenco finito di numeri che generiamo include davvero ogni numero nell'intervallo specificato.

Presence.any\_size Presence.lean 103

Qualsiasi numero intero positivo può essere l'esatto numero di persone sempre presenti. Anche se le liste variano, quelle persone possono condividere un unico modello di apparenze.

## 45

**Come fanno le dipendenze individuali a formare un percorso?**

Qui seguiamo le frecce dai risultati alle condizioni. La fine di ogni percorso, il ricongiungimento dei rami e il collegamento del diagramma affrontano ciascuno un problema diverso.

Path.one Dependence.lean 20

Una singola dipendenza diretta è già un percorso di dipendenza.

Path.append Dependence.lean 22

Se si può raggiungere A e poi andare da A a B, unendo i due percorsi si arriva a B.

Path.along Dependence.lean 27

Una proprietà conservata lungo ciascun bordo è conservata fino all'altra estremità di qualsiasi percorso finito.

Ground.pinned Dependence.lean 56

Ritornare indietro da un punto senza prerequisiti ci porta solo a quel punto stesso.

Ground.bound Dependence.lean 61

Se ogni ricerca all'indietro finisce, possiamo arrivare da qualsiasi punto ad uno senza ulteriori requisiti.

Ground.normal Dependence.lean 72

Se ogni ricerca all'indietro finisce e ogni biforcazione può ricongiungersi, raggiungiamo solo un ultimo punto di partenza da un dato luogo.

Ground.transport Dependence.lean 90

Se ogni ricerca all'indietro finisce e i rami possono ricongiungersi, due punti collegati quando ignoriamo le direzioni delle frecce portano indietro allo stesso punto di partenza finale.

Ground.one\_source Dependence.lean 100

Una rete non vuota, la terminazione di ogni ricerca all'indietro, rami che possono ricongiungersi e un diagramma collegato garantiscono un'unica fonte comune.

Forks.without\_contact Forks.lean 11

Mantenere la terminazione e la regola per le forchette ma consentire due punti isolati. Potremmo perdere la fonte comune.

Forks.without\_join Forks.lean 28

Mantenere la connessione e la terminazione ma lasciare che una cosa dipenda da due condizioni non correlate. Ancora una volta possiamo perdere la fonte comune.

## 46

**Avere una fonte esclude per sempre il tracciamento?**

Essere in grado di raggiungere alla fine lo stesso posto è diverso dall'avere tutte le strade che arrivano alla fine.

Ground.near\_forward Dependence.lean 106

Qualsiasi percorso che possiamo seguire lungo le frecce rimane aperto dopo aver cancellato le indicazioni.

Ground.near\_backward Dependence.lean 111

Cancella le indicazioni e possiamo anche seguire un percorso lungo le frecce al contrario.

Ground.conditions Dependence.lean 116

Con una fonte comune non ci sono parti isolate. I rami di ogni biforcazione possono incontrarsi alla sorgente.

Ground.exact Dependence.lean 122

In una rete non vuota in cui ogni ricerca all'indietro finisce, avere una fonte comune unica equivale ad essere connesso con ogni forchetta in grado di riunirsi.

Ground.unique\_primitive Dependence.lean 126

Una volta che abbiamo una fonte comune senza prerequisiti, non c'è un secondo punto di partenza indipendente nel diagramma.

Ground.rank Dependence.lean 129

Se un livello contrassegnato da un numero naturale diminuisce rigorosamente con ogni passo indietro, la ricerca deve finire.

Forks.without\_stop Forks.lean 51

Ogni numero dipende da uno più grande. Il diagramma è collegato e i rami possono incontrarsi, ma non raggiungiamo mai un punto di partenza.

Forks. termination\_not\_required Forks.lean 76

Ad ogni passo possiamo andare direttamente a zero o continuare ad andare a numeri più grandi. C'è ancora una fonte comune unica, eppure alcuni sentieri non finiscono mai.

## 47

**Cosa possiamo imparare dalle registrazioni?**

Essere in grado di cercare una risposta richiede solo una corrispondenza. Lascia aperto se qualcuno ha imparato ad usarlo o può controllare il risultato.

Info.readable\_iff Information.lean 35

Possiamo cercare una risposta da un singolo segnale esattamente quando la risposta è la stessa in due situazioni che danno quel segnale.

Info.complete\_iff Information.lean 45

Un segnale risponde a ogni domanda di sì o no sulle prove se e solo se prove distinte danno sempre segnali distinti.

Info.propagate Information.lean 54

Supponiamo che ci sia una fonte comune, ogni ricerca all'indietro finisce e gli input determinano i risultati a valle. Registri identici alla sorgente danno quindi registri identici in tutta la rete.

Info.source\_criterion Information.lean 63

In questa rete deterministica la fonte può distinguere tutte le prove esattamente quando i record dell'intera rete insieme possono distinguerle.

Info.first\_difference Information.lean 71

Se la rete cambia e gli input determinano i risultati a valle, solo la fonte può cambiare mentre tutti i suoi input diretti rimangono fissi.

Info.frozen Information.lean 83

Quando gli input determinano i risultati a valle e ogni ricerca all'indietro finisce, fissare la fonte comune fissa l'intera rete.

Info.powers Information.lean 87

Se il segnale distingue ogni caso, essere in grado di impostarlo su qualsiasi valore possibile equivale a essere in grado di realizzare qualsiasi descrizione raggiungibile di un caso.

Info.signal\_not\_control Information.lean 96

La stessa esposizione distingue due situazioni. Un controllore può selezionare entrambi e un altro può selezionare solo uno. Vedere la differenza non garantisce il controllo.

Info.internal\_limit Information.lean 106

Se ogni stato può codificare solo una domanda, almeno una domanda sì o no sugli stati sarà mancante dall'elenco.

Info.two\_laws Information.lean 118

Due punti con una singola dipendenza unidirezionale soddisfano tutte e tre le condizioni. I percorsi finiscono, i rami possono riunirsi e il diagramma è collegato.

Info.need\_local\_law Information.lean 129

Consentire a un punto a valle di cambiare da solo. La fonte può rimanere fissa mentre i record combinati ancora dicono due casi a parte.

## 48

**Come possiamo collegare due nomi?**

Prima richiedono indizi coerenti. Leggi ogni collegamento della stessa persona in entrambe le direzioni e segui i collegamenti uno per uno lungo una catena.

Names.rev Names.lean 25

Se una catena di indizi della stessa persona porta da A a B, porta anche da B ad A.

Names.trans Names.lean 30

Se l'evidenza collega A a B come la stessa persona, e collega anche B a C in quel modo, collega A a C.

Names.same Names.lean 32

Se ogni indizio della stessa persona e' affidabile, una catena di questi indizi identifica ancora una persona.

Names.conflict Names.lean 40

Se una documentazione attendibile dice che i nomi di due gruppi differenti si riferiscono a persone diverse, le persone di quei gruppi devono essere distinte.

Names.card Names.lean 48

Due nomi sono collegati da collegamenti della stessa persona esattamente quando gli elenchi di nomi raggiungibili da ciascuno sono identici.

Names.faithful Names.lean 55

Senza conflitti, possiamo assegnare una persona diversa a ogni gruppo di nomi collegati e soddisfare tutti gli indizi.

Names.consistent Names.lean 59

L'assegnazione di tutti i nomi alle persone è possibile esattamente quando nessuna coppia esplicitamente chiamata diversa è anche collegata da collegamenti della stessa persona.

Names.equality Names.lean 65

Con indizi coerenti e nessun limite al numero di persone, due nomi devono riferirsi alla stessa persona solo se una catena di indizi della stessa persona li collega.

## 49

**Quando possiamo escludere un’altra persona?**

Possiamo unire due nomi? Confronta una domanda simile nella rete. Se tutti devono passare per una persona, questo esclude altre squadre di successo?

Names.fuse Names.lean 71

Una volta che sostituiamo il numero di B con quello di A, entrambi hanno lo stesso numero.

Names.changed Names.lean 73

Quando uniamo solo due gruppi di numeri, tutti i numeri precedentemente distinti che diventano uguali devono provenire da quei due gruppi.

Names.can\_merge Names.lean 82

Se nessun indizio dice che i due gruppi chiamano persone diverse, trattarli come una sola persona si adatta comunque a ogni condizione conosciuta.

Names.inequality Names.lean 92

Con indizi coerenti, due nomi devono riferirsi a persone diverse se e solo se almeno un indizio tra i due gruppi dice che le persone sono diverse.

Names.undecided Names.lean 98

Senza una catena della stessa persona, né prove di persone diverse, possiamo risolvere un caso con una sola persona e un altro con due.

Names.elimination Names.lean 104

Se la lista include davvero tutti e abbiamo escluso tutti gli altri candidati, possiamo identificare quello che rimane.

Network.aligns Network.lean 10

Nella rete di prova, la persona che decide se la squadra copre tutte le rotte è la stessa persona attraverso la quale devono passare tutte le rotte verso un terminal pubblico.

Network.one Network.lean 24

Segna entrambi i terminali come persone. C'è ancora una sola persona attraverso la quale devono passare tutte le strade.

Network.both\_teams Network.lean 36

Che una sola persona possa coprire tutti i percorsi. Anche gli altri possono riuscirci coprendo entrambi i terminali.

Network.weaker Network.lean 44

Anche con una sola persona su ogni percorso, entrambe le squadre in una divisione possono avere successo. I due requisiti differiscono per forza.

## 50

**Da quali punti deve passare ogni percorso?**

Specifica i punti che possiamo utilizzare lungo un percorso. Se esiste un percorso attraverso quella regione, possiamo studiare quali punti ogni percorso ha bisogno.

Route.start Routes.lean 19

Una regione che consente un percorso completo deve includere il suo punto di partenza.

Route.last Routes.lean 24

Una regione che consente un percorso completo deve includere anche la sua destinazione.

Route.relax Routes.lean 29

Allarga la regione e ogni percorso aperto prima rimane aperto.

Route.prepend Routes.lean 34

Aggiungi un passo davanti e includi il nuovo punto di partenza nella regione per fare un percorso più lungo.

Route.append Routes.lean 38

Due percorsi che si incontrano in una stessa regione formano anche un percorso in quella regione.

Route.plain Routes.lean 43

Rimuovere le restrizioni sui punti lungo il percorso e ogni percorso precedentemente aperto rimane aperto.

Route.paths Routes.lean 48

Se esiste un percorso, possiamo seguirlo quando ogni punto è consentito.

Route.tails Routes.lean 53

Da ogni punto lungo un percorso autorizzato possiamo proseguire verso la destinazione originaria.

Route.trim Routes.lean 58

La rimozione di punti non raggiungibili da un punto di partenza precedente preserva questa parte del percorso attraverso l'attuale punto di partenza.

RouteOrder.closed Routes.lean 71

Se risalire ad un passo alla volta deve finire, non può continuare per sempre nemmeno a fare almeno un passo alla volta.

RouteOrder.lower\_of\_ne Routes.lean 80

Per andare da un punto A ad un altro punto B ci vuole almeno un passo.

RouteOrder.no\_loop Routes.lean 85

Se ogni ricerca all'indietro finisce, nessun numero positivo di passi può riportarci allo stesso posto.

## 51

**In quale ordine dobbiamo passare attraverso quei punti?**

Rintraccia un messaggio dal destinatario alla fonte. Se ogni percorso di ritorno da B passa attraverso C, allora C è più vicino alla sorgente di B o è B stesso.

RouteOrder.antisym Routes.lean 89

Supponiamo che ogni ricerca inversa debba fermarsi. Se possiamo risalire da A a B e da B ad A, devono essere la stessa posizione.

RouteOrder.minimal Routes.lean 95

Quando ogni ricerca retrospettiva finisce, ogni insieme non vuoto di punti candidati ha almeno uno da cui possiamo risalire a nessun altro candidato.

RouteOrder.self Routes.lean 108

Ogni percorso che inizia in un punto include quel punto.

RouteOrder.endpt Routes.lean 109

Tutte le rotte verso una data destinazione includono tale destinazione.

RouteOrder.transfer Routes.lean 111

Se un punto richiesto è diverso dal punto di partenza, rimane inevitabile dopo ogni primo passo.

RouteOrder.below Routes.lean 114

Se possiamo raggiungere la sorgente, possiamo anche raggiungere ogni punto che si trova su tutti i sentieri che ci conducono ad essa.

RouteOrder.comesAfter Routes.lean 117

Ogni percorso verso la sorgente passa attraverso A. Ogni percorso da A alla sorgente passa attraverso B. Quindi anche il percorso originale deve passare attraverso B.

RouteOrder.if\_children Routes.lean 120

Prima di raggiungere la fonte, se un punto è inevitabile dopo ogni possibile primo passo, è già inevitabile.

RouteOrder.compare Routes.lean 127

I punti di ogni percorso da un dato luogo alla sorgente hanno un ordine. Almeno uno dei due si trova su ogni percorso dall'altro alla fonte.

RouteOrder.nearest Routes.lean 142

Da qualsiasi gruppo non vuoto di punti inevitabili condivisi possiamo scegliere quello più vicino alla sorgente. Tutti gli altri devono attraversarlo per raggiungere la fonte.

## 52

**Quando le riunioni a coppie implicano che una persona sia presente per tutto il tempo?**

Contare solo i punti contrassegnati come persone in anticipo. I percorsi possono condividere una macchina senza condividere una singola persona.

Bottleneck.flip Bottleneck.lean 25

Se i percorsi da A e B condividono un punto inevitabile, lo scambio di A e B conserva questo fatto.

Bottleneck.backwards Bottleneck.lean 29

Se i segni su due percorsi non si sovrappongono, lo scambio dei percorsi li lascia disgiunti.

Bottleneck.consolidate Bottleneck.lean 35

Supponiamo che ogni possibile passo indietro da questa parte condivida una persona inevitabile con l'altra parte. Possiamo trovare una persona che entrambe le parti devono già attraversare.

Bottleneck.advance Bottleneck.lean 48

Se i lati non hanno nessuna persona inevitabile in comune, un lato ancora corto della fonte può fare almeno un passo indietro e mantenere quella proprietà.

Bottleneck.lift Bottleneck.lean 55

Supponiamo che due percorsi non condividano persone. Se il punto che vogliamo aggiungere non condivide alcuna persona con l'altro percorso, possiamo aggiungere tranquillamente quel passaggio.

Bottleneck.base Bottleneck.lean 63

Quando un'estremità è già la fonte e le due parti non condividono una persona inevitabile, possiamo scegliere direttamente due percorsi che non condividono persone.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Se ogni ricerca all'indietro finisce, due parti senza una persona in comune inevitabile hanno percorsi completi che non condividono nessuno.

Bottleneck.pair\_iff Bottleneck.lean 92

Ogni coppia di percorsi tracciati dai due destinatari condivide una persona esattamente quando c'e' una persona che nessuna delle due parti puo' evitare.

Bottleneck.common Bottleneck.lean 113

Dato un'origine e un destinatario, supponiamo che ogni ricerca all'indietro finisca e ogni coppia di percorsi completi condivida una persona. Tra le persone su ogni rotta, esattamente una e' la piu' vicina alla fonte.

Bottleneck.from\_gate Bottleneck.lean 130

Se c'è una persona su ogni percorso, ovviamente due percorsi incontreranno quella persona.

Bottleneck.criterion Bottleneck.lean 133

Sotto le nostre condizioni di rete, testare se ogni coppia di percorsi condivide una persona equivale a testare un unico messaggero comune più vicino alla sorgente.

Bottleneck.failure Bottleneck.lean 139

Se nessuna persona è su ogni percorso attraverso la rete, possiamo scegliere due percorsi che non condividono persone.

## 53

**Tracciare le differenze in ciò che riceviamo indietro al mittente**

Metti insieme tutti i messaggi dei destinatari. Se gli input determinano le uscite, una differenza nelle uscite porta a una differenza a monte.

Transmission.trace\_change Transmission.lean 22

In una rete in cui gli input determinano i risultati a valle, diversi record al destinatario ci permettono di tracciare un percorso di differenze fino alla fonte.

Transmission. carries\_difference Transmission.lean 40

Se i record a valle distinguono due prove, il record in ogni postazione inevitabile deve distinguerli anche.

Transmission.clarity Transmission.lean 46

Se le registrazioni ricevute distinguono tutti i casi, la registrazione in qualsiasi posto comune a ogni rotta li distingue anche tutti.

Transmission.source\_clear Transmission.lean 54

Se i registri ricevuti distinguono tutti i casi, anche il registro alla fonte li distingue tutti.

Transmission.read\_together Transmission.lean 58

In queste condizioni la fonte e il post condiviso possono rispondere alle stesse domande sì o no sui trial dai loro record.

Transmission.source Transmission.lean 91

Nelle condizioni di rete completa c'è una fonte comune unica. È presente in ogni caso e le sue registrazioni distinguono tutti i processi.

Transmission.channel Transmission.lean 97

Per una tale fonte c'è esattamente un posto umano più vicino comune a ogni percorso. Essa occupa un posto diverso dalla fonte e distingue altrettante prove.

Transmission.combined Transmission.lean 104

Portare i due argomenti in una rete identifica sia la fonte comune unica che il post condiviso più vicino ad essa.

Transmission.no\_visibility Transmission.lean 111

Se i registri a valle non riescono a distinguere tutte le prove, possiamo dare un esempio in cui la fonte distingue prove che l'inevitabile post non può.

## 54

**Combinare liste di un numero infinito di persone**

Inizia con un metodo matematico generale. Aggiungere una persona alla volta e consentire la combinazione di qualsiasi catena di elenchi annidati.

Chain.le\_self Chain.lean 26

Tutti quelli su una lista appartengono a quella lista.

Chain.antisym Chain.lean 28

Se ciascuno dei due elenchi contiene l'altro, elencano le stesse persone.

Chain.trans Chain.lean 31

Tutti quelli della lista A sono sulla lista B. Tutti quelli della lista B sono sulla lista C. Quindi tutti quelli della lista A sono nella lista C.

Chain.member Chain.lean 34

Combina le persone da diversi elenchi e ogni elenco originale è contenuto in quello combinato.

Chain.extend Chain.lean 50

Aggiungere una persona scelta mantiene tutti quelli che sono già nella lista.

Chain.compareWith Chain.lean 52

Confronta qualsiasi fase con una fase che soddisfa la regola per l'aggiunta di una persona alla volta. L'altro stadio o si inserisce dentro di esso o contiene già il suo passo successivo.

Chain.tight Chain.lean 72

Ogni palco costruito secondo le specifiche soddisfa la regola per aggiungere una persona alla volta.

Chain.tower Chain.lean 102

Le liste coltivate nel modo specificato possono essere confrontate. Di due, uno deve contenere l'altro.

Chain.top Chain.lean 108

Scegliere una persona nuova ogni volta che manca qualcuno e permettere di combinare le liste annidate. Alla fine possiamo includere tutti.

Chain.induction Chain.lean 120

Supponiamo che una proprietà sia valida per l'elenco vuoto, sopravviva aggiungendo qualsiasi persona e sopravvive combinando elenchi annidati. Allora vale per la lista di tutti.

## 55

**Quanto implicano insieme tre regole di voto?**

Altri voti sì non possono far male. Invertire ogni voto invertira' il risultato. Contare prima le righe e prima le colonne dà la stessa risposta su ogni tavola quadrata.

Selection.endpoints Selection.lean 31

Se più voti sì non possono danneggiare e invertire tutti i voti invertisce il risultato, il rifiuto unanime perde e l'approvazione unanime vince.

Selection.exclusive Selection.lean 36

In base a queste due regole, due squadre senza membri comuni non possono portare avanti la proposta da sole.

Selection.no\_split Selection.lean 40

Quando tutte e tre le regole di voto valgono, due squadre che perdono separatamente perdono anche insieme.

Selection.chain\_limit Selection.lean 68

Prendi una catena di squadre perdenti annidate di qualsiasi lunghezza. Le tre regole garantiscono che anche la squadra combinata perde.

Selection.single Selection.lean 86

Anche con un numero infinito di votanti, le tre regole assicurano che qualcuno possa sostenere la proposta con un solo voto.

Selection.individual Selection.lean 95

Supponiamo che più voti sì non possano fare male e invertire ogni voto inverta il risultato. Se una persona può vincere da sola, la proposta deve perdere senza quella persona.

Selection.identity Selection.lean 106

Se il risultato di ogni voto corrisponde sempre sia al voto di A che al voto di B, A e B devono essere la stessa persona.

Selection.exactly\_one Selection.lean 109

Insieme le tre regole danno un unico elettore decisivo. Il risultato concorda sempre con la risposta di quella persona.

Selection.point\_laws Selection.lean 114

Scegliere un votante decisivo in anticipo e prendere la risposta di quella persona come risultato soddisfa davvero tutte e tre le regole.

Selection.as\_point Selection.lean 117

Se una regola è in accordo con il voto di una persona in ogni scheda di voto, è la stessa funzione di leggere direttamente quel voto.

Selection.characterization Selection.lean 122

Le tre condizioni di voto insieme equivalgono ad avere esattamente un elettore il cui voto determina sempre il risultato.

Selection.no\_anonymous Selection.lean 132

Con due persone distinte, non possiamo mantenere tutte e tre le condizioni e anche insistere sul fatto che scambiare due voti non cambia mai il risultato.

## 56

**Cosa può cambiare se abbandoniamo una regola?**

Controllare le tre condizioni su piccoli esempi. Poi chiedete separatamente di aiutare tutti insieme e di aiutare ogni persona individualmente.

Choices.more\_mono Choices.lean 19

Quando una maggioranza di tre già approva, un altro voto sì non può causare una perdita.

Choices.more\_dual Choices.lean 25

Invertite tutti e tre i voti e anche il risultato della maggioranza si inverte.

Choices.table\_result Choices.lean 33

Sullo stesso tavolo quadrato di tre persone, chi prende prima la maggioranza di fila vince e chi prima la maggioranza di colonna perde.

Choices.without\_exchange Choices.lean 36

Il voto a maggioranza tra tre rispetta le prime due regole. Senza la regola delle righe e delle colonne, una persona non deve decidere l'esito.

Choices.without\_dual Choices.lean 46

Basta un voto favorevole. Più voti sì non possono fare male e file e colonne sono d'accordo, ma invertire tutti i voti può mantenere il risultato invariato. Nessun votante deve decidere.

Choices.without\_mono Choices.lean 62

Prendi sempre l'opposto di un voto particolare. Questo rispetta l'inversione e l'ordine di conteggio, ma più voti sì possono fare male. La regola non copia il voto di nessuno.

Choices.common Choices.lean 82

Supponiamo che il successo per tutti insieme segua le tre regole e che nessun singolo beneficiario abbia due squadre di successo disgiunte. Una sola persona decide quindi il successo di ciascun beneficiario.

Choices. joint\_can\_hide\_backups Choices.lean 99

Anche quando il successo di tutti insieme dipende da una sola persona, un beneficiario particolare può avere altri aiutanti. Controllare "tutti insieme" e "ogni persona" separatamente.

## 57

**Chi incontriamo su ogni sentiero?**

Una squadra ha successo quando ogni percorso completo incontra almeno un membro della squadra.

Cuts.increasing Cuts.lean 23

Una volta che una squadra copre tutte le rotte di trasmissione, aggiungendo altre persone, ogni rotta rimane coperta.

Cuts.presence Cuts.lean 28

Dato un destinatario e una fonte raggiungibile, qualcuno può coprire ogni percorso da solo esattamente quando quella persona è su ogni percorso.

Cuts.all\_or\_none Cuts.lean 40

Se una squadra fallisce, le persone rimanenti devono avere successo. Questa condizione equivale a richiedere ad ogni coppia di percorsi di condividere una persona.

Cuts.sole Cuts.lean 61

Tutti tranne una data persona falliscono anche insieme esattamente quando c'è un percorso che non incontra nessun altro messaggero.

Cuts.exact\_person Cuts.lean 76

Il successo di una squadra dipende solo dal fatto che una persona particolare si unisca esattamente quando ogni percorso incontra quella persona e almeno un percorso incontra solo quella persona.

Cuts.dual\_point Cuts.lean 89

In una rete con una radice in cui il tracciamento all'indietro finisce sempre, esattamente un lato di ogni divisione ha successo se e solo se qualcuno è su ogni percorso ed è l'unica persona su almeno un percorso.

Cuts.coincide Cuts.lean 103

Per queste regole sulla copertura dei percorsi, se esattamente una parte riesce in ogni divisione, tutte e tre le condizioni di voto sono già valide.

Cuts.no\_second Cuts.lean 111

Se esattamente una parte riesce in ogni divisione, due persone distinte non possono coprire tutte le rotte da sole.

## 58

**Essere in grado di aiutare ed essere disposti ad aiutare**

Ci sono due modi per utilizzare un buono. Innanzitutto specificare cosa si può fare e quanto costa. Poi confrontare le scelte sotto diversi modi di punteggio.

Gift.singles Gift.lean 23

Se i nomi non fanno alcuna differenza per il punteggio, due eventuali risultati a beneficio di una sola persona dovrebbero avere punteggi uguali.

Gift.strict\_iff Gift.lean 31

Supponiamo che tutti i singoli beneficiari contino allo stesso modo e che aiutare una persona in più migliori sempre il risultato. Un'alternativa è meglio che aiutare una sola persona quando aiuta almeno due.

Gift.capacity Gift.lean 57

Secondo le regole di voto, se ogni persona manca di una squadra di supporto indipendente, esattamente un partecipante può portare il successo a tutti da solo ed è necessario per ogni squadra di successo.

Gift.outcome Gift.lean 74

Se il partecipante chiave può beneficiare tutti da solo e sceglie di rinunciare alla propria parte, esattamente le altre persone beneficiano.

Gift.offered Gift.lean 78

Sotto questi presupposti di abilità e punteggio, c'è una persona chiave unica che può trasferire il loro beneficio ad altri. Il risultato migliora solo quando ne beneficiano almeno altri due.

Gift.still\_more Gift.lean 90

Dare a una persona particolare punti extra può ancora preservare la regola che mantenere tutti i destinatari attuali e aggiungere uno in più migliora il risultato.

Gift.reversal Gift.lean 101

Per gli stessi due usi del voucher, dare peso aggiuntivo solo a se stessi può invertire la preferenza pur continuando a valutare ogni destinatario aggiuntivo.

Roster.sample Roster.lean 10

Con abbastanza oggetti distinti in una lista, possiamo abbinare ciascuno di un dato numero di etichette a un oggetto diverso.

Roster.expand Roster.lean 25

Se possiamo abbinare ogni persona in A con una persona diversa in B, allora B ha spazio per almeno tante persone come A.

Roster.capacity\_of Roster.lean 29

Se tutti si adattano a un insieme finito di posti separati, c'è un conteggio esatto. Possiamo elencare che molte persone e non di più.

Roster.finite\_score Roster.lean 41

Per ogni popolazione finita c'è un modo di punteggiare che ignora i nomi e le ricompense aiutando un'altra persona mantenendo tutti i destinatari precedenti.

Roster.test\_case Roster.lean 81

Dare a tre persone le stesse opzioni per riscattare un buono. Due modi di valutare un destinatario aggiuntivo possono ancora essere in disaccordo sull'abbandono del voucher.

## 59

**La tempistica di un messaggio e la vita del suo mittente**

Due prove hanno input identici e risposte diverse. Al posto inevitabile la persona deve parlare di persona mentre è viva.

History.view\_iff History.lean 54

Due record concordano fino a un momento quando coincidono in ogni momento a o prima di quel momento.

History.causal History.lean 62

Se gli input fino a ciascun momento determinano i risultati fino a quel momento, l'intera cronologia degli input determina l'intero risultato.

History.lost\_signal History.lean 68

In una postazione riservata a una persona vivente che parla di persona, nessun messaggio esce al momento in cui quella persona è morta.

History.silent History.lean 74

Supponiamo che i record precedenti concordino, la persona rimane morta per tutto l'intervallo successivo e nessuno può inviare un messaggio al suo posto. Le registrazioni al posto concordano ancora in entrambe le prove.

History.living\_window History.lean 85

Se le risposte precedenti concordano ma le nuove risposte differiscono, e la differenza deve passare attraverso un post in cui solo una persona vivente può parlare di persona, quella persona era viva per almeno un momento nel mezzo.

History.actual\_again History.lean 94

Collegare una morte confermata con un momento successivo in cui la stessa persona e' ancora viva. Questo ci dà la sequenza della vita dopo la morte.

History.same\_bearer History.lean 101

In condizioni di rete completa, supponiamo che la stessa persona inevitabile sia davvero morta. Una nuova risposta che soddisfa le condizioni per un discorso personale implica che la persona era di nuovo viva entro l'intervallo indicato.

History.next\_slot History.lean 110

Se l'intervallo di tempo si restringe al solo intervallo successivo, l'attività in questione si svolge in quell'intervallo.

History.fresh\_origin History.lean 117

In una rete in cui i punti a valle non possono cambiare senza causa o vedere il futuro, una differenza nelle nuove risposte deve riflettere una nuova differenza alla fonte.

## 60

**Test di risposte preregistrate e in diretta**

Un terminale è collegato a un solo palo di trasmissione. Cambiare il cablaggio può lasciare l'uscita invariata, quindi i registri da soli possono portarci a identificare la persona sbagliata come inevitabile.

Relay.src Relay.lean 34

Con il cablaggio nell'esperimento del relè, ogni punto conduce alla stessa fonte che non dipende da nessun altro punto.

Relay.graph Relay.lean 43

Questo cablaggio soddisfa le tre condizioni. Tracciando le estremità all'indietro, i rami possono riunirsi e l'intero diagramma è collegato.

Relay.gate Relay.lean 52

Il messaggero collegato al terminale si trova su ogni percorso completo.

Relay.short Relay.lean 63

Per ogni terminale possiamo dare un percorso completo con solo tre punti, il terminale, la persona connessa ad esso e la fonte.

Relay.unique\_gate Relay.lean 69

Segui il percorso più breve. Nessun messaggero diverso da quello collegato al terminale può essere su ogni rotta.

Relay.first Relay.lean 77

Questo messaggero è il messaggero comune più vicino alla fonte.

Relay.signal Relay.lean 91

Inviare un segnale al momento scelto e la registrazione del segnale distingue i due valori di ingresso.

Relay.echo Relay.lean 96

Se la ricezione non può precedere l'invio e due registri di invio concordano fino a un determinato momento, la consegna ritardata non può creare una differenza precedente.

Relay.causalPast Relay.lean 106

Quando un messaggio viene inviato al momento o prima della ricezione, questo esperimento di relè non utilizza alcun input prima che esista.

Relay.laws Relay.lean 117

Se l'invio precede la ricezione o si verificano insieme, l'esperimento di relè soddisfa tutte le condizioni di rete elencate qui.

## 61

**In che modo la differenza di orario influisce sul nostro giudizio?**

Usare intervallo 0 per la vita prima della morte e intervallo 1 per la morte. Confrontare le spiegazioni di un messaggio ricevuto solo nell'intervallo 2.

Relay.original Relay.lean 128

La fonte nell'esperimento è presente in ogni caso e il suo record distingue tutti i casi.

Relay.channel Relay.lean 131

L'inevitabile posta occupa un punto diverso dalla fonte e trasmette informazioni sufficienti per distinguere ogni caso.

Relay.chosen\_iff Relay.lean 135

Una persona è il primo intermediario ineludibile che cerchiamo se e solo se la connessione passa effettivamente attraverso quella persona.

Relay.timing Relay.lean 141

In questo esperimento una nuova risposta richiede l'invio dopo il taglio originale e la ricezione entro la nuova scadenza. Anche queste condizioni sono sufficienti.

Relay.involved Relay.lean 170

Ogni post umano fornisce il suo output allo stesso tempo. Richiedere che parlino solo i vivi equivale quindi a chiedere che tutte queste persone siano vive quando inviano.

Cases.died Cases.lean 26

In entrambi i calendari la persona che abbiamo scelto era viva prima e morta il primo giorno.

Cases.recovered Cases.lean 30

In questi calendari il cambiamento per un successivo ritorno alla vita determina esattamente se la persona scelta vive di nuovo.

Cases.still Cases.lean 39

Nel calendario senza ritorno alla vita, quella persona rimane morta dal primo giorno in poi.

Cases.old Cases.lean 57

Una registrazione fatta in anticipo permette alla persona di vivere di nuovo in seguito o di rimanere morta per sempre. Entrambi i casi si adattano all'esperimento.

Cases.newTrial Cases.lean 62

Anche l'alternativa in cui la persona vive di nuovo e dà una nuova risposta in quel momento soddisfa tutte le condizioni.

Cases.late\_but\_old Cases.lean 67

L'assenza di ritardo nella consegna della registrazione precedente la rende una nuova risposta nel senso di registrazioni precedenti identiche seguite da risposte diverse.

## 62

**Come funziona una sceneggiatura scelta in anticipo?**

Manda un numero all'inizio. Un sistema automatico lo usa per selezionare una risposta. Questa costruzione consente qualsiasi tabella di ricerca e lascia aperta la sua fattibilità nel mondo reale.

Archive.coding Archive.lean 38

Metti un marcatore di formato comune su ogni archivio pubblico e potremo ancora dire quali contenuti originali erano gli stessi.

Archive.key\_read Archive.lean 42

Date ad ogni prova un suo numero. Leggendola una volta distingue le prove.

Archive.read Archive.lean 47

Se i documenti pubblici erano distinti fin dall'inizio, l'applicazione dello stesso formato di pubblicazione li mantiene distinti.

Archive.key\_iff Archive.lean 51

In questa costruzione due prove diverse possono avere storie identiche alla fonte o al post chiave solo prima che il numero venga inviato.

Archive.causal\_iff Archive.lean 67

Possiamo pubblicare tutti i record in tempo senza usare le informazioni future in anticipo esattamente quando prove diverse hanno risultati identici prima che arrivi il numero.

Archive.laws Archive.lean 89

Quando le prove hanno registrazioni distinte e nessuna differisce prima che arrivi il numero, il nostro sistema soddisfa tutti i requisiti per la rete.

Archive.role Archive.lean 99

Il sistema predisposto ha ancora una fonte comune valida e un post inevitabile che trasmette tutte le informazioni distintive.

Archive.active Archive.lean 105

Finché tutti sono vivi quando il numero viene consegnato, la pubblicazione automatica successiva rispetta la regola che le persone parlano di persona solo quando sono vive.

Archive.fresh\_iff Archive.lean 112

Con l'ordine temporale corretto, una nuova differenza appare esattamente quando il numero esce dopo il taglio originale e i registri pubblici differiscono dalla nuova scadenza.

## 63

**Quanto tempo un record pubblico abbiamo bisogno?**

Senza un limite indipendente su quando è stata scelta la sceneggiatura, possiamo mantenere ogni messaggio pubblico esattamente lo stesso e dare ancora risultati opposti per la vita.

Archive.recordable Archive.lean 147

Supponiamo che ogni prova abbia un registro pubblico distinto. Se assegniamo numeri all’inizio, possiamo consegnare quei record esatti indipendentemente dal fatto che la persona torni in seguito in vita.

Archive.no\_public\_test Archive.lean 155

Lasciate che il copione sia scelto in anticipo e anche un documento pubblico di qualsiasi lunghezza può adattarsi a due calendari opposti di vita. Entrambi superano i controlli della rete.

Archive.compatible\_live Archive.lean 163

Alcuni racconti che divergono solo in seguito possono anche provenire da una persona che è tornata in vita e risponde immediatamente. Queste rispecchiano le condizioni per una risposta veramente nuova.

Archive.remove\_duplicates Archive.lean 171

Trattare i registri pubblici identici come un'unica uscita. Ogni processo originale può ancora recuperare la sua registrazione completa.

Archive.nobody Archive.lean 184

In una storia di due persone, una muore e rimane morta mentre l'altra rimane viva. Nessuno vive di nuovo dopo la morte.

Archive.stronger\_target Archive.lean 194

Se permettiamo che si agisca in anticipo, anche una registrazione che segua un percorso personale specifico non può garantire alcuna affermazione più forte che richieda che qualcuno viva di nuovo dopo la morte.

Archive.existence\_only Archive.lean 202

Se una rivendicazione richiede che almeno una persona viva di nuovo dopo la morte, la semplice esistenza di qualcosa non può stabilirla in ogni dominio non vuoto e in ogni calendario della vita.

Archive.both\_signs Archive.lean 209

Nello stesso dominio non vuoto possiamo disporre che qualcuno viva di nuovo dopo la morte o che nessuno lo faccia.

Archive.all\_logs Archive.lean 217

Se permettiamo la scelta anticipata di uno script e tabelle di ricerca illimitate, ogni serie di record pubblici permette risultati opposti per la vita. Questo include le registrazioni ripetute.

## 64

**Cosa può escludere lo stesso messaggio?**

Fissare il record pubblico differisce dal fissare i record completi in ogni punto. Anche quest'ultimo può lasciare la vita successiva inquieta.

Cases.fresh Cases.lean 70

L'esempio di una risposta in loco soddisfa il requisito di registrazioni precedenti identiche e di nuove risposte diverse il secondo giorno.

Cases.same\_visible\_history Cases.lean 73

Una registrazione precedente e una risposta sul posto possono utilizzare lo stesso cablaggio e fornire registrazioni identiche in ogni terminale pubblico in ogni momento.

Cases.output\_is\_sensitive Cases.lean 79

Anche le risposte che riflettono accuratamente due input diversi possono essere state registrate in anticipo.

Cases.both Cases.lean 86

Fissa i nomi, i percorsi e tutti i messaggi nella rete. Abbiamo ancora un calendario in cui la persona vive di nuovo e un altro in cui la persona non lo fa mai.

Cases.even\_identified Cases.lean 94

Anche se la stessa persona ricopre i ruoli di fonte e messaggero, la registrazione precedente permette ancora entrambi gli esiti per la vita.

Cases.strong\_independence Cases.lean 100

Tutte queste condizioni strutturali, unite a una morte confermata, non garantiscono né un successivo ritorno alla vita, né una continua assenza di vita.

Cases.stronger Cases.lean 108

Se un'affermazione più forte richiede che la persona scelta viva di nuovo dopo la morte, le condizioni condivise da questi esperimenti non possono neppure garantire quella affermazione più forte.

Cases.from\_existence Cases.lean 113

In questo modello il semplice fatto di un dominio non vuoto non può certamente stabilire affermazioni che anche le condizioni sperimentali più forti non riescono a stabilire.

Cases.next\_life Cases.lean 120

Supponiamo che solo questa persona possa parlare di persona al posto di lavoro, che la persona muoia il primo giorno e che un'autentica nuova risposta appaia il secondo giorno. La persona e' viva il secondo giorno.

## 65

**In quale giorno la persona è la prima a tornare in vita?**

Testare una risposta automatica, con una persona che ricopre due ruoli e gli stessi record sotto diversi cablaggi separatamente. La data ha ancora bisogno di prove per entrambi i limiti.

Cases.realized Cases.lean 128

Possiamo scrivere un esempio matematico concreto dell'argomento condizionale sopra. Le sue premesse si incastrano.

Cases.machine Cases.lean 131

Lasciare che una macchina risponda dopo che la persona è morta e anche una risposta veramente nuova in seguito non dà alcuna garanzia che la persona fosse di nuovo viva.

Cases.no\_identification Cases.lean 139

Conservate l'esperimento completo, la morte e la nuova risposta. Una persona può compilare sia la fonte che il post, oppure due persone possono compilarli separatamente.

Cases. same\_records\_different\_gate Cases.lean 148

Mantieni i messaggi in ogni punto e cambia solo il cablaggio. Una persona diversa può diventare colui attraverso il quale ogni percorso deve passare.

Calendar.unique\_time Calendar.lean 19

Dopo una morte, due date diverse non possono essere entrambe il primo giorno di risurrezione.

Calendar.interval Calendar.lean 22

Per stabilire un primo ritorno in un dato giorno, escludere la vita nel periodo intermedio e confermare la vita entro quel giorno. Insieme anche questi sono sufficienti.

Calendar.third\_iff Calendar.lean 34

Contiamo il giorno della morte come primo giorno. Un primo ritorno il terzo giorno significa esattamente che la persona è ancora morta il secondo giorno e viva il terzo giorno.

Calendar.date Calendar.lean 48

Se la persona è morta in ogni giorno precedente nell'intervallo e una nuova risposta che richiede che la persona sia verificata alla scadenza, possiamo identificare il primo giorno di vita.

Calendar.inclusive Calendar.lean 56

Combina la morte, l'assenza continua di vita il secondo giorno, una nuova risposta il terzo giorno e la regola che richiede una risposta personale in una sola rete. Abbiamo un primo ritorno al terzo giorno e un periodo di vita dopo la morte.

## 66

**Con quale precisione una risposta fresca fissa il giorno?**

Tieni le risposte fisse e cambia solo il calendario della vita. Trova le voci che devono dire "vivo" e quelle che possono rimanere vuote.

Calendar.dies Calendar.lean 73

Qualunque sia la data di ritorno dopo il primo giorno che scegliamo per questo calendario, il primo giorno corrisponde alla definizione di essere morti.

Calendar.when Calendar.lean 76

Su un calendario in cui la vita riprende e continua da un dato giorno, quello è davvero il primo giorno di ritorno alla vita.

Calendar.test\_at Calendar.lean 84

Se la persona ritorna al momento dell'invio e invia al momento del ricevimento, la morte, il discorso personale e la trasmissione possono tutti soddisfare le condizioni in questo tipo di esperimento.

Calendar.any\_time Calendar.lean 91

Mantenere la nuova risposta e tutti i dati di invio fissi. Il primo ritorno alla vita può avvenire in qualsiasi giorno successivo al primo giorno fino al giorno della risposta.

Calendar.fixed\_data Calendar.lean 98

La stessa risposta al terzo giorno si adatta sia a una restituzione al secondo giorno che a una prima restituzione al terzo giorno.

Calendar.actual\_third Calendar.lean 106

Un esempio concreto è la morte il primo giorno, nessuna vita il secondo giorno, una nuova risposta il terzo giorno e un primo ritorno quel giorno. Queste condizioni possono reggere insieme.

Coverage.sound Coverage.lean 26

"Una persona può parlare solo quando è viva" richiede esattamente che ogni momento di parola personale sia contato tra i momenti della vita.

Coverage.range Coverage.lean 31

Dati i tempi conosciuti per essere vivi e l'intervallo di vita possibile, i calendari consentiti si trovano esattamente tra questi limiti e includono ogni giorno di discorso personale.

Coverage.extremes Coverage.lean 38

Ogni volta che le condizioni hanno una soluzione, sia il più piccolo che il più grande insieme possibile di giorni vivi danno calendari validi.

Coverage.complete Coverage.lean 47

Non importa quante date nominiamo, per verificare se gli stati richiesti rispettano ogni calendario consentito dobbiamo solo controllare i due calendari estremi.

## 67

**Fino a che punto possiamo estendere il record di attività?**

Confronta chiedere ogni intervallo con chiedere molte volte o anche infinite volte.

Coverage.forced Coverage.lean 57

Senza altre leggi sulla vita, un giorno è garantito per essere un giorno di vita esattamente quando il record esistente o confermato discorso personale lo richiede.

Coverage.excluded Coverage.lean 61

Quando i vincoli si combinano, la persona deve essere morta in un dato giorno esattamente quando l'intervallo di vita consentito lo esclude.

Coverage.after\_iff Coverage.lean 65

Per garantire la vita almeno una volta dopo un dato giorno, una registrazione o un discorso personale deve costringere almeno un giorno successivo ad essere un giorno di vita.

Coverage.finite\_limit Coverage.lean 74

Se le garanzie indipendenti e i messaggi personali si fermano a una data finita, possiamo sempre aggiungere un giorno successivo senza vita. La continuazione della vita per sempre rimane non provata.

Sequence.earlier Sequence.lean 15

Quando i record precedenti di due prove concordano in tutto, possiamo spostare il cutoff prima e la differenza successiva nelle risposte rimane ancora.

Sequence.forever Sequence.lean 21

La morte, la continua assenza di vita il giorno dopo, un ruolo personale richiesto e risposte genuinamente nuove ogni giorno dal terzo giorno in poi sono sufficienti per stabilire la continuazione della vita giorno per giorno dal terzo giorno.

Sequence.past Sequence.lean 46

Un sistema che invia un solo segnale in un dato momento in ogni prova può operare interamente su informazioni già disponibili in ogni momento.

Sequence.laws Sequence.lean 53

Se tutte le prove hanno tempi di segnale distinti, questa disposizione a segnale singolo soddisfa le condizioni di rete.

Sequence.base Sequence.lean 67

Anche con un solo segnale per prova, possiamo avere una fonte comune e un inviato inevitabile che trasmette tutte le informazioni.

## 68

**Un flusso continuo di risposte e una vita continua**

Testare ogni giorno dal terzo giorno dà la più forte garanzia sul tempo. Per identificare la persona, ci servono ancora due documenti di autorizzazione sovrapposti.

Sequence.voice Sequence.lean 74

Queste prove soddisfano la regola del discorso personale se e solo se ogni oratore è vivo in ogni momento in cui quella persona potrebbe parlare.

Sequence.ask Sequence.lean 84

Confrontare una prova con un segnale precedente a una con un segnale successivo. Possiamo rilevare una nuova differenza quando il segnale precedente si spegne.

Sequence.repeated Sequence.lean 100

Disporre le prove in modo che sia possibile un segnale ogni giorno a partire dal terzo giorno. Possiamo quindi testare nuove risposte giorno dopo giorno.

Sequence.achieved Sequence.lean 106

Diamo un esempio concreto che soddisfa tutte le condizioni di rete con la morte il primo giorno, nessuna vita il secondo giorno e un test per nuove risposte ogni giorno dal terzo giorno.

Sequence.intermittence Sequence.lean 120

Anche infinite nuove risposte valide nei giorni tre, cinque, sette e così via lasciano spazio per un giorno senza vita nel mezzo.

Identification.utterance Identification.lean 20

Quando le prove differiscono di un solo intervallo e i precedenti record identici lasciano il posto a nuove risposte diverse, l'inevitabile posta effettivamente invia qualcosa in quell'intervallo in almeno una prova.

Identification. earlier\_source Identification.lean 38

In questa rete deterministica, verificare che i record precedenti concordino in tutta la rete equivale a verificare solo i record precedenti alla fonte comune.

Identification.listed Identification.lean 46

Se solo le persone elencate possono inviare messaggi, la persona al posto inevitabile nell'intervallo della nuova risposta deve figurare nell'elenco.

Identification.identify Identification.lean 54

Due intervalli danno nuove risposte. Se la stessa persona ricopre sempre lo stesso posto e solo un candidato si trova su entrambe le liste di persone idonee, possiamo identificare quella persona.

## 69

**Come possono due test identificare B?**

Dopo l'argomento generale per l'identificazione di una persona, controllare tre candidati fissi uno per uno. Un elenco ci dice chi è idoneo. Dobbiamo ancora stabilire chi ha agito.

Identification.named\_date Identification.lean 63

Usa la rete e le due repliche per identificare il post comune e la persona che lo detiene. Aggiungi morte confermata, nessuna vita il secondo giorno e la regola del discorso personale per stabilire un primo ritorno il terzo giorno.

Identification. named\_series Identification.lean 81

Anche richiedere un test per nuove risposte in ogni intervallo dal terzo giorno. Poi la vita continua per la stessa persona identificata dai due elenchi.

Lists.overlap Lists.lean 38

Solo B può figurare nelle liste delle persone ammissibili in entrambi gli intervalli.

Lists.not\_single Lists.lean 41

Ogni elenco ha due persone idonee. Nessuna delle due liste identifica un candidato unico.

Lists.past Lists.lean 46

L'esperimento su tre persone non usa mai informazioni che arrivano solo in seguito.

Lists.laws Lists.lean 56

Questo particolare diagramma di cablaggio per tre persone soddisfa tutte le condizioni per la trasmissione.

Lists.pin Lists.lean 69

In questo dispositivo, ogni volta che un palo umano invia un segnale, il cablaggio identifica il palo B e il tempo assegnato a tale prova.

Lists.access Lists.lean 79

Ogni output personale proveniente dal dispositivo soddisfa i requisiti di idoneità al momento in cui si verifica.

Lists.personal Lists.lean 84

Con B al comando, ogni uscita umana dal dispositivo avviene mentre la persona responsabile è viva.

Lists.before Lists.lean 89

Nell'esempio B era vivo prima, morto il primo giorno e ancora morto il secondo giorno.

## 70

**Fare i turni come controesempio alla precedente definizione di tempo**

Controlla prima l'esempio delle tre persone, poi confronta il calendario della vita con il libro precedente. Il confronto impone le interpretazioni precedenti separatamente.

Lists.repeated Lists.lean 92

In ogni intervallo dal terzo giorno in poi possiamo trovare due processi con storie identiche fino a quel punto e risposte diverse in seguito.

Lists.realized Lists.lean 110

Nell'esempio che abbiamo costruito, troviamo un unico primo post inevitabile e identifichiamo B come suo titolare. Stabiliamo che B ritorna in vita il terzo giorno e rimane in vita il quarto giorno.

Lists.continued Lists.lean 116

Lo stesso esperimento su tre persone soddisfa anche le condizioni per continuare il test ogni giorno. Questo stabilisce la continuità della vita dal terzo giorno in poi.

Lists.relay Lists.lean 124

Che A e C si alternino. Una persona vivente e autorizzata invia ancora ogni messaggio, mentre B può rimanere morto per tutto il tempo.

Comparison.exact17 Comparison.lean 28

Secondo la lettura adottata nel libro precedente, il punto 17 equivale a un primo ritorno alla vita secondo la natura umana al terzo giorno.

Comparison.transport17 Comparison.lean 36

Una volta che abbiamo messo in relazione la persona e il giorno della morte esplicitamente, il punto 17 del libro precedente e il primo ritorno del terzo giorno del nuovo calendario si implicano a vicenda.

Comparison.pattern17 Comparison.lean 41

Il libro precedente richiede già che la vita continui. Una volta che l'elemento 17 si mantiene, questo stabilisce lo stato di ogni giorno dopo la morte.

Comparison.projection Comparison.lean 56

Confronta il calendario della vita con il giorno della morte. Qualsiasi calendario che si adatti al punto 17 può anche adattarsi a un esempio del libro precedente in cui si tengono tutti i 31 punti. Questo risultato riguarda solo quella colonna.

Comparison.instantiates Comparison.lean 68

L'esempio con vita continuata dal terzo giorno corrisponde alla colonna di tempo di un modello nel libro precedente che soddisfa tutti i 31 elementi.

## 71

**Confronto con la voce 17 del volume precedente**

Controlla solo il calendario della vita dal giorno della morte. Dobbiamo ancora fornire le altre condizioni del libro precedente separatamente.

Comparison.never Comparison.lean 73

Il calendario senza ritorno alla vita non si adatta al punto 17 del libro precedente.

Comparison.old\_independent Comparison.lean 77

Lo stesso messaggio registrato e la stessa persona possono essere inseriti in due calendari. Uno corrisponde alla colonna di tempo dell'esempio completo precedente. L'altro fallisce anche il punto 17.

Comparison. fresh\_independent Comparison.lean 87

Anche quando si stabilisce una nuova risposta e un vero ritorno alla vita dopo la morte, la prima data può variare. Un calendario soddisfa le condizioni di tempo precedenti e un altro non le soddisfa.

Comparison.alternative Comparison.lean 102

Una volta trovata la persona e l'ora, confermi l'assenza di vita il secondo giorno e una nuova risposta personale il terzo giorno. Il punto 17 segue sotto la lettura precedente.

Comparison.nonvacuous Comparison.lean 111

Un insieme valido di dati soddisfa davvero tutti questi requisiti aggiuntivi. La conclusione è valida senza alcuna contraddizione tra le condizioni.

Comparison.complete\_time Comparison.lean 121

Con nuove risposte ogni giorno e gli altri requisiti in atto, il calendario può adattarsi a un modello precedente completo. L'esempio precedente fornisce ancora le altre colonne.

Comparison.gaps\_matter Comparison.lean 132

Anche con un primo riscontro al terzo giorno, il calendario con intervalli tra giorni alternati di risposte non soddisfa il precedente requisito di continuità. Non si adatta alla lettura completa del punto 17.

Comparison.read\_day Comparison.lean 143

Scegli una data di inizio e una persona. Con un'autentica corrispondenza tra i calendari, potremo verificare l'affermazione sul primo ritorno attraverso di loro.

## 72

**Tornando al presupposto che qualcosa esiste**

In qualsiasi dominio non vuoto possiamo riempire due calendari opposti della vita se le altre condizioni matematiche lasciano il calendario libero.

Comparison.named\_route Comparison.lean 150

Lasciamo aperto quale ruolo sia decisivo. Dalla rete, dai due elenchi delle qualifiche e dalla nuova risposta, deduciamo chi si assume il compito e che il primo recupero avviene il terzo giorno. Identificare questa persona con la persona del volume precedente richiede un argomento a parte.

Comparison.three\_people Comparison.lean 161

L’esempio con tre persone dà un calendario coerente con il punto 17 del volume precedente. Le date si allineano. Dobbiamo ancora stabilire che la persona nell’esperimento è il Gesù storico.

Comparison.no\_name\_rescues Comparison.lean 171

In un esempio in cui nessuno vive di nuovo dopo la morte, anche scegliere liberamente i nomi e le date dopo non ci può dare una corrispondenza per il punto 17.

Comparison.necessary\_part Comparison.lean 186

Se il calendario della morte e della vita di una persona si adatta a un modello completo del volume precedente, si adatta anche alla voce 17 di quel modello.

Comparison.arbitrary\_name Comparison.lean 197

Scegli qualsiasi candidato. Possiamo far concordare due calendari fino al secondo giorno. Successivamente, una corrisponde alla colonna di tempo dell'esempio precedente completo e l'altra non soddisfa l'elemento 17 per tutti.

Comparison.free\_background Comparison.lean 216

Qualsiasi sfondo aggiuntivo con un esempio non vuoto che lascia il calendario della vita libero permette ancora quei due completamenti opposti.

Comparison. from\_bare\_existence Comparison.lean 224

Un dominio non vuoto da solo non garantisce che qualcuno muoia e ritorni come richiesto dal punto 17 né esclude un calendario che si adatti al precedente esempio completo.

Pagine · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[La struttura interna dell’esistenza](book-3-1.md#1)

[Guida di lettura](README.md) · [Leggiamo insieme (5)](lessons.md) · [Passaggi biblici (66)](scripture.md) · [Domande bibliche (265)](questions.md) · [Premesse (144)](premises.md) · [Conclusioni (49)](claims.md)
