# Credo · 3 · La struttura interna dell’esistenza · 81–92

[Guida di lettura](README.md) · [Leggiamo insieme (5)](lessons.md) · [Passaggi biblici (66)](scripture.md) · [Domande bibliche (265)](questions.md) · [Premesse (144)](premises.md) · [Conclusioni (49)](claims.md)

Italiano · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Indice delle lingue](../../LANGUAGES.md)

> Questa traduzione è in parte automatica e può contenere errori. Prima di insegnare o condividere il testo, confrontalo con l’originale. La sigla EN indica i brani in inglese.

Questa edizione conserva i numeri di pagina dell’originale. Per gli schemi, le formule e gli esperimenti consulta l’originale.

Pagine · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Esclusione di campioni impossibili**

I presupposti sufficientemente forti possono essere impossibili da soddisfare. Controlliamo anche che almeno una macchina possa produrre queste letture.

Evidence.sample\_of\_pattern Evidence.lean 11

Prendi qualsiasi calendario completo che rimanga sì per sempre dopo la guarigione. Ogni parte finita, fin dall'inizio, soddisfa i corrispondenti requisiti di osservazione.

Evidence.possible Evidence.lean 14

Per k e m positivi il limite più piccolo che consente il campione è k più il più piccolo di m e 2.

Evidence.useful Evidence.lean 28

Affinché il campione sia possibile e per garantire un recupero permanente, il limite deve essere almeno k + 2 e rigorosamente inferiore a k + m.

Evidence.least\_days Evidence.lean 33

Supponiamo che il limite superiore noto n sia almeno k + 2. La più breve serie di risposte affermative che dà una garanzia è esattamente n meno k più 1 giorni.

Evidence.every\_cut Evidence.lean 48

Non importa quante risposte sì consecutive vediamo, finché k più m stati sono consentiti abbiamo ancora un controesempio per la garanzia.

Evidence.four Evidence.lean 53

Con quattro stati sono possibili sia le sessioni di due giorni che quelle di tre giorni. Solo il più lungo garantisce la permanenza.

## 82

**Un orologio intero che possiamo far funzionare all'indietro**

L'orologio ne aggiunge uno ad ogni passo. Fissare lo zero e conservare sia il passo che il punto di partenza. Resta solo la funzione di identità. Possiamo ancora cambiare il test per leggere l'orologio.

Shift.reversible Shift.lean 16

Aggiungendo uno ad ogni passo sulla linea intera non si fondono mai gli stati e ogni posizione ha un predecessore.

Shift.forwards Shift.lean 19

Inizia da zero sulla linea degli interi e aggiungi uno ogni giorno. Il numero del giorno corrisponde quindi all'intero raggiunto.

Shift.unbounded Shift.lean 26

L'orologio degli interi visita uno stato fresco per sempre. Nessun limite finito copre i suoi stati raggiungibili.

Shift.commutant Shift.lean 32

Ogni funzione dall'orologio intero a se stessa che conserva il suo passo sposta l'intera linea di una distanza fissa.

Shift.rigid Shift.lean 55

Se manteniamo anche zero fisso, anche lo spostamento deve essere zero. Ogni punto rimane dove è.

Shift.without\_origin Shift.lean 60

Senza un punto di partenza designato, una proprietà invariata sotto ogni rinomina che conserva i passaggi dà la stessa risposta in due punti.

Shift.template Shift.lean 70

Un orologio intero e una prova fissa possono produrre un'interruzione di qualsiasi lunghezza scelta seguita da un sì permanente.

Shift.alternative Shift.lean 77

Un altro test è d'accordo per tutto l'infinito passato fino all'ultimo giorno di interruzione e poi non dice mai più di sì.

Shift.any\_horizon Shift.lean 91

Scegli un ultimo giorno di osservazione. Possiamo sempre passare a un test che e' accettabile per tutto il giorno e che scompare subito dopo.

Shift.unforced Shift.lean 103

Fissa l'orologio intero e il punto di partenza. Cambiare solo il test può produrre qualsiasi calendario da zero in poi.

## 83

**Informazioni nascoste all'inizio**

Utilizzare lo stesso passo reversibile e la stessa prova fissa. Questa volta lo stato iniziale contiene un interruttore che le letture precedenti non hanno ancora rivelato.

Hidden.orbit Hidden.lean 18

In uno stato che include un interruttore, un passo cambia solo il tempo. L'interruttore rimane posizionato.

Hidden.reversible Hidden.lean 20

Anche con l'interruttore incluso nello stato completo, possiamo ancora rintracciare ogni passo indietro.

