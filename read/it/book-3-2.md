# Credo · 3 · La struttura interna dell’esistenza · 41–80

[Guida di lettura](README.md) · [Leggiamo insieme (5)](lessons.md) · [Passaggi biblici (66)](scripture.md) · [Domande bibliche (265)](questions.md) · [Premesse (144)](premises.md) · [Conclusioni (49)](claims.md)

Italiano · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Indice delle lingue](../../LANGUAGES.md)

> Questa traduzione è in parte automatica e può contenere errori. Prima di insegnare o condividere il testo, confrontalo con l’originale. La sigla EN indica i brani in inglese.

Questa edizione conserva i numeri di pagina dell’originale. Per gli schemi, le formule e gli esperimenti consulta l’originale.

Pagine · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Quanto può essere piccola una singola macchina?**

Ora la domanda è più rigorosa rispetto all'esempio del quadrante. Entrambi i futuri devono usare una macchina con gli stessi passi, luce e tabella degli stati. Solo il punto di partenza può essere diverso.

Chiamare il percorso con luce permanente dopo k slot scuri A. Dopo la stessa interruzione, B rimane anche illuminato per m slot ma diventa scuro in seguito. Sia k che m sono positivi. Conta gli stati distinti che i due percorsi visitano insieme.

Qui abbiamo due risposte no seguite da due risposte sì. A ha bisogno di almeno quattro stati. B ha bisogno di quattro slot in più che non può condividere con A. I colori corrispondenti mostrano solo che le letture del giorno concordano.

**Perché possono condividere così pochi slot?**

A ha k più 2 stati diversi dalla fessura zero al primo ritorno della luce. B ha bisogno di k più m più dalla fessura zero attraverso la fessura prima dell'ultima luce osservata. Anche lo stato iniziale non può ripetersi in anticipo. Altrimenti la fessura scura dopo la partenza cadrebbe all'interno del tratto illuminato.

I due set non possono nemmeno sovrapporsi. Diverse fessure scure sono diverse distanze dalla prima luce. Alla luce di apertura segue il buio mentre la luce permanente non lo è mai. Se i due percorsi si incontrassero nello stesso momento, i loro futuri concorderebbero per sempre e B non potrebbe mai più andare al buio.

Aggiungi le due serie di slot che non possiamo riutilizzare. Questo fornisce il numero minimo di stati per una macchina per ospitare entrambi i percorsi.

<code dir="ltr">Limite inferiore = (k + 2) + (k + m) = 2k + m + 2</code>

Con k e m entrambi 2 otteniamo 8. Il risultato precedente di 4 era per un singolo percorso. Qui contiamo entrambi i percorsi in un sistema con due possibili punti di partenza.

## 42

**Prova una linea retta di otto celle**

Otto stati sono abbastanza? Mettili in fila da sinistra a destra. Muovetevi un posto a destra ogni volta che e' possibile e rimanete all'estremita' una volta che l'avete raggiunta.

A inizia a 4 e B a 0. La lettura sotto ogni fessura è fissa. A raggiunge la fine per primo. B attraverserà un altro tratto di oscurità.

| Giorno | Zero | Uno. | Due. | Tre. | Quattro. | Cinque. |
| --- | --- | --- | --- | --- | --- | --- |
| Posizione di A | 4 | 5 | 6 | 7 | 7 | 7 |
| Posizione di B | 0 | 1 | 2 | 3 | 4 | 5 |
| Luce per A | Accesa | Spenta | Spenta | Accesa | Accesa | Accesa |
| Luce per B | Accesa | Spenta | Spenta | Accesa | Accesa | Spenta |

**Dove i due puntatori differiscono**

A rimane alla fine dal terzo giorno. Il quarto giorno B raggiunge il punto di partenza di A, ancora illuminato. Un passo dopo B raggiunge la prima fessura nera di A. Alla fine anche B si fermerà in un'area illuminata, ma quel giorno buio già smentisce mai più buio dal terzo giorno.

Dopo due risposte no e due risposte sì, la risposta può rimanere sì per sempre? Per permettere a due punti di partenza di una macchina di essere in disaccordo, sette stati sono insufficienti e otto sono sufficienti.

<code dir="ltr">Limita i due percorsi insieme a 7 stati e il disaccordo è impossibile. Consentiamo 8 e possiamo scrivere una tabella completa.</code>

## 43

**Il caso di confine ci siamo sbagliati.**

E se impostassimo il numero di giorni di luce osservati a zero? Dobbiamo fare di più che cambiare la formula. Questo è esattamente dove la nostra prima linea retta fallisce.

Nell'ultimo disegno B raggiunge il punto di partenza di A nell'ultimo giorno di luce osservato. Ma se le nostre osservazioni si fermano al secondo giorno, non abbiamo visto alcuna luce dopo l'interruzione. Portare B al punto di partenza illuminato di A quel giorno darebbe una lettura sbagliata per l'ultimo slot scuro.

**Aggiungere due stati**

Un alambicco attraversa quattro stati, una luce, due buche scure e una luce permanente. Date a B un accendino separato e uno spazio di attesa buio. B entra il primo giorno e può rimanere il secondo giorno. Lasciate B lì per sempre e la luce non tornerà mai. In un'altra versione, B entra nel primo spazio buio di A il secondo giorno e si riprende un giorno dopo di A.

| Ultima osservazione | Letture di illuminazione osservate dopo il recupero | Totale minimo che consente due continuazioni |
| --- | --- | --- |
| Secondo giorno | 0 | 6 stati |
| Terzo giorno | 1 | 7 stati |
| Quarto giorno | 2 | 8 stati |

Fino a quando non si osserva un recupero, B non può condividere le sue prime due posizioni con l'insieme minimo di cui A ha bisogno. Due posizioni addizionali sono sufficienti.

<code dir="ltr">Quando m = 0, il limite inferiore è k + 4. Utilizzare 2k + m + 2 solo quando m è maggiore di 0.</code>

Con k uguale a 2, anche la formula sbagliata dà 6. Prova un'interruzione di tre giorni e la vecchia formula dà 8 mentre la nuova costruzione ha bisogno solo di 7. Una risposta corretta a un esempio richiede ancora una prova.

## 44

**Cosa possiamo ricostruire da un diario completo?**

Immaginate di avere davvero il registro dal primo giorno in poi, che si estende all'infinito lontano nel futuro. Potremmo ora identificare lo stato completo dietro ogni giorno?

Per ogni giorno taglia quel giorno e l'intero record che segue. Se due di questi tratti coincidono dall'inizio alla fine, nessun test basato su letture future di questa luce può distinguere quei due momenti. Contali come uno stato osservabile.

Leggere lo stesso calendario da posizioni diverse. Le prime quattro continue distinte differiscono l'una dall'altra. Dopo di che vediamo solo la stessa luce ininterrotta.

**Costruire una macchina dal diario**

Trattare ogni continuazione distinta come uno stato. Leggi la luce dalla prima voce e fai un passo lasciando cadere quella voce. Inizia con tutto il diario. La macchina ci dà le letture originali giorno per giorno. Ogni stato è raggiungibile e qualsiasi due stati distinti alla fine danno letture diverse.

Rimuovi gli stati irraggiungibili da entrambe le macchine e combina gli stati che non riusciremo mai a distinguere. La stessa registrazione completa fornisce quindi una corrispondenza unica di tutti i loro stati.

<code dir="ltr">Identici calendari completi ⇔ Le due macchine ridotte si differenziano solo per una rinominazione</code>

Possono persistere differenze interne nascoste. La macchina più piccola con la luce accesa dal terzo giorno ha esattamente quattro stati. L'orologio degli interi fornisce lo stesso calendario con infiniti stati.

## 45

**Identificare la seconda persona da un record finito**

Riunisci i due argomenti. Abbiamo tre candidati. Informazioni indipendenti hanno già individuato il primo. Può un tratto di record lasciare solo un modo per abbinare gli altri due?

**Prova un esempio funzionante**

Supponiamo che ogni persona visiti al massimo quattro stati completi. Il secondo ruolo richiede luce allo slot zero, due slot scuri in fila e luce permanente dopo di che. Abbiamo solo le letture finite qui sotto.

| Candidato | Zero | Uno. | Due. | Tre. | Quattro. | Cinque. |
| --- | --- | --- | --- | --- | --- | --- |
| B | Accesa | Spenta | Spenta | Accesa | Accesa | Accesa |
| C | Accesa | Accesa | Accesa | Accesa | Accesa | Accesa |

B inizia a zero su un contatore a quattro posizioni. C inizia dall'estrema destra. Il suo record raggiunge la soglia di pagina 37. I campioni e il limite superiore già implicano che B rimarrà accesa, quindi non dobbiamo supporre in anticipo. C ha fallito il primo giorno. B è quindi l'unico candidato per la seconda posizione.

Supponiamo che il limite di stato su ogni percorso sia inferiore alla somma dei giorni bui e dei giorni illuminati che abbiamo visto da allora. Esattamente una persona che passa la prova finita è quindi equivalente a un'unica corrispondenza completa di ruoli e calendari.

<code dir="ltr">La prima persona è conosciuta e la seconda identificata in modo univoco ⇒ Anche la terza è determinata</code>

**Tenere in vista una domanda separata**