Hidden.state\_at Hidden.lean 25

Inizia con l'interruttore in una posizione. Dopo un numero qualsiasi di giorni raggiungiamo la data corrispondente con l'interruttore invariato.

Hidden.twin Hidden.lean 33

Entrambe le impostazioni degli interruttori concordano nel passato fino all'ultimo giorno di interruzione. In seguito uno dà un sì permanente e l'altro non dà mai più un sì.

Hidden.both\_gaps Hidden.lean 50

Entrambi i punti di partenza si adattano davvero al sì iniziale e all'interruzione successiva. Le premesse sono coerenti.

Hidden.two\_outcomes Hidden.lean 54

Sotto la stessa regola e prova, un punto di partenza alla fine dice sì per sempre mentre l'altro non dice mai un altro sì.

Hidden.same\_full\_state Hidden.lean 61

Se gli stati completi di due volte corrispondono davvero, corrispondono anche le letture dopo un numero uguale di ulteriori passaggi.

Hidden.externally\_distinct Hidden.lean 67

Nessuna traduzione può preservare sia il passo quotidiano che la lettura portando il primo punto di partenza al secondo.

## 84

**Un limite inferiore sui due percorsi combinati**

Un calendario si ripristina in modo permanente in tempo. Un'altra accetta attraverso il taglio ma poi non riesce a corrispondere. Conti tutti gli stati distinti visitati dai due percorsi insieme.

Diverge.mismatch Diverge.lean 16

Se due record su una macchina iniziano allo stesso modo, una fessura scura precedente non può condividere il suo stato con una fessura osservata successivamente sull'altro percorso. Per lo slot iniziale controlla anche la lettura successiva.

Diverge.bad\_segment Diverge.lean 34

Sul percorso che fallirà in seguito, ogni stato da zero fino all'ultimo sì conosciuto deve essere distinto.

Diverge.aligned Diverge.lean 41

Se i percorsi si incontrano in orari corrispondenti o se il percorso che fallisce si unisce troppo presto al tratto permanente dell'altro percorso, non possono divergere come richiesto.

Diverge.apart Diverge.lean 53

Nessuno dei primi stati k + 2 sul percorso di recupero permanente può essere condiviso con i primi stati k + m sull'altro percorso.

Diverge.cost Diverge.lean 63

Aggiungiamo le due serie disgiunte di stati. Una macchina deve avere spazio per almeno due volte k più m più 2 stati.

## 85

**La stessa macchina può ospitare due futuri?**

La stessa linea con un punto finale, due punti di partenza e una serie di letture. Avere visto almeno un segno di ripresa conta qui.

Common.offset Common.lean 17

Lascia che due puntatori seguano la stessa linea retta. Il puntatore principale inizia allo slot k + m e si ferma all'ultimo slot.

Common.persistent Common.lean 27

Dal punto di partenza principale otteniamo esattamente k slot scuri seguiti da luce permanente.

Common.early Common.lean 36

Dal punto di partenza finale le letture possono corrispondere al primo percorso in tutto il campione, a condizione che abbiamo già osservato un certo recupero.

Common.extinguished Common.lean 45

Un'intervallo dopo l'ultima osservazione, il puntatore di fondo dà nuovamente no.

Common.witness Common.lean 53

Secondo la stessa regola e lettura, questi due punti di partenza danno davvero il necessario disaccordo.

Common.budget Common.lean 62

Una linea con due volte k più m più 2 stati ha spazio per entrambi i percorsi.

Common.sharp Common.lean 72

Una volta che abbiamo osservato il recupero, una macchina condivisa può produrre questo disaccordo esattamente quando ha almeno due volte k più m più 2 stati.

Common.against\_known Common.lean 78

Supponiamo di sapere che un punto di partenza dà una ripresa permanente e il numero totale di stati scende al di sotto della soglia di disaccordo. Un altro punto di partenza corrispondente al campione deve corrispondere anche all'intero calendario.

Common.seven\_or\_eight Common.lean 85

Dopo due giorni di no seguiti da due giorni osservati di sì, sette stati condivisi non possono accogliere entrambi i futuri. Otto lattine.

## 86

**Quando dobbiamo ancora vedere un singolo recupero**

Trattare m uguale a zero separatamente. La costruzione della pagina precedente ha bisogno di un m positivo.

Before.disjoint Before.lean 9

Prima di aver visto qualsiasi recupero, i primi due slot dell'altro percorso non possono condividere i primi k più 2 stati necessari per il percorso permanente.

Before.cost Before.lean 32

Contare entrambi i punti di partenza insieme. Questa ambiguità richiede almeno k più 4 stati completi.