Se sappiamo già esattamente che una persona si adatta all'intero calendario, possiamo usare il limite su due percorsi insieme per chiedere se un record finito identifica quella persona. Non possiamo quindi usare quell'argomento per stabilire che qualcuno sia adatto. L'esempio sopra funziona senza assumere che qualcuno sia adatto.

Questa fase identifica un candidato che soddisfa le condizioni specificate. Ci servono ancora le ragioni per cui questo calendario descrive Cristo e la prova di un legame con stati della storia reale.

## 46

**Confronto con la voce 8 del volume precedente**

Solo ora apriamo il codice precedente. I numeri provengono dalle affermazioni di studio distinte in questo progetto. Qui confrontiamo solo la struttura a tre persone nel punto 8. Il credo completo richiederebbe molto di piu'.

Il volume precedente inizia con un punto, una riflessione che applicata due volte ti riporta al punto di partenza, e un’operazione sulle coppie. Ogni membro deve essere raggiungibile dal punto di partenza da queste operazioni. Qui abbiamo derivato una tabella in modo indipendente richiedendo che l'ordine non faccia alcuna differenza e che la ridenominazione funzioni in modo coerente.

**Quanto possiamo far corrispondere i due punti di partenza?**

Le regole per generare la struttura nel volume precedente implicano che la sua operazione di accoppiamento soddisfi i nostri requisiti qui. Viceversa, data la tabella in questo volume, scegli due membri distinti come punto di partenza e il suo riflesso. Possiamo quindi completare questa parte della struttura precedente. Abbiamo ancora una scelta di punto di partenza.

| Che cosa comporta l'articolo 8? | Cosa può fare la nuova prova |
| --- | --- |
| Il Padre, Gesù e lo Spirito Santo sono distinti e insieme esauriscono i tre | Accetta l'articolo precedente e possiamo prendere questi tre come un gruppo. Una volta che abbiamo nominato due persone nella tabella, quella rimasta è fissa. |
| Tre persone condividono un' essenza. | Una registrazione condivisa delle apparenze da sola non può spiegare “l’essenza”. Dobbiamo ancora derivare questo passo. |
| La necessità e la perfezione di questa essenza | Anche questi usano le precedenti letture di necessità e perfezione. La nuova operazione da sola li lascia aperti. |

Anche se incontriamo A con il Padre, B e C possono scambiarsi i posti preservando l'intera tabella. Interpretare il risultato di un abbinamento come l'origine di una persona aggiunge un significato assente dalla tabella.

## 47

**Quale colonna si confronta per l'elemento 17?**

"Il Signore risuscitò il terzo giorno" è una confessione con un soggetto, un evento e un tempo. Per un confronto preciso, prendi solo una colonna del vecchio modello, la registrazione di se quella stessa persona era viva secondo la sua natura umana.

**Cosa richiedeva già il modello precedente?**

Nella narrazione precedente la persona è morta il giorno della morte. Se è vivo in un giorno successivo, la persona è viva anche il giorno successivo. Applicate questa regola ripetutamente per raggiungere ogni giorno successivo. Questa regola di continuità era già presente nel modello precedente.

In quella lettura il punto 17 pone il primo ritorno due slot dopo il giorno della morte. Il Libro II ha verificato che le letture del giorno della morte sono... no, no, si, si...

| Tempo nel nuovo progetto | Posizione corrispondente nel progetto precedente | Leggere per confrontare |
| --- | --- | --- |
| Fessura zero | Registrazione iniziale prima del giorno del decesso | Il nuovo progetto richiede anche un primo sì |
| Slot uno e due | Il giorno della morte e il giorno dopo | No, no |
| Dal terzo slot in poi | Due giorni dopo il giorno del decesso e successivamente | Sempre sì. |

Fornire un sì allo slot zero. La corrispondenza di un calendario che soddisfa il precedente punto 17 equivale quindi al modello completo di questo libro di due giorni di no seguiti da sì per sempre.

<code dir="ltr">Il modello di calendario di questo libro ⇔ Un sì iniziale e una corrispondenza giorno per giorno con un calendario che soddisfa il punto precedente</code>

Anche il modello precedente ha un esempio in cui tutti i 31 elementi sono validi. Anche la colonna corrispondente corrisponde slot per slot. Il confronto riguarda solo una colonna e non ci fornisce alcuna derivazione delle altre trenta voci da quella colonna.

## 48

**Fissare insieme il numero di persone, le loro identità e il calendario**

E se mettessimo insieme quanto piu' possibile della struttura precedente? Questo costringerebbe finalmente a una conclusione? Si deve dare a questo approccio un'equa possibilità concedendogli molte condizioni favorevoli.

Prendi qualsiasi gruppo che soddisfi i requisiti di accoppiamento. Specifica due membri distinti A e B. Ora abbiamo tre persone. Abbinare A con la prima persona del vecchio modello. Tutti seguono la stessa regola reversibile per il tempo e la stessa prova per la vita. Fissa le letture di tutti fino al secondo giorno.

**Lascia solo una differenza nascosta**

Cambiare solo il commutatore iniziale B tra i due casi. La differenza in questo interruttore appare per la prima volta nel registro il terzo giorno.

Nel caso in cui le letture successive di B possono essere vere, esiste un modello che soddisfa tutti i 31 elementi precedenti con una corrispondenza unica sulla prima identità e sulla colonna del calendario. Cambia lo stato iniziale e nessuno ritorna mai in vita. Comunque rinomiamo le persone, nessun calendario corrispondente soddisfa il punto 17.

Anche con la stessa operazione di tre persone, un'identità condivisa, una regola e un test fissi, e le stesse osservazioni finora, più di un risultato al terzo giorno rimane possibile.

<code dir="ltr">Un lato corrisponde a un modello precedente. Dall&#x27;altra parte nessuna scelta di nomi può completare la corrispondenza.</code>

Questi esempi contestano solo l'affermazione secondo cui le premesse elencate forzano la conclusione. Se prove indipendenti identificano la differenza iniziale o escludono una continuazione, dobbiamo ragionare di nuovo con quelle prove incluse.

## 49

**Questo esclude Cristo?**

No, se un argomento non puo' dimostrare che qualcosa e' successo, lo stesso argomento non puo' dirci che non e' mai successo.

**Ritorno al punto di partenza più debole**

Tutto ciò che concediamo all'inizio è che qualcosa esiste. Un mondo con un solo punto si qualifica. Anche se aggiungiamo un passo giornaliero, l'unico stato completo possibile è lo stesso ogni giorno. Con un test fisso, questo mondo non può nemmeno darci "prima vivi e poi morti".

Consenti mondi con molti oggetti e tempo e abbiamo di nuovo le due continuazioni a pagina 48. Entrambi hanno oggetti e soddisfano anche molte condizioni più forti. Questi controesempi mostrano che l'esistenza di qualcosa da sola non può risolvere quella colonna del calendario storico.

**Quali inferenze abbiamo escluso?**

| Passo che ha fallito | Perché ha fallito |
| --- | --- |
| Qualcosa esiste, quindi c'è un particolare Signore | Ci manca una ragione distintiva per identificare una persona particolare da un oggetto. |
| Condividono le stesse proprietà necessarie, quindi c'è solo una | Un numero qualsiasi di persone può condividere lo stesso record. |
| Sono tre, quindi abbiamo identificato il Padre, il Figlio e lo Spirito Santo | Non abbiamo né interpretato l'operazione come essenziale né escluso uno scambio di identità. |
| Vivo per diversi giorni, quindi vivo per sempre da ora in poi | Non abbiamo una ragione indipendente per escludere un'altra interruzione in seguito. |

La matematica può prendere in considerazione ulteriori prove. Quando le prove riguardano ciò che qualcuno ha detto, chi ha visto o se i documenti sono indipendenti, dobbiamo dire come le abbiamo ottenute e controllate. Lasciamo queste questioni aperte fino ad allora.

## 50

**Fino a che punto ci hanno portato i tre libri?**

Il cambiamento più utile qui è stato quello di fare tre domande separate che possiamo testare. Qualcosa è possibile? Deve reggere in ogni caso? Abbiamo identificato una persona in particolare?

| Fase | Quello che abbiamo controllato | Come leggere il conteggio |
| --- | --- | --- |
| Il primo libro | Condivisione dell'acqua, testimonianza, argomentazioni dalla Scrittura e una lettura comune. Le 31 conclusioni scelte possono essere accolte in un modello precedente. | 1 421 risultati nominati, già inclusi i 265 argomenti tratti dalle Scritture. |
| Libro II | Si ricomincia con un dominio non vuoto. Cosa possiamo stabilire senza nomi? Come aggiungiamo separatamente il tempo e l'identità? | 317 risultati nel progetto indipendente e 20 confronti tra libri. |
| Libro III | Recuperare gli oggetti da tutte le operazioni matematiche. Studiate chi può avere tutte le proprietà, cosa richiede tre persone, osservazioni finite e come abbinare le identità. | 314 risultati nel progetto indipendente e 26 confronti tra libri. |

**Perché opporsi all'aggiunta di tutti i numeri come misura di successo?**

Alcune prove controllano le direzioni opposte della stessa affermazione. Alcuni danno esempi contrari. Altri semplicemente controllano un calcolo delle date. Riutilizzare un teorema precedente in un nuovo confronto non ci dà un secondo pezzo di prova storica indipendente.

Se chiediamo una dottrina completa derivata solo dall'esistenza di almeno una cosa senza assumere alcuna dottrina cristiana, il nuovo conteggio e il conteggio cumulativo rimangono entrambi pari a zero.