Before.on\_time Before.lean 62

Nell'esempio aggiuntivo, partire da zero ci porta al punto finale in tempo e ci lascia lì.

Before.waits Before.lean 72

Il secondo puntatore inizia allo slot k + 2 e si sposta prima in uno speciale slot di attesa.

Before.range Before.lean 77

Se non viene mai rilasciato, il secondo puntatore rimane nello slot di attesa dal primo passo in poi.

Before.later Before.lean 87

Se rilasciato, il secondo puntatore si unisce al percorso originale fino al punto finale con un passo di ritardo.

Before.different Before.lean 98

Le due impostazioni per il rilascio danno al secondo puntatore non più risposte sì o un ritorno un giorno più tardi del previsto.

Before.witness Before.lean 110

Entrambi gli esempi di disaccordo, un giorno di ritardo e nessun ritorno, usano solo k più 4 stati.

Before.zero\_boundary Before.lean 139

Prima di vedere qualsiasi recupero, l'esatto limite inferiore per un modello con disaccordo è k + 4.

Before.all\_lengths Before.lean 147

Prima del primo nuovo sì, il limite inferiore è k + 4. Dopo aver visto un nuovo sì diventa due volte k più m più 2.

## 87

**Ogni lettura da ora in poi**

Una macchina ha un punto di partenza, un passo e un test per la lettura. Due stati sono distinguibili se danno letture diverse in un giorno futuro.

Observer.suffix Observer.lean 27

Iniziare di nuovo la registrazione allo stato raggiunto dopo n passaggi. Leggiamo la parte del record originale dallo slot n in poi.

Observer.shift Observer.lean 32

Fai un passo da un dato stato e poi inizia a leggere. Questo elimina esattamente la prima voce dal record originale.

Observer.preserves Observer.lean 38

Una traduzione che conserva i passaggi e le letture conserva anche tutte le letture future da ogni stato.

Observer.agreement Observer.lean 44

Abbinate anche i punti di partenza e tutti i calendari prima e dopo la traduzione concordano.

Observer.route Observer.lean 48

Una traduzione che conserva l'inizio e il passo corrisponde agli stati completi che le due parti visitano ogni giorno.

Observer.one\_route Observer.lean 52

Se ogni stato è raggiungibile fin dall'inizio, al massimo una traduzione può conservare il punto di partenza, il passo e le letture.

Observer.into\_reduced Observer.lean 58

Supponiamo che tutti gli stati su entrambi i lati siano raggiungibili e il futuro distingue gli stati sul lato ricevente. Documenti identici forniscono una traduzione unica che copre l'intero sistema.

## 88

**Come possiamo eliminare le differenze che non possiamo vedere?**

Sostituisci ogni stato con l'intero record futuro a partire da lì. I registri distinti forniscono il numero minimo di stati distinguibili di cui abbiamo bisogno, sebbene alcuni stati interni possano rimanere nascosti.

Minimal.reconstruction Minimal.lean 10

Due macchine con tutti gli stati ridondanti rimossi forniscono lo stesso record esattamente quando c'è una corrispondenza unica delle loro intere strutture.

Minimal.path Minimal.lean 34

Prendi le parti rimanenti di un calendario come stati. Dopo n passi abbiamo la parte che inizia allo slot n.

Minimal.actual Minimal.lean 44

Una macchina costruita con le parti rimanenti legge il calendario originale giorno dopo giorno.

Minimal.reduced Minimal.lean 50

Ognuna di queste parti è raggiungibile, e due parti distinte forniscono letture diverse ad un certo punto.

Minimal.compress Minimal.lean 62

Se ogni stato della macchina originale è raggiungibile, c'è un modo unico per mapparlo sulla macchina mantenendo solo continue distinguibili.

Minimal.tails Minimal.lean 67

La macchina ridotta ha al massimo n stati esattamente quando due delle prime n più 1 continuazioni concordano.

Minimal.lower Minimal.lean 74

Ogni limite superiore degli stati raggiungibili di una macchina che produce lo stesso calendario deve coprire il conteggio degli stati della macchina ridotta.

Minimal.exact\_memory Minimal.lean 79

Possiamo produrre il calendario con al massimo n stati? Dobbiamo soltanto verificare se la macchina standard costruita dalle possibili continuazioni rientra in quel limite.

Minimal.price Minimal.lean 86

Per il recupero permanente dopo k slot scuri consecutivi con k positivo, la macchina ridotta ha bisogno esattamente di k più 2 stati.

Minimal.invisible Minimal.lean 95

Lo stesso calendario può provenire da una serie finita di passi o da un orologio intero che visita nuove posizioni per sempre.