<code dir="ltr">Il libro III spiega individualmente 340 risultati. Dottrine complete derivate dall&#x27;esistenza di qualcosa da solo · 0.</code>

Per verificare una particolare modifica, aprire il file di avanzamento della ricerca nella cartella principale. I numeri dalla pagina 6 in poi seguono questo registro. Le voci 18 e 19 forniscono un esempio concreto di guasto e della sua riparazione.

## 51

**Cosa ha controllato esattamente il Lean 4?**

Per evitare che i vecchi file prestino supporto ad un nuovo argomento, abbiamo prima compilato il volume tre da solo in una directory vuota. Solo allora abbiamo costruito un ambiente separato per i primi due volumi e compilato il file che li confronta.

**Tre controlli con diversi lavori**

- Ripeti le prove. Il kernel Lean 4.14.0 ha riprodotto 616 dichiarazioni sicure nel progetto autonomo e 32 nel confronto tra i libri. Nessuna delle due parti ha aggiunto un assioma logico. Le dichiarazioni includono definizioni e risultati di supporto, quindi ce ne sono più di teoremi scritti a mano.

- Verificare se gli errori vengono catturati. Abbiamo fornito 18 giudizi deliberatamente sbagliati, tra cui una data spostata di una fessura. Tutti sono stati respinti. Le loro versioni corrette sono tutte passate.

- Calcolare esempi in modo indipendente. Un altro programma elencava le piccole tabelle una per una. Ha seguito gli stati alla prima ripetizione prima di decidere le letture successive ed inoltre ha controllato 900 costruzioni di lunghezze differenti.

| Quello che abbiamo elencato | Gamma coperta | Conteggio |
| --- | --- | --- |
| Set non vuoti di possibili situazioni | Da uno a quattro oggetti, con qualcuno in ogni scena. | 32,902 |
| Tabelle in cui la sostituzione degli input conserva il risultato | Da uno a quattro oggetti, elencati per primi e poi testati per la rinominazione | 1,049,314 |
| Combinazioni di passaggi, punti di partenza e letture | Da uno a cinque stati, con 3 413 regole per fare un passo | 517,066 |

Non abbiamo aggiunto assiomi logici e ci affidiamo ancora ai fondamenti logici di Lean. La lista di controllo mostra le dipendenze standard come l'estensionalità proposizionale, la scelta classica e i tipi di quoziente. Dobbiamo decidere noi stessi quale calendario corrisponda alla storia reale.

In stampa, ogni pagina elenca i teoremi correlati ai piedi. Nel libro elettronico, selezionare un nome per la sua spiegazione. Il lettore offline fornisce anche le condizioni originali, la prova e la riga nel file sorgente.

## 52

**Quale domanda dovremmo perseguire dopo?**

Se ciò fosse realmente accaduto, quale osservazione sarebbe diversa da quella che avremmo osservato se non fosse mai accaduto? Questa domanda ci porta più vicino all'ultimo passo piuttosto che aggiungere più proprietà ideali alle nostre ipotesi.

**Trasformare tre lacune in domande che potremmo risolvere con le prove**

Chi è la persona? Una volta che conosciamo il primo, gli altri due possono ancora scambiarsi i posti. Quale informazione sarebbe falsa se lo facessero? Qualsiasi cosa rimanga la stessa non puo' identificare la seconda persona. La prossima volta potremmo iniziare con una tabella di indizi che possono essere controllati in modo indipendente per l'identità.

Cosa rende qualcuno la stessa persona? Due risposte identiche possono venire da una persona o da qualcuno che risponde per loro. Separare corpo, memoria, identità e testimonianza per vedere che tipo di continuità abbiamo mostrato. Il libro precedente ha dato un controesempio che coinvolge un sostituto.

Perché la vita non sarebbe mai più interrotta? Questo libro fornisce un limite sufficientemente forte sul numero di stati. Se non abbiamo motivo di pensare che la realtà lo soddisfi, cerchiamo un'altra legge che escluda un'ulteriore interruzione. Poi controlla se quella legge ripete semplicemente "non morire mai più".

**Mantieni lo stesso standard la prossima volta.**

Ogni volta che proviamo una nuova condizione, scrivi da dove proviene. Allora costruisci due casi il piu' simili possibile. Se mantengono la condizione e danno conclusioni opposte, salvare il controesempio. Se lo escludiamo, controlliamo che almeno un caso rimanga possibile.

Prendere sul serio la fede comincia con questo passo. Che cosa segue dalle nostre premesse? Dove dobbiamo fidarci di un testimone? Cosa rimane sconosciuto?

<code dir="ltr">Questo round finisce con le condizioni sulla struttura e le prove. L&#x27;identificazione della persona reale richiede ancora motivi indipendenti.</code>

L'indice in lingua semplice comincia alla pagina successiva. Se sei venuto per la discussione, puoi chiudere il libro qui.

## 53

**Cosa ci dice ogni prova?**

Ogni teorema ha una spiegazione in una frase in cinese. Per controllarne uno, guardate qui sotto il suo argomento. Selezionando il nome inglese in calce alla pagina si arriva direttamente alla sua spiegazione.

- [Lasciando tutto immutato e reimpostando tutto · 54](book-3-2.md#54)

- [Come leggere una tabella delle operazioni · 55](book-3-2.md#55)

- [Ricostruire il mondo insieme ad ogni azione · 56](book-3-2.md#56)

- [Una relazione può puntare in una sola direzione? · 57](book-3-2.md#57)

- [Rinomina da sola e trasformazioni arbitrarie · 58](book-3-2.md#58)

- [Avendo ogni proprietà che non può essere evitata · 59](book-3-2.md#59)

- [Una lista finita e una soglia infinita · 60](book-3-2.md#60)

- [Vedere lo stesso colore e riconoscere la stessa persona · 61](book-3-2.md#61)

- [La condizione per non essere mai assenti · 62](book-3-2.md#62)

- [Il costo del test per una dipendenza comune · 63](book-3-2.md#63)

- [Perché due input implicano una terza persona? · 64](book-3-2.md#64)

- [Lavorare a ritroso da tre persone a un'operazione · 65](book-3-2.md#65)

- [E se potessimo restituire una lista? · 66](book-3-2.md#66)

- [Possiamo dare i nomi delle tre persone? · 67](book-3-2.md#67)

- [Prendersi cura di noi stessi e di tutti · 68](book-3-2.md#68)

- [Qualsiasi numero di persone che emettono inviti · 69](book-3-2.md#69)

- [Combinando le risposte di tutti · 70](book-3-2.md#70)

- [Cercando una persona nelle risposte · 71](book-3-2.md#71)

- [Trascrizione e numerazione interna · 72](book-3-2.md#72)

- [Registrando ogni azione · 73](book-3-2.md#73)

- [Qualsiasi numero di giorni ad un ritmo fisso · 74](book-3-2.md#74)

- [Avanzare il tempo un passo alla volta · 75](book-3-2.md#75)

- [Apparendo di nuovo e scomparendo di nuovo · 76](book-3-2.md#76)

- [Lo stato nell’ultimo giorno di interruzione · 77](book-3-2.md#77)

- [Contare gli stati completi · 78](book-3-2.md#78)

- [Cosa può dirci un campione finito sul futuro? · 79](book-3-2.md#79)

- [Un quadrante rotante e un contatore che si ferma · 80](book-3-2.md#80)

- [Esclusione di campioni impossibili · 81](book-3-3.md#81)

- [Un orologio intero che possiamo far funzionare all'indietro · 82](book-3-3.md#82)

- [Informazioni nascoste all'inizio · 83](book-3-3.md#83)

- [Un limite inferiore sui due percorsi combinati · 84](book-3-3.md#84)

- [La stessa macchina può ospitare due futuri? · 85](book-3-3.md#85)

- [Quando dobbiamo ancora vedere un singolo recupero · 86](book-3-3.md#86)

- [Ogni lettura da ora in poi · 87](book-3-3.md#87)

- [Come possiamo eliminare le differenze che non possiamo vedere? · 88](book-3-3.md#88)

- [Quale indizio di identità può darci il calendario? · 89](book-3-3.md#89)

- [L'operazione originale nel volume precedente e la voce 8 · 90](book-3-3.md#90)

- [Le letture giornaliere al punto 17 · 91](book-3-3.md#91)

- [Confronto tra identità e calendario · 92](book-3-3.md#92)

Ogni voce di riferimento riassume il punto di una prova in una frase. A volte devi leggerlo con le condizioni in cima alla pagina. Per le premesse complete e il codice sorgente, aprire la sezione di prova del lettore offline. Il numero accanto al nome del file e' la riga del codice sorgente.

## 54

**Lasciando tutto immutato e reimpostando tutto**

Consentire a ogni funzione matematica di un insieme a se stessa. I primi tre risultati spiegano la corrispondenza a due vie. Poi chiediamo quali operazioni possiamo riconoscere solo dal modo in cui si combinano in sequenza.

Iso.injective Change.lean 31

Una rinominazione che possiamo annullare in entrambe le direzioni non dà mai agli oggetti distinti lo stesso nome.

Iso.onto Change.lean 35

Ogni nuovo nome ha un vecchio nome che gli corrisponde. Nessun nome rimane senza un proprietario.

Iso.same Change.lean 39

Se due corrispondenze reversibili concordano in ogni punto in avanti, devono concordare anche in retromarcia.

Change.identity\_only Change.lean 61

Esattamente una operazione lascia il risultato invariato quando viene posizionato prima o dopo qualsiasi operazione.

Change.center Change.lean 65

Di tutte le funzioni da un insieme a se stesso, solo l'identità può scambiare posti con ogni operazione in una sequenza.

Change.erases Change.lean 73

L'invio di ogni input allo stesso posto cancella l'effetto di qualsiasi cosa fatta nel passaggio precedente.

Change.represented Change.lean 75

Per un'operazione che cancella ogni passaggio precedente, un input ci dice ogni output.

Change.reset\_inj Change.lean 78

Spedire tutto a una destinazione e spedire tutto a una diversa destinazione sono due operazioni diverse.

## 55

**Come leggere una tabella delle operazioni**

Applicare una operazione dopo l'altra si chiama composizione. Qui dobbiamo distinguere un mondo vuoto da un mondo contenente almeno un oggetto.

Change.points Change.lean 80

Finché esiste un oggetto, ogni operazione che cancella completamente il passaggio precedente corrisponde a una destinazione unica.

Change.composition Change.lean 88

Manda tutto ad A, poi esegui un'operazione. La destinazione è dove l'operazione invia A.

Change.determined Change.lean 90

Se due operazioni concordano dopo ogni reset, sono la stessa operazione.

Change.closed Change.lean 99

In un mondo non vuoto i reset formano un gruppo di operazioni non vuoto. Mettere qualsiasi operazione prima o dopo un reset dà comunque un reset.

Change.least Change.lean 105

Ogni insieme non vuoto di operazioni che rimane chiuso sotto l'aggiunta di qualsiasi operazione prima o dopo i suoi membri contiene tutti i reset.

Change.exceptional Change.lean 112

In un mondo vuoto, anche l'operazione di identificazione cancella ogni passo precedente, ma non riusciamo a trovare la destinazione.

Change.collision Change.lean 117

Un mondo vuoto e un mondo con un solo oggetto hanno tabelle di operazioni corrispondenti, ma i loro oggetti non possono essere abbinati uno a uno.

## 56

**Ricostruire il mondo insieme ad ogni azione**

Le due tabelle devono corrispondere voce per voce e preservare la composizione. L'unicità riguarda la corrispondenza data tra le tabelle.

Recover.reverse Recover.lean 15

Se l'abbinamento delle operazioni in avanti preserva la composizione, l'abbinamento all'indietro la preserva anch'esso.

Recover.carries Recover.lean 22

Un'operazione che cancella qualsiasi passaggio precedente in una tabella mantiene questa abilità nella tabella corrispondente.

Recover.transports Recover.lean 30

Traduci un reset nell'altra tabella e prova qualsiasi input per leggere la sua nuova destinazione.

Recover.decoder\_left Recover.lean 34

Traduci la destinazione di un reset all'altra tabella e indietro. Abbiamo recuperato l'oggetto originale.

Recover.acts Recover.lean 44

La corrispondenza che recuperiamo dai reset coincide perfino con quello che ogni operazione fa ad ogni oggetto.

Recover.unique Recover.lean 50

Se due modi di abbinare gli oggetti spiegano entrambi la stessa corrispondenza tra tabelle di operazioni, i due abbinamenti devono coincidere.

Recover.reconstruction Recover.lean 59

Quando entrambi i lati sono non vuoti, ogni coppia di operazioni che conserva la composizione proviene esattamente da una coppia di oggetti.

Recover.lifting Recover.lean 70

Dato un abbinamento di oggetti, tradurre indietro al vecchio nome, eseguire l'operazione e tradurre in avanti. Questo dà la corrispondente tabella delle operazioni.

Recover.forced Recover.lean 78

Una volta che abbiamo fatto corrispondere come ogni operazione agisce su ogni oggetto, la traduzione tra le tabelle è fissata.

Recover. exact\_correspondence Recover.lean 86

Per due mondi non vuoti la traduzione data delle operazioni conserva la composizione esattamente quando proviene da una rinominazione unica degli oggetti.

## 57

**Una relazione può puntare in una sola direzione?**

Richiedere che la relazione rimanga invariata in ogni ridenominazione uno-a-uno. Qui non abbiamo un punto di partenza fisso che deve rimanere al suo posto.

Symmetry.swap Symmetry.lean 8

Scegli due oggetti. Possiamo scambiare solo i loro nomi e tenere tutti gli altri al loro posto.

Symmetry.pair Symmetry.lean 23

Prendete due coppie ordinate, ognuna contenente oggetti distinti. Possiamo abbinare simultaneamente il primo al primo e il secondo al secondo.

Symmetry.equal\_cases Symmetry.lean 40

Una relazione immutata dalla rinominazione dà la stessa risposta ogni volta che confrontiamo un oggetto con se stesso.

Symmetry.distinct\_cases Symmetry.lean 45

Sotto la stessa regola, ogni volta che le due estremità differiscono otteniamo la stessa risposta qualunque coppia scegliamo.

Symmetry.classification Symmetry.lean 50

Una relazione binaria immutata dalla rinominazione ha esattamente quattro forme possibili. Può valere per nessuna coppia, per coppie uguali, per coppie distinte o per tutte le coppie.

Symmetry.mirror Symmetry.lean 80

Per una relazione binaria indipendente dai nomi, invertire l'ordine di due oggetti preserva la verità della relazione.

Symmetry.no\_strict Symmetry.lean 84

Supponiamo che una relazione non possa mai reggere al contrario quando regge in avanti. Se ogni rinomina lo conserva, non regge da nessuna parte.

Symmetry.no\_favorite Symmetry.lean 88

Un oggetto rimane al suo posto sotto ogni rinomina esattamente quando ogni oggetto è uguale ad esso.

## 58

**Rinomina da sola e trasformazioni arbitrarie**

I primi quattro risultati riguardano il cambio di nome all'interno di un solo mondo. I prossimi quattro richiedono anche un accordo quando facciamo liste e raggruppiamo le persone in qualsiasi ordine, anche in gruppi di diverse dimensioni.

Intrinsic.table\_bound Intrinsic.lean 15

Anche se possiamo consultare l'intera tabella delle operazioni, rimangono solo quattro tipi di relazione tra le destinazioni di reset quando i nomi sulla tabella non ricevono alcuna preferenza.

Intrinsic.choices Intrinsic.lean 25

Una funzione da un insieme a se stessa che rispetta ogni rinomina lascia tutto al suo posto o invia ogni oggetto al suo unico altro.

Intrinsic.two\_only Intrinsic.lean 47

Se ogni oggetto ha esattamente una destinazione diversa da se stesso, allora da qualsiasi punto l'intero insieme è costituito da quel punto e dal suo partner.

Intrinsic.flip\_example Intrinsic.lean 54

Invertire true e false commuta con ogni rinomina ma non deve commutare con ogni funzione dall'insieme a se stesso.

Pick.impartial Pick.lean 13

Consentire anche qualsiasi riarrangiamento delle posizioni di input e gli unici elenchi rimasti sono l'elenco vuoto, tutti nominati o tutti nel gruppo.

Pick.projection Pick.lean 34

In ogni gruppo non vuoto, scegliere esattamente una persona in modo da rispettare ogni fusione equivale a copiare una particolare posizione fissa.

Pick.no\_slot Pick.lean 60

Se il risultato deve essere unico, tutte le posizioni uguali e la regola compatibile con la fusione, può esistere una sola posizione di ingresso.

Pick.unpointed Pick.lean 67

Senza posizioni di input, nessun modo di scegliere una persona funziona per tutti i gruppi non vuoti.

## 59

**Avendo ogni proprietà che non può essere evitata**

“Inevitabile” significa solo che in ogni scena qualcosa ha la proprietà. Possiamo testare ogni proprietà, anche quella che esclude un particolare candidato.

Bearer.excludes Bearer.lean 23

Con qualcuno in ogni scena, "si può sempre trovare qualcun altro" fallisce esattamente quando c'è una scena con questa persona da sola.

Bearer.characterization Bearer.lean 36

Un oggetto ha tutte le proprietà che qualcuno in ogni scena ha se e solo se c'è una scena in cui solo è presente.

Bearer.fixed\_iff Bearer.lean 43

Essere sempre presente e avere tutte le caratteristiche inevitabili richiede esattamente che la persona appaia in ogni scena e che appaia sola in almeno una.

Bearer.one Bearer.lean 47

Una volta che qualcuno è sempre presente e ha tutte le proprietà inevitabili, qualsiasi altra persona sempre presente deve essere la stessa persona.

Bearer.unique Bearer.lean 51

Avere esattamente una persona di questo tipo equivale a qualcuno che non è mai assente e che può apparire da solo in una scena.

Bearer.interchange Bearer.lean 59

Possiamo combinare qualsiasi insieme di proprietà inevitabili in ogni scena esattamente quando ogni scena contiene qualcuno che può apparire da solo.

Bearer.conjunction Bearer.lean 69

Se possiamo combinare un numero qualsiasi di proprietà inevitabili contemporaneamente, possiamo sicuramente combinare qualsiasi due.

Bearer.uniform Bearer.lean 74

Avere un unico portatore costante equivale ad avere un oggetto le cui proprietà sono esattamente le proprietà inevitabili.

## 60

**Una lista finita e una soglia infinita**

Una scena può avere molti oggetti. La domanda è se un oggetto in ogni scena può soddisfare l'intera lista contemporaneamente.

Conjunction.finite\_list Conjunction.lean 10

Se ogni scena non è vuota e possiamo combinare qualsiasi due proprietà inevitabili, possiamo anche combinare qualsiasi lista finita.

Conjunction.finite\_scene Conjunction.lean 29

In una scena con un numero finito di candidati, essere in grado di combinare le proprietà in coppia ci permette di trovare un candidato che ha tutte le proprietà contemporaneamente.

Conjunction. finite\_equivalence Conjunction.lean 53

Se ogni scena ha un cast finito e non vuoto, combinare due proprietà qualsiasi equivale a combinarne un numero qualsiasi.

Conjunction.filled Conjunction.lean 67

Il controesempio permette solo scene contenenti numeri naturali arbitrariamente grandi. Ogni tale scena è in effetti nonempty.

Conjunction.eventually Conjunction.lean 72

In questo esempio una proprietà appartiene a qualcuno in ogni scena esattamente quando ogni numero oltre una certa soglia la ha.

Conjunction.jointly Conjunction.lean 89

Possiamo superare due soglie insieme, quindi qualsiasi due di queste proprietà possono essere soddisfatte contemporaneamente.

Conjunction.none\_all Conjunction.lean 95

Per ogni numero candidato c'è una soglia che non riesce a cancellare che qualcuno cancella sempre.

Conjunction.finite\_only Conjunction.lean 101

La regola per la combinazione di due proprietà può valere anche quando la combinazione di tutte le proprietà fallisce.

## 61

**Vedere lo stesso colore e riconoscere la stessa persona**

Se le domande dipendono solo dal colore del distintivo, tutti i presenti possono dare un solo tipo di lettura. Più avanti in questa pagina permettiamo tutti gli elenchi non vuoti.

Resolution.image Resolution.lean 14

Con una sola lettura visibile, una domanda su quella lettura dà lo stesso risultato di una domanda sull'oggetto che ha prodotto la lettura.

Resolution.class\_only Resolution.lean 24

Avere tutte le proprietà inevitabili visibili equivale ad avere una scena in cui tutti i presenti danno la stessa lettura di questo oggetto.

Resolution.recovers Resolution.lean 39

Se le letture distinguono due individui, i test basati sulle letture sono forti quanto i test diretti degli individui.

Resolution.blurred Resolution.lean 49

Due persone appaiono sempre insieme con distintivi dello stesso colore. Entrambi si qualificano per colore, eppure nessuno ha tutte le inevitabili proprietà degli individui.

Resolution.bare Resolution.lean 64

Consente ogni lista non vuota. Qualcuno su ogni lista che ha una proprietà significa esattamente che tutti ce l'hanno.

Resolution.everybody Resolution.lean 74

Quando tutti gli elenchi non vuoti sono consentiti, ogni oggetto ha ogni proprietà inevitabile.

Resolution. unavoidable\_person Resolution.lean 76

Quando tutti gli elenchi non vuoti sono consentiti, qualcuno non è mai assente esattamente quando non c'è nessun altro.

Resolution.no\_name Resolution.lean 85

Data almeno una scena da controllare, una proprietà immutata da ogni rinomina che qualcuno ha in ogni scena deve appartenere a tutti.

## 62

**La condizione per non essere mai assenti**

Qui A dipende da B significa solo che B è presente ogni volta che A è. Quando l'insieme delle apparizioni cresce strettamente, la nuova persona appare in almeno una scena in più.

Support.chain Support.lean 19

Se A non può essere presente senza B, e B non può essere presente senza C, allora A non può essere presente Senza C.

Support.profiles Support.lean 22

Due persone dipendono l'una dall'altra per le loro apparizioni esattamente quando i loro registri concordano scena per scena.

Support.ground Support.lean 29

Con qualcuno in ogni scena, le persone da cui tutti dipendono sono proprio quelle presenti in ogni scena.

Support.prevailing Support.lean 36

Se ogni coppia ha una dipendenza condivisa, le persone le cui apparenze non possono essere ingrandite sono esattamente quelle da cui tutti dipendono.

Support.climb\_from Support.lean 44

Se l'insieme di apparenze di ogni oggetto può essere estritamente ingrandito, possiamo iniziare da qualsiasi oggetto e costruire una catena ascendente senza fine.

Support.either Support.lean 50

Data una dipendenza condivisa per ogni coppia, o qualcuno non perde mai una scena o possiamo iniziare con l'oggetto scelto e ingrandire l'insieme delle apparizioni per sempre.

Support.criterion Support.lean 62

Dato un candidato, nessuna scena vuota e nessun allargamento infinito, qualcuno è sempre presente esattamente quando ogni coppia ha una dipendenza condivisa.

Support.one\_profile Support.lean 73

Una volta che qualcuno è sempre presente, c'è un solo modello di apparenze condivise da tutte queste persone.

Support.individuals Support.lean 80

Dato che qualcuno è sempre presente, l'unicità richiede anche che due membri di quel gruppo siano identici.

Support.collapse Support.lean 89

Supponiamo che qualcuno non perda mai una scena. La loro presenza garantisce la presenza di tutti esattamente quando tutti sono sempre presenti.

## 63

**Il costo del test per una dipendenza comune**

I primi due risultati chiedono quali elenchi conservano tutte le dipendenze. Poi diamo controesempi e costruiamo un modello in cui un numero qualsiasi di persone condivide un record di apparizioni.

Scenes.generated Scenes.lean 13

I nuovi elenchi che conservano ogni regola della forma "se A è presente, B è presente" sono esattamente quelli fatti prendendo i membri comuni degli insiemi di scene e quindi combinando i gruppi risultanti.

Scenes.robust Scenes.lean 25

Con qualcuno in ogni scena, chiunque sia sempre presente appare anche su ogni nuova lista non vuota che conserva le dipendenze originali.

Scenes.unbounded Scenes.lean 34

In ogni scena faccia apparire i numeri al di sopra della soglia. Ogni coppia ha una dipendenza condivisa, eppure le apparenze possono crescere per sempre e nessuno è sempre presente.

Scenes.separated Scenes.lean 49

Lasciate che due persone si presentino da sole. Una crescita infinita è impossibile, eppure non c'è dipendenza condivisa.

Scenes.common Scenes.lean 63

Scegli un gruppo di persone non vuoto e tienili presenti per tutto il tempo. Aggiungi un visitatore occasionale. Entrambe le condizioni aggiuntive sono ancora valide.

Scenes.exact\_copies Scenes.lean 83

In questi esempi le persone sempre presenti corrispondono al gruppo scelto uno a uno, qualunque fosse quel gruppo.

## 64

**Perché due input implicano una terza persona?**

Ritorna una persona dallo stesso gruppo ogni volta. Scambiare gli input conserva la risposta e rinominare tutti uno per uno rinomina la risposta di conseguenza. L’operazione non individua nessuno in anticipo.

Pairing.neither Pairing.lean 22

Se l'ordine e i nomi non danno alcun vantaggio secondo la regola, lo scambio di due input distinti mostra che nessuno degli input può essere la risposta.

Pairing.no\_fourth Pairing.lean 34

Se la risposta è al di fuori dei due input, ogni candidato al di fuori di loro deve essere uguale a quella risposta.

Pairing.trio Pairing.lean 41

Due input distinti insieme all'output elencano già l'intero gruppo che soddisfa le regole.

Pairing.size Pairing.lean 50

Dati due oggetti distinti e un'operazione che rispetta lo scambio e la rinomina in questo modo, ci sono esattamente tre oggetti.

Pairing.diagonal Pairing.lean 54

Inserisci lo stesso oggetto due volte e l'unico risultato possibile è l'oggetto stesso.

Pairing.value Pairing.lean 61

Per input uguali restituire l'input. Per input distinti restituire l'unica persona rimasta.

Pairing.determined Pairing.lean 66

Sullo stesso gruppo, al massimo un'operazione a valore singolo può soddisfare entrambe le esigenze.

Pairing.recovers Pairing.lean 74

Abbinare un input con la prima risposta e recuperiamo l'altro input originale.

Pairing.nonassoc Pairing.lean 81

Con più di una persona, cambiare le parentesi in una sequenza di operazioni può cambiare la risposta cambiando la coppia che usiamo per prima.

Pairing.no\_anchor Pairing.lean 89

Anche se un cambio di nome deve preservare la tabella completa delle operazioni, possiamo comunque spostare qualsiasi persona che nominiamo in anticipo.

## 65

**Lavorare a ritroso da tre persone a un'operazione**

Ora lavora indietro. Con più di una persona, richiedere che questa operazione esista è logicamente equivalente a richiedere tre persone.

Cardinal.transport Cardinal.lean 9

Se tre persone distinte compongono l'intero gruppo, lo fanno ancora dopo qualsiasi rinominazione uno-a-uno.

Cardinal.any\_pair Cardinal.lean 19

Dato un gruppo di esattamente tre, scegli due persone diverse. Possiamo sempre fornire il terzo.

Cardinal.answer Cardinal.lean 25

Con tre persone la regola restituire l'input se i due sono d'accordo, altrimenti restituire la persona rimanente ha sempre una risposta unica.

Cardinal.construct Cardinal.lean 38

Un gruppo di esattamente tre ammette sempre un'operazione unica che ignora l'ordine e non dà alcuna preferenza ai nomi.

Cardinal.exact\_three Cardinal.lean 59

Una volta che ci sono più di una persona, l'esistenza di tale operazione equivale all'esistenza di esattamente tre persone.

Cardinal.unrestricted Cardinal.lean 62

Includere anche il gruppo vuoto. Un'operazione unica di questo tipo esiste esattamente quando c'è al massimo un membro o esattamente tre.

Cardinal.few\_names Cardinal.lean 74

Utilizzare blank, no e yes per costruire un esempio con esattamente tre possibilità.

Cardinal.not\_two Cardinal.lean 78

Nessuna operazione a valore singolo su un gruppo di soli due soddisfa entrambi i requisiti.

Cardinal.independent Cardinal.lean 85

Con due persone possiamo soddisfare entrambi i requisiti separatamente, eppure nessuna operazione soddisfa entrambi.

Cardinal.actual\_model Cardinal.lean 89

Un modello concreto ha dipendenze condivise, nessuna crescita infinita, tre persone sempre presenti e un'operazione unica di questo tipo.

Cardinal.single\_profile Cardinal.lean 100

Se più di una persona è sempre presente e l'operazione esiste, otteniamo un modello di apparizioni con tre persone che lo condividono. Il popolo rimane distinto.

## 66

**E se potessimo restituire una lista?**

Un elenco può includere più persone. Mantenere i requisiti per la rinominazione arbitraria e lo scambio dei due ingressi. Alla fine dovremo di nuovo fare una sola scelta.

Options.inclusive Options.lean 14

Se possiamo elencare entrambi gli input come risposta, non possiamo dare alcuna preferenza ai nomi o all'ordine in un gruppo di qualsiasi dimensione.

Options.inputs Options.lean 19

Per una data coppia, un elenco che rispetti gli swap e la rinominazione deve includere entrambi gli input o nessuno dei due.

Options.outsiders Options.lean 25

Per la stessa coppia di input, l'elenco deve includere anche tutte le altre persone o nessuna di esse.

Options.four Options.lean 31

Ogni coppia consente quindi solo quattro forme di lista, nessuno, i due ingressi, tutti gli altri o tutti.

Options.single Options.lean 57

Se la lista giusta per ogni coppia di input ha esattamente una persona, possiamo recuperare un'operazione a valore singolo che soddisfa entrambe le regole.

Options.no\_input\_only Options.lean 66

Con più di una persona, l'operazione non può sempre scegliere la sua risposta tra i due input.

Options.no\_enlarging Options.lean 71

Se ci sono già diverse persone e questa operazione di scelta singola è possibile, l'aggiunta di un nuovo oggetto rende impossibili gli stessi requisiti.

## 67

**Possiamo dare i nomi delle tre persone?**

Sapere chi ricopre ciascuno dei due ruoli va oltre l'identificare solo il primo in anticipo. L'operazione su coppie non può fornire la seconda identità da sola.

Names.labels Names.lean 13

Possiamo abbinare una lista ordinata di tre persone uno a uno con tre simboli distinti.

Names.match\_three Names.lean 35

Dato un elenco ordinato completo di tre su ciascun lato, c'è solo un modo per abbinarli voce per voce in ordine.

Names.two\_anchors Names.lean 45

Una volta che due nomi distinti in ciascuno dei due gruppi di tre sono abbinati, il terzo nome e l'intera tabella di abbinamento sono fissati.

Names.one\_anchor Names.lean 59

Se troviamo solo il primo nome, abbiamo due modi diversi per trovare gli altri.

Names.operation\_natural Names.lean 67

Qualsiasi accoppiamento uno-a-uno tra gruppi che soddisfano le regole preserva automaticamente l'operazione.

Names.order\_matters Names.lean 75

Anche quando l'operazione deve essere conservata, fissare la prima persona lascia due coppie che non sono d'accordo sul secondo.

## 68

**Prendersi cura di noi stessi e di tutti**

La nostra condizione aggiuntiva richiede lo stesso risultato sia che gruppiamo le persone prima di fare un elenco o di fare prima l'elenco e poi combinare i gruppi. Entrare nella lista e' un esempio di relazione.

Scope.renames Scope.lean 20

Se l'elaborazione di elenchi è conforme a tutti i metodi di fusione dei gruppi, anche un semplice cambio di nome preserva la regola.

Scope.test Scope.lean 25

Mettere la persona in esame in un gruppo da solo e tutti gli altri in un altro. Questo prova l'appartenenza all'elenco usando solo due gruppi.

Scope.other Scope.lean 38

Quando la persona considerata differisce da quella che fa l'elenco, ogni gruppo dà lo stesso giudizio come un test a due persone.

Scope.two\_to\_one Scope.lean 43

Se è possibile selezionare un'altra persona, la fusione di quella persona con quella che ha creato la lista deve inserire il proprio gruppo nella lista.

Scope.self Scope.lean 54

L'esempio delle due persone ci dice se qualcuno includerà se stessi. Anche un gruppo di una persona segue lo stesso giudizio.

Scope.universal Scope.lean 70

Se le liste concordano sempre dopo la fusione, scegliere qualcun altro anche solo una volta costringe la regola a scegliere tutti in ogni gruppo.

Scope.classification Scope.lean 78

Esattamente tre tipi di regole funzionano in ogni fusione. Non scegliere nessuno, scegliere solo te stesso o scegliere tutti.

Scope.selfish Scope.lean 100

Elencare solo se stessi supera ogni test di raggruppamento e lascia ancora qualcuno fuori in un gruppo di due.

Scope.others\_fail Scope.lean 104

Elencare solo altre persone non dà alcuna preferenza ai nomi, ma la fusione dei nomi può cambiare i gruppi selezionati.

## 69

**Qualsiasi numero di persone che emettono inviti**

Ci possono essere infinite posizioni di ingresso o nessuna. Una persona può occuparne diverse. Anche quando il numero di persone cambia, le liste devono corrispondere prima e dopo il raggruppamento.

Lists.unnamed Lists.lean 20

Prendiamo due oggetti che non hanno nomi. Se uno e' selezionato, lo e' anche l'altro.

Lists.extra\_copies Lists.lean 29

Nella prova con un'etichetta separata in ogni posizione, se viene selezionato un oggetto aggiuntivo, verrà selezionato qualsiasi numero di oggetti aggiuntivi.

Lists.generic Lists.lean 40

Per verificare quale posizione di input viene copiata, una persona senza nome per il confronto funziona altrettanto bene di qualsiasi numero.

Lists.formula Lists.lean 58

Possiamo ricostruire l'elenco da due fatti. Includiamo una persona anonima? Quali posizioni di ingresso copiamo?

Lists.classification Lists.lean 78

Un modo di elencare le persone che funziona con ogni raggruppamento seleziona sempre tutti o copia solo un insieme fisso di posizioni.

Lists.no\_accidental\_extra Lists.lean 96

La regola seleziona qualcuno mai nominato in almeno un caso esattamente quando seleziona sempre tutti.

Lists.unique\_positions Lists.lean 107

Se la regola copia sempre un set fisso di posizioni di input, possiamo identificare quel set in modo univoco.

## 70

**Combinando le risposte di tutti**

La ripetizione di una relazione dello stesso tipo lascia la decisione inalterata. Un voto sì o no deve anche rispettare l'accordo unanime in un gruppo non vuoto.

Judgment.range\_test Judgment.lean 13

Un giudizio ignora le segnalazioni ripetute esattamente quando dipende solo da quali segnalazioni distinte si verificano.

Judgment.mixed Judgment.lean 40

Ogni volta che qualcuno vota sì e qualcuno no, la fusione si ripete riducendo il caso a un sì e un no.

Judgment.signs Judgment.lean 54

Passare l'approvazione all'unanimità e respingere l'opposizione all'unanimità ha già posto la soglia da qualche parte tra un sì e tutti quelli che dicono sì.

Judgment.classification Judgment.lean 68

Se un sì e un no passano, un sì è sufficiente. Se perdono, passa solo un sì unanime.

Judgment.alternatives Judgment.lean 85

In tutti i gruppi non vuoti le due condizioni lasciano solo questi due modi di decidere.

Judgment.some\_rule Judgment.lean 92

Passare ogni volta che qualcuno dice di sì rispetta sia l'unanimità che le ripetizioni di fusione. Un voto per ciascun passaggio.

Judgment.all\_rule Judgment.lean 103

Chiedere a tutti di dire di sì soddisfa anche entrambe le esigenze. Ogni parte perde un voto.

Judgment. reversal\_impossible Judgment.lean 114

Non possiamo richiedere che la risposta complessiva si inverta quando tutte le risposte individuali si inverte e allo stesso tempo si fondono liberamente rapporti ripetuti.

## 71

**Cercando una persona nelle risposte**

Qui permettiamo qualsiasi domanda vera o falsa su un oggetto. In "Does at least one hold?" la lista delle alternative può essere di qualsiasi lunghezza.

Answer.order Answer.lean 18

Risposte coerenti a ogni "almeno una" domanda richiedono l'accettazione di tutto ciò che deriva da un'affermazione che accettiamo.

Answer.pinpoint Answer.lean 33

Accetta “è A” e rispetta la negazione e l’implicazione. Ogni risposta è quindi d’accordo con chiedere direttamente sulle proprietà di A.

Answer.identifiable Answer.lean 43

Se un insieme completo di risposte rappresenta sia A che B, devono essere lo stesso oggetto.

Answer.exact\_point Answer.lean 46

Secondo le regole di negazione e implicazione, un sì a qualche domanda che nomina solo una persona equivale a identificare in modo univoco l'individuo rappresentato.

Answer.coverage Answer.lean 54

La coerenza con la negazione e le domande arbitrarie "almeno una" costringe un sì ad almeno una domanda su un singolo individuo.

Answer.representation Answer.lean 64

Soddisfare questi due requisiti sulle risposte equivale ad avere esattamente un oggetto le cui proprietà concordano con ogni risposta.

Answer.no\_privilege Answer.lean 75

Se abbiamo anche bisogno di ogni rinomina per preservare queste risposte, ci deve essere esattamente un oggetto. Vale anche l’implicazione inversa.

Answer.diagonal Answer.lean 89

Assegna ad ogni oggetto una sola domanda da sì o da no. Fai ogni domanda sul suo oggetto e inverti la risposta. Questo dà una domanda che manca dall'elenco.

## 72

**Trascrizione e numerazione interna**

I primi quattro risultati estendono le risposte sì o no a letture arbitrarie. I prossimi sette verificano quante domande possiamo inserire in una tabella che dà ad ogni oggetto un numero di domanda.

Readout.recode\_iff Readout.lean 13

Un modo di trasmettere le letture rispetta tutte le conversioni successive esattamente quando ogni punto di ricezione prende sempre il suo valore da una fonte fissa.

Readout.reports Readout.lean 26

Un modo di trasmettere le risposte sì o no rispetta la negazione e ogni "almeno una" domanda esattamente quando proviene da una tabella unica di fonti.

Readout.extend Readout.lean 39

Tale regola per le risposte sì o no si estende esclusivamente a una regola per tutti i tipi di letture che rispetta la conversione.

Readout.reverse\_comp Readout.lean 63

Un rapporto va da A a B e poi a C. Per risalire alla lettura fino alla sua fonte, iniziare da C, tornare indietro attraverso B e terminare in A.

Inside.fixed Inside.lean 13

Fa' ogni domanda sul suo oggetto e cambia le risposte seguendo la stessa regola. Se la domanda risultante è anche nella tabella, la regola deve lasciare invariata almeno una risposta.

Inside.smaller Inside.lean 18

Se una regola cambia ogni risposta, la domanda che costruiamo dalle voci della tabella utilizzando quella regola deve mancare.

Inside.two\_answers Inside.lean 24

Con due possibili risposte distinte, un numero di domanda per oggetto non può coprire ogni domanda.

Inside.capacity Inside.lean 35

Dati gli oggetti che possiamo numerare, una tabella interna di questo tipo può elencare tutte le domande esattamente quando tutte le risposte possibili sono identiche.

Inside.cannot\_close Inside.lean 44

Supponiamo che una tabella interna elenchi ogni domanda in una classe chiusa sotto negazione. Anche la domanda formulata chiedendo a ciascuna voce il proprio numero non può appartenere a tale classe.

Inside.self\_allowed Inside.lean 53

Tutti possono chiedere: "Sono io?" La difficoltà deriva dal tentativo di inserire tutte le possibili domande nella tabella.

Inside.outside Inside.lean 56

Lasciate che le domande stesse fungano da etichette esterne e ogni domanda ha un'etichetta.

## 73

**Registrando ogni azione**

La regola deve applicarsi a ogni sistema con un punto di partenza e azioni. Una traduzione che preservi le azioni deve preservare il risultato. Nel codice l'ultima azione va in cima alla lista.

Word.commutes Word.lean 25

Se una traduzione conserva ciò che fa ogni azione, tradurre dopo qualsiasi sequenza di azioni dà anche un risultato corrispondente.

Word.universal Word.lean 31

Inviare il record vuoto al punto di partenza e rispettare ogni azione. Questo determina in modo unico come tradurre ogni sequenza in uno stato.

Word.remembers Word.lean 39

Sulla macchina che registra solo le azioni, seguendo qualsiasi sequenza da un record vuoto lascia quella stessa sequenza nel file.

Word.read Word.lean 44

Se un metodo comune esegue semplicemente una sequenza di azioni, provandola una volta sul registratore si rivela la sequenza.

Word.action Word.lean 47

Una regola che rispetta tutte le azioni di conservazione della traduzione equivale all'esecuzione di una sequenza unica e fissa di azioni.

Word.every\_word Word.lean 58

Ogni sequenza finita fissata in anticipo funziona in modo coerente su tutte le macchine.

Word.rename Word.lean 64

Rinominare le azioni sul registratore e la sequenza risultante segue la rinominazione voce per voce.

Word.only\_silence Word.lean 69

Con almeno due tipi di azione, una regola comune che rispetta le traduzioni e favorisce anche nessun nome di azione può eseguire solo la sequenza vuota.

Word.no\_labels Word.lean 82

Quando non ci sono alcun tipo di azione, il metodo coerente ci lascia semplicemente al punto di partenza.

## 74

**Qualsiasi numero di giorni ad un ritmo fisso**

I primi cinque risultati chiedono se un modo di scegliere un orario possa funzionare ovunque. I prossimi cinque riparano una macchina e un punto di partenza. Le letture dipendono solo dagli stati completi, ma possiamo variare il test.

Policy.clock Policy.lean 13

Prova un orologio a contare i numeri naturali una volta. Rivela l'unico numero di passi fissi per qualsiasi regola che rispetta tutte le traduzioni che preservano i passi.

Policy.all\_numbers Policy.lean 23

Ogni numero intero fisso non negativo di passi soddisfa questo requisito di coerenza.

Policy.not\_forced Policy.lean 27

Nomina qualsiasi conteggio dei passi. Un'altra regola coerente può richiedere un numero diverso di passaggi.

Policy.double Policy.lean 36

Passare dall'aggiungere uno all'aggiungere due. Partendo da zero e facendo lo stesso numero di passi ora si ottiene il doppio del risultato.

Policy.neutral\_pace Policy.lean 43

Se anche combinando due passaggi in uno deve preservare il risultato di questa stessa regola, può solo restituire il punto di partenza.

Trace.test Trace.lean 20

Un test fisso può produrre un record completo se e solo se ogni visita a un dato stato completo dà la stessa risposta.

Trace.unrestricted Trace.lean 30

Un percorso può supportare qualsiasi registrazione di letture esattamente quando visita un diverso stato completo ogni giorno.

Trace.single Trace.lean 43

Data la regola e il percorso, le osservazioni precedenti stabiliscono una lettura esattamente quando abbiamo già osservato lo stato per quel giorno.

Trace.future Trace.lean 63

Dopo aver osservato attraverso lo slot k, conosciamo tutte le letture esattamente quando lo slot successivo ritorna a uno stato completo che abbiamo visto prima.

Trace.reachable\_known Trace.lean 79

Due test producono la stessa registrazione completa esattamente quando concordano su ogni stato effettivamente visitato.

## 75

**Avanzare il tempo un passo alla volta**

Possiamo applicare la stessa regola più volte. Una ripetizione significa che uno stato completo si verifica di nuovo. Un ritorno all'inizio significa che lo stato è quello nello slot zero.

Step.add Step.lean 17

Fai un tratto di passi e poi un altro. Raggiungiamo lo stesso punto di fare il loro numero combinato di passi direttamente dall'inizio.

Step.move Step.lean 22

Da due stati completi identici, compiendo lo stesso numero di ulteriori passi si ottengono ancora risultati identici.

Step.push Step.lean 26

Una traduzione che conserva un passo conserva anche il risultato di un numero qualsiasi di passi successivi dall'inizio.

Step.count Step.lean 32

Inizia da zero e aggiungi uno ogni volta. La lettura è uguale al numero di passi compiuti.

Step.injective Step.lean 37

Se un passo non unisce mai stati distinti, nessun numero finito di passi li unisce.

Step.forward Step.lean 42

Se uno stato completo ricorre, ogni stato raggiunto successivamente lungo quel percorso ricorre anche.

Step.no\_early\_repeat Step.lean 50

Se lo stato allo slot k non ritorna mai, né quello slot né qualsiasi slot precedente può avere il suo stato ricorrente in seguito.

Step.cycle Step.lean 58

Quando un passo non unisce mai gli stati, una ripetizione ovunque sul percorso equivale al ritorno dello stato iniziale.

Step.far Step.lean 68

Se lo stato iniziale ritorna una volta, tornerà di nuovo oltre qualsiasi scadenza che indichiamo.

Step.rare Step.lean 77

Quando un passo non unisce mai gli stati, lo stato in un momento scelto non ritorna mai significa esattamente che l'intero percorso è privo di ripetizioni.

## 76

**Apparendo di nuovo e scomparendo di nuovo**

Inizia con sì, poi con no dal slot 1 al slot k. Ogni volta che un risultato richiede che la registrazione sia possibile, indicare esplicitamente tale condizione.

Again.earliest Again.lean 24

Con un sì iniziale e k no risposte in fila, nessuno di questi k slot può avere lo stato iniziale.

Again.minimal Again.lean 31

Finché lo stato iniziale rimane fuori durante l'interruzione, dire sì solo allo stato iniziale riproduce il record.

Again.admissible Again.lean 33

Un sì iniziale seguito da k no risposte è possibile esattamente quando la macchina evita lo stato di partenza durante quel tratto.

Again.at\_time Again.lean 38

Dato questo record, ogni test consentito dice di sì in un determinato momento esattamente quando la macchina è tornata allo stato iniziale.

Again.infinitely Again.lean 47

Se lo stato iniziale dà un sì e ricorre, ci sarà un sì successivo per quanto tempo aspettiamo.

Again.weak Again.lean 52

Dato un possibile record di interruzione, ogni prova autorizzata deve dire di nuovo sì esattamente quando si ripete lo stato iniziale.

Again.often\_iff Again.lean 60

Sotto la stessa premessa, le condizioni che garantiscono un altro sì garantiscono anche un ulteriore sì oltre qualsiasi scadenza.

Again.after\_loss Again.lean 65

Ogni prova che inizia con sì e non fornisce un passo successivo deve dire di nuovo sì esattamente quando lo stato iniziale si ripete.

Again.relapse Again.lean 75

Se l'interruzione dura almeno uno slot e lo stato di partenza si ripete, nessuna risposta si ripete anche oltre ogni scadenza.

Again.incompatible Again.lean 85

Se un no può verificarsi oltre ogni scadenza, non c'è tempo dal quale la risposta rimane sì per sempre.

Again.no\_law Again.lean 90

Una sola regola e una possibile interruzione della lunghezza positiva non possono costringere ogni test fisso a dire sì per sempre.

Again.split Again.lean 97

O tutti i test consentiti dicono sì ripetutamente senza rimanere sì o alcuni test consentiti non dicono mai di nuovo sì.

## 77

**Lo stato nell’ultimo giorno di interruzione**

Leggi no dallo slot 1 fino allo slot k e sì per sempre dopo. Per k positivo lo stato all'ultimo no determina se questa lettura è possibile.

Restoration.unpack Restoration.lean 14

Un calendario che inizia con sì, si interrompe per diversi intervalli e poi rimane sì ha sia un'interruzione che un'eventuale continuità.

Restoration.forbid Restoration.lean 21

Se un sì permanente alla fine segue l'interruzione, lo stato completo del suo slot finale non potrà mai tornare.

Restoration.optimistic Restoration.lean 32

Se l'ultimo stato non ritorna mai, escludere tutti gli stati visitati durante l'interruzione. Poi ogni slot dal successivo in poi dice di sì.

Restoration.pessimistic Restoration.lean 44

Sotto la stessa condizione, lasciare che solo lo stato iniziale conti come sì dà un calendario con un solo sì allo slot zero.

Restoration.criterion Restoration.lean 54

Dopo almeno un "no" consecutivo, è possibile un recupero permanente nel giorno specificato esattamente quando lo stato finale dell'interruzione non si ripete mai.

Restoration.eventual Restoration.lean 60

Se qualche lettura alla fine si riprende definitivamente dopo l'interruzione, c'è una lettura che si riprende definitivamente non appena l'interruzione termina.

Restoration.alternatives Restoration.lean 67

Ogni volta che è possibile un recupero permanente, la stessa regola consente anche un'altra lettura che non dice mai di nuovo sì dopo l'interruzione.

Restoration. never\_compelled Restoration.lean 76

Data una possibile interruzione, la sola regola non può far ripristinare in modo permanente ogni lettura immediatamente dopo.

Restoration.all\_lengths Restoration.lean 81

Se un passo non unisce mai gli stati e un record di recupero permanente dopo un'interruzione positiva è possibile, allora ogni record è possibile.

Restoration.shorter Restoration.lean 85

Se è possibile un recupero permanente dopo un'interruzione più lunga, una lettura diversa può produrre anche un'interruzione di durata più breve.

Restoration.boundary Restoration.lean 89

Con un'interruzione di lunghezza zero, un singolo punto stazionario può dare un sì permanente. Non abbiamo piu' bisogno dell'ultimo stato per stare alla larga.

## 78

**Contare gli stati completi**

Contare solo gli stati distinti effettivamente raggiungibili dal punto di partenza prescelto. Le stesse letture possono provenire da diversi stati in giorni diversi.

Size.count\_bound Size.lean 14

Un elenco contenente una sequenza di stati distinti deve essere almeno lungo quanto quella sequenza.

Size.segment Size.lean 28

Se gli stati in un tratto di un percorso sono tutti distinti, qualsiasi limite superiore del conteggio per l'intero percorso deve essere almeno la lunghezza di tale tratto.

Size.grow Size.lean 35

Un limite superiore valido sul conteggio dello stato rimane valido se lo aumentiamo.

Size.collision Size.lean 39

Se sono raggiungibili al massimo n stati, almeno due slot da zero a n condividono già uno stato.

Size.forced\_cycle Size.lean 47

Con un numero finito di stati raggiungibili e nessuna fusione in un passo, lo stato iniziale deve ricorrere.

Size.two\_signs Size.lean 51

In un sistema così finito, una volta che un sì lascia il posto a un no, entrambe le letture si ripetono oltre ogni data futura.

Size.minimum Size.lean 57

Il recupero permanente dopo un'interruzione di k slot consecutivi richiede almeno k più 2 stati completi.

Size.merging Size.lean 61

Se finitamente molti stati raggiungibili producono un recupero permanente, la funzione step non può essere uno a uno su tutto lo spazio degli stati.

Size.autonomous\_cover Size.lean 68

Se lo slot j ripete uno stato precedente, nessun nuovo stato apparirà mai dopo. Vediamo al massimo j stati in tutto.

Size.exact\_cap Size.lean 81

Un limite di n copre tutti gli stati raggiungibili se e solo se uno stato si ripete già nei primi n più 1 slot.

## 79

**Cosa può dirci un campione finito sul futuro?**

Contiamo k risposte consecutive no e m risposte consecutive sì che abbiamo visto in seguito. A meno che non diciamo il contrario, abbiamo già visto almeno un sì dopo l'interruzione.

Window.from\_forever Window.lean 15

Se la risposta iniziale è sì e ogni slot dopo l'interruzione dà sì, l'intero calendario soddisfa il modello di destinazione.

Window.across Window.lean 27

Una volta che abbiamo visto un recupero, lo stato completo in qualsiasi slot dell'interruzione differisce da ogni stato successivo nel campione.

Window.loop Window.lean 42

Se uno stato completo si ripete durante la corsa delle risposte sì dopo il recupero, la risposta rimane sì per sempre.

Window.cost Window.lean 58

Dopo k risposte consecutive no seguite da m risposte consecutive sì, un successivo no richiede almeno k più m stati completi.

Window.guarantee Window.lean 66

Dato un tratto positivo di recupero osservato, un limite superiore strettamente inferiore a k + m garantisce un recupero permanente.

Window.universal Window.lean 70

Questa rigida disuguaglianza funziona per ogni macchina che abbiamo definito. Non abbiamo bisogno di schemi di cablaggio per nessuna macchina in particolare.

Window.three\_observations Window.lean 73

Con al massimo quattro stati, due giorni di "no" seguiti da "sì" dal terzo al quinto giorno garantiscono "sì" per sempre.

## 80

**Un quadrante rotante e un contatore che si ferma**

Un esempio si scurisce di nuovo subito dopo la fine del campione. L'altra rimane accesa dopo. Mostrano i limiti per quanto tempo dobbiamo guardare e in quanti stati dobbiamo produrre il disco.

Wheel.position Wheel.lean 14

Il quadrante avanza una posizione alla volta. Dividiamo il numero totale di passi per il numero di posizioni e il resto ci dice dove siamo.

Wheel.wheel\_size Wheel.lean 21

Un quadrante con un numero positivo di posizioni li visita tutti. Qualsiasi limite che lo copra deve essere almeno il numero di posizioni.

Wheel.sample Wheel.lean 32

Un quadrante con solo k più m posizioni può dare un sì iniziale, poi k risposte no seguite da m risposte sì.

Wheel.fails\_next Wheel.lean 48

Il giorno dopo l'ultimo sì noto, questo quadrante ritorna a no.

Wheel.sharp Wheel.lean 54

Per k e m positivi, il campione garantisce sì per tutte le macchine ammesse esattamente quando il limite superiore è inferiore a k più m.

Wheel.stops Wheel.lean 64

Un contatore diverso avanza una posizione alla volta e si ferma per sempre alla posizione k più 1.

Wheel.lasts Wheel.lean 71

Questo contatore di stop produce l'intero record di esattamente k slot scuri seguiti da sì per sempre.

Wheel.hold\_size Wheel.lean 78

Partire da zero e fermarsi alla fine richiede solo k più 2 stati per l'intero percorso.

Wheel.attainable Wheel.lean 81

Con almeno una fessura scura, c'è un esempio di recupero permanente esattamente quando permettiamo almeno k più 2 stati.

Wheel.twin Wheel.lean 88

Il quadrante e il contatore d'arresto coincidono in ogni slot fino alla fine delle osservazioni. Nel prossimo slot uno va al buio e l'altro rimane acceso.

Wheel.threshold Wheel.lean 104

Con un limite di quattro stati, sì nei giorni tre e quattro cade a corto. Vedere sì attraverso il giorno cinque è sufficiente.

Pagine · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Successivo · 81](book-3-3.md#81)

[Guida di lettura](README.md) · [Leggiamo insieme (5)](lessons.md) · [Passaggi biblici (66)](scripture.md) · [Domande bibliche (265)](questions.md) · [Premesse (144)](premises.md) · [Conclusioni (49)](claims.md)