## 89

**Quale indizio di identità può darci il calendario?**

La prima posizione è già stata individuata in modo indipendente. Nel cercare il secondo, distingue testare solo un campione finito dal sapere in anticipo che qualcuno si adatta all'intero calendario.

Identify.source Identify.lean 14

Se la corrispondenza conosciuta per la prima persona deve rimanere fissa, la fonte di una seconda posizione distinta deve essere una persona qualificata diversa.

Identify.one\_match Identify.lean 19

Con tre da ciascuna parte e il primo già identificato, l'intera partita è unica proprio quando solo uno degli altri due si qualifica.

Identify.detect Identify.lean 48

Quando ogni percorso utilizza meno stati rispetto alla soglia di osservazione, un candidato che supera il campione equivale a una corrispondenza unica che si adatta al calendario completo.

Identify.known\_source Identify.lean 56

Supponiamo che sappiamo già esattamente che una persona si adatta all'intero calendario e i due insieme hanno troppo pochi stati per nascondere un disaccordo. Allora solo quella persona puo' passare il campione.

Identify.zero\_known Identify.lean 63

Se non abbiamo ancora visto il recupero ma sappiamo ancora esattamente che una persona si adatta, un conteggio combinato sotto k più 4 stati ci permette anche di identificare quella persona dal campione.

Recognition.fits Recognition.lean 16

Date ai due candidati i punti di partenza dello stesso sistema. Ora possiamo usare il limite combinato per due percorsi nell'esempio a tre persone.

Recognition.distinguishes Recognition.lean 25

In una coppia di percorsi che divergono, esattamente una persona si adatta all'intero calendario, ma il campione finito non può identificare quella persona in modo univoco.

Recognition.sharp Recognition.lean 39

Se sappiamo esattamente che una persona si adatta al record completo, lo stato preciso che garantisce l'identificazione da osservazioni finite dipende dal fatto che abbiamo già visto il primo recupero.

Recognition.demo\_small Recognition.lean 58

Nella dimostrazione il percorso dal punto di partenza di una persona visita al massimo quattro stati completi.

Recognition.demo\_sample Recognition.lean 68

Solo una delle altre due persone della dimostrazione dice no nei primi due giorni e sì dal terzo al quinto giorno.

Recognition. demo\_identifies Recognition.lean 75

In questo esempio, data la prima persona e una seconda posizione distinta, il campione finito determina una tabella valida unica di corrispondenze.

## 90

**L'operazione originale nel volume precedente e la voce 8**

I confronti riportati di seguito importano i primi due libri separatamente. Qui confrontiamo l'operazione a valore singolo in questo libro con il sistema di generazione precedente e chiediamo se l'operazione da sola può risolvere tre nomi.

Calibration.number Comparison.lean 14

I due libri esprimono "esattamente tre persone" in modo diverso. Controllare ciascuna parte mostra che le espressioni sono equivalenti.

Calibration.generation Comparison.lean 23

Le condizioni di riflessione e generazione nel libro precedente sono sufficienti per far sì che la sua operazione di accoppiamento soddisfi i requisiti di questo libro per gli scambi e la ridenominazione arbitraria.

Calibration.all\_choices Comparison.lean 37

Prendi l'operazione di questo libro e scegli due persone diverse come punto di partenza e la sua controparte. Possiamo completare un sistema che soddisfi le condizioni della generazione precedente.

Calibration.forget\_origin Comparison.lean 50

Con più di una persona, metti da parte il punto di partenza e la riflessione precedenti. Le condizioni dell'operazione restante sono esattamente le nostre due regole.

Calibration.built\_in Comparison.lean 60

L'interpretazione precedente comprende le condizioni di generazione per definizione. Il suo funzionamento risponde automaticamente alle nuove norme.

Calibration.eight Comparison.lean 63

Il punto 8 del libro precedente dice che il Padre, Gesù e lo Spirito Santo sono distinti e insieme rappresentano tutte e tre le persone in vista.

Calibration.named\_points Comparison.lean 67

Sotto i ruoli indicati al punto 8, l'applicazione dell'operazione originale al Padre e a Gesù dà la persona rimanente.

Calibration.every\_eighth Comparison.lean 76

Una volta che specifichiamo quali due persone nel nuovo modello corrispondono al Padre e a Gesù, la terza corrispondenza e l'intero tavolo sono unici.

Calibration.no\_second Comparison.lean 82

Identifica solo il padre e due riscontri preserveranno l'intera operazione. Uno corrisponde a una determinata persona con Gesù e l'altro no.

## 91

**Le letture giornaliere al punto 17**

Confronta solo la colonna che registra la vita umana dal giorno della morte nel modello precedente. La sua interpretazione richiede già che la vita continui dopo la guarigione.

Calibration.Days.clock Comparison.lean 100

Contiamo il giorno della morte come primo giorno. Aggiungete un sì iniziale al vecchio record con un sì dal terzo giorno in poi per ottenere il nuovo modello.

Calibration. Days.projection Comparison.lean 115

Nella colonna coerente sia con l’item 17 del volume precedente che con il modello di tutti i 31 item, aggiungendo il sì iniziale si ottiene una corsa ininterrotta di risposte sì a partire proprio dal terzo giorno.

Calibration. Days.admissible Comparison.lean 121

Alcuni test fissi possono abbinare una colonna di calendario del modello precedente insieme al giorno zero esattamente quando lo stato completo del giorno due non si ripete mai.

Calibration.Days.same\_law Comparison.lean 128

A condizione che i due primi giorni di "no" siano possibili, la regola fissa non può comunque forzare ogni prova consentita ad adattarsi al calendario del punto 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Se un passo non unisce mai gli stati e otteniamo il calendario compreso il giorno zero e l'elemento 17, nessun limite superiore finito può coprire gli stati.

Calibration. Days.hidden\_state Comparison.lean 139

Sotto la stessa regola e la stessa prova, due impostazioni di interruttore danno identici record precedenti. Uno corrisponde al calendario di un modello che riunisce tutti e 31 i punti. L'altro manca perfino al calendario della voce 17.

Calibration.Days.enough Comparison.lean 148

Con al massimo quattro stati, passando il campione attraverso il quinto giorno ci dà un modello di tutti i 31 elementi che corrispondono a questa colonna.

Calibration. Days.insufficient Comparison.lean 152

Il quadrante a quattro posizioni con la luce accesa al terzo e al quarto giorno non può contenere l'intero calendario del precedente punto 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Senza limiti sugli stati, qualsiasi serie finita di risposte sì osservate permette due continuazioni. Uno corrisponde alla colonna e uno non corrisponde.

## 92

**Confronto tra identità e calendario**

Confrontiamo ancora solo un'identità e una colonna di calendario. Il modello precedente soddisfa tutti e 31 i requisiti. Altri dati corrispondenti a queste due caratteristiche necessitano ancora di motivi indipendenti per tutti i 31.

Calibration.Joint.dated Comparison.lean 182

Per un particolare modello precedente che già soddisfa il punto 17, il modello di calendario di questo libro equivale a un sì al giorno zero e all'accordo giorno per giorno dal decesso in poi.

Calibration. Joint.coordinate Comparison.lean 188

Una volta fissate le condizioni del calendario precedente, il confronto sia della prima persona che delle letture giornaliere è equivalente alla condizione del nuovo progetto per la corrispondenza di due posizioni.

Calibration. Joint.identification Comparison.lean 195

Se il modello precedente soddisfa tutti i 31 elementi e ogni percorso visita al massimo quattro stati, un candidato unico che passa il campione fornisce esattamente un modo per abbinare l'identità utilizzando quella colonna.

Calibration. Joint.actual\_example Comparison.lean 201

Tra i modelli precedenti che abbiamo effettivamente compilato, uno ha una corrispondenza unica con la nostra dimostrazione sulla prima persona e una colonna di calendario.

Calibration. Joint.same\_record Comparison.lean 210

Cambia l'interruttore nascosto del candidato scelto. Il record di tutti rimane invariato fino al secondo giorno.

Calibration.Joint.detected Comparison.lean 222

Con una delle tre persone già abbinate al primo, accendere l'interruttore di un'altra persona può dare una corrispondenza unica a quelle due informazioni nel modello precedente.

Calibration.Joint.nobody Comparison.lean 236

Con l'interruttore spento, il calendario dalla morte in poi non riporta l'elemento 17 del libro precedente per ogni persona che potremmo scegliere.

Calibration. Joint.all\_structure Comparison.lean 241

Mantenere l'operazione a tre persone, la prima persona, la regola, il test e i primi due giorni fissi. Una differenza al terzo giorno puo' lasciare un lato con una partita unica e l'altro con nessuna.

Pagine · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Poche premesse e la dottrina cristiana](book-4-1.md#1)

[Guida di lettura](README.md) · [Leggiamo insieme (5)](lessons.md) · [Passaggi biblici (66)](scripture.md) · [Domande bibliche (265)](questions.md) · [Premesse (144)](premises.md) · [Conclusioni (49)](claims.md)
