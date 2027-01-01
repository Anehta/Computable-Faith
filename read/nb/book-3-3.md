# Credo · 3 · Eksistensens indre struktur · 81–92

[Leseveiledning](README.md) · [Les sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Bibelspørsmål (265)](questions.md) · [Hva vi antar (144)](premises.md) · [Hva vi kan konkludere (49)](claims.md)

Norsk bokmål · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Språkindeks](../../LANGUAGES.md)

> Denne teksten ble oversatt av datamaskinen og kan inneholde feil. Sammenlign denne oversettelsen med originalen før du underviser ut fra den. Den engelske teksten vises der en oversettelse mangler.

Denne leseutgaven følger opprinnelige sidenumrene. Kontroller originalen for diagrammer, formler og eksperimenter.

Sider · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Utelukke umulige prøver**

Stærke premisser kan være umulig å møte. Vi sjekker også at minst en maskin kan produsere disse avlesningene.

Evidence.sample\_of\_pattern Evidence.lean 11

Ta en hvilken som helst komplett kalender som forblir ja for alltid etter utvinning. Hver endelig del fra starten oppfyller de tilsvarende observasjonskravene.

Evidence.possible Evidence.lean 14

For positive k og m er den minste bundet som tillater prøven er k pluss den minste av m og 2.

Evidence.useful Evidence.lean 28

For at prøven skal kunne tas og for å sikre en permanent utvinning, må bindingen være minst k pluss 2 og strengt mindre enn k pluss m.

Evidence.least\_days Evidence.lean 33

La oss anta at den kjente øvre grensen n er minst k pluss 2. Den korteste rekkefølge av ja-svar som gir en garanti er nøyaktig n minus k pluss 1 dager.

Evidence.every\_cut Evidence.lean 48

Uansett hvor mange påfølgende ja-svar vi ser, så lenge k pluss m tilstander er tillatt har vi fortsatt et moteksempel til garantien.

Evidence.four Evidence.lean 53

Med fire stater er både to- og tre-dagers kjøringer av ja mulig. Bare den lengste garanterer varighet.

## 82

**En heltallklokke vi kan kjøre bakover**

Klokken legger til en for hvert trinn. Fiks null og bevar både trinn og utgangspunktet. Bare identitetsfunksjonen gjenstår. Vi kan fortsatt endre testen for å lese klokken.

Shift.reversible Shift.lean 16

Å legge til en på hvert trinn på heltallruten fusjonerer aldri tilstander, og hver posisjon har en forgjenger.

Shift.forwards Shift.lean 19

Start ved null på heltallinja og legg til en hver dag. Dagens nummer samsvarer da med hele tallet som er nådd.

Shift.unbounded Shift.lean 26

Heltallklokken besøker en frisk tilstand for alltid. Ingen begrenset grensene dekker sine oppnåelige stater.

Shift.commutant Shift.lean 32

Hver funksjon fra heltallklokken til seg selv som beholder trinnet, flytter hele linjen med en fast avstand.

Shift.rigid Shift.lean 55

Hvis vi også holder null fast, selv skiftet må være null. Hvert punkt blir der det er.

Shift.without\_origin Shift.lean 60

Med ingen utpekt utgangspunkt, en egenskap uendret under hver omdøpning som bevarer trinn gir samme svar på to punkter.

Shift.template Shift.lean 70

En heltallklokke og en fast test kan gi et avbrudd på hvilken som helst lengde etterfulgt av et permanent ja.

Shift.alternative Shift.lean 77

En annen test er enig gjennom den uendelige fortiden til den siste dagen av avbrudd og sier aldri ja igjen.

Shift.any\_horizon Shift.lean 91

Velg en hvilken som helst siste dag for observasjon. Vi kan alltid bytte til en test som passer gjennom dagen og går mørkt umiddelbart etterpå.

Shift.unforced Shift.lean 103

Fiks hele tall klokken og startpunktet. Endre bare testen kan produsere en hvilken som helst kalender fra null og framover.

## 83

**Skjult informasjon ved starten**

Bruk samme reversible trinn og samme faste test. Denne gangen starter staten inneholder en bryter som de tidligere avlesninger har ennå ikke avsløre.

Hidden.orbit Hidden.lean 18

I en tilstand som inkluderer en bryter, endrer et trinn bare tiden. Skiftet blir stående der det er.

Hidden.reversible Hidden.lean 20

Selv med omskifteren inkludert i full tilstand, kan vi fortsatt spore hvert trinn bakover.

Hidden.state\_at Hidden.lean 25

Start med bryteren i én posisjon. Etter et hvilket som helst antall dager når vi den tilsvarende datoen med omskiftingen uendret.

Hidden.twin Hidden.lean 33

Begge bryterinnstillingene er enige gjennom fortiden gjennom den siste dagen av avbrudd. Etterpå gir den ene et permanent ja, og den andre gir aldri mer et ja.

Hidden.both\_gaps Hidden.lean 50

Begge utgangspunktet passer virkelig til det første ja og det følgende avbrudd. Premissene er konsistente.

Hidden.two\_outcomes Hidden.lean 54

Under samme regel og test, vil ett utgangspunkt til slutt gi ja for alltid mens det andre aldri gir et annet ja.

Hidden.same\_full\_state Hidden.lean 61

Hvis de komplette tilstandene på to ganger virkelig samsvarer, samsvarer avlesningene etter et hvilket som helst like antall ytterligere trinn også.

Hidden.externally\_distinct Hidden.lean 67

Ingen oversettelse kan bevare både det daglige trinnet og lesingen mens du tar det første utgangspunktet til det andre.

## 84

**En nedre grense på de to veiene kombinert**

En kalender gjenoppretter permanent i tide. En annen er enig gjennom avskjæringen, men senere ikke matche. Tel alle forskjellige stater besøkt av de to stiene sammen.

Diverge.mismatch Diverge.lean 16

Hvis to poster på en maskin starter likt, kan en tidligere mørk slot ikke dele sin tilstand med en senere observert slot på den andre banen. For den første plassen sjekk neste lesing også.

Diverge.bad\_segment Diverge.lean 34

På veien som vil mislykkes senere, må hver tilstand fra null opp til, men ekskluderer det siste kjente ja, være distinkt.

Diverge.aligned Diverge.lean 41

Hvis stiene møtes på matchende tider eller den feilaktige stien slutter seg til den permanente strekningen av den andre stien for tidlig, kan de ikke avvike som nødvendig.

Diverge.apart Diverge.lean 53

Ingen av de første k pluss 2 tilstandene på veien for permanent utvinning kan deles med de første k pluss m tilstandene på den andre veien.

Diverge.cost Diverge.lean 63

Legg sammen de to adskilte settene av stater. En maskin må ha plass til minst to ganger k pluss m pluss 2 tilstander.

## 85

**Kan samme maskin romme to futures?**

Den samme linjen med et sluttpunkt, to utgangspunkter og et sett av avlesninger. Å ha sett minst ett tegn på bedring betyr noe her.

Common.offset Common.lean 17

La to pekere følge den samme rette linjen. Den ledende pekeren starter på sporet k pluss m og stopper på det siste sporet.

Common.persistent Common.lean 27

Fra det ledende utgangspunktet får vi nøyaktig k mørke hull etterfulgt av permanent lys.

Common.early Common.lean 36

Fra det siste utgangspunktet kan avlesningene matche den første banen gjennom prøven, forutsatt at vi allerede har observert en viss gjenoppretting.

Common.extinguished Common.lean 45

En plass etter siste observasjon, gir den etterfølgende pekeren ikke igjen.

Common.witness Common.lean 53

I henhold til samme regel og tolkninger gir disse to utgangspunktet virkelig den nødvendige uenigheten.

Common.budget Common.lean 62

En linje med to ganger k pluss m pluss 2 stater har plass til begge veier.

Common.sharp Common.lean 72

Når vi har observert gjenoppretting, kan en delt maskin produsere denne uenigheten nøyaktig når den har minst to ganger k pluss m pluss 2 stater.

Common.against\_known Common.lean 78

Anta at vi vet at ett utgangspunkt gir permanent utvinning og at det totale antall stater faller under terskelen for uenighet. Et annet utgangspunkt som samsvarer med prøven, må også passe til hele kalenderen.

Common.seven\_or\_eight Common.lean 85

Etter to dager med nei etterfulgt av to dager med ja, kan ikke syv delte stater imøtekomme begge framtidene. Åtte kan.

## 86

**Når vi ennå ikke har sett en eneste gjenoppretting**

Behandler m lik null separat. Konstruksjonen på forrige side trenger en positiv m.

Before.disjoint Before.lean 9

Før vi har sett noen gjenoppretting, kan de to første sporene i den andre banen også ikke dele de første k pluss 2 tilstandene som trengs av den permanente banen.

Before.cost Before.lean 32

Telle begge utgangspunktet sammen. Denne tvetydigheten tar minst k pluss 4 komplette tilstander.

Before.on\_time Before.lean 62

I det ekstra eksempelet tar det å starte på null oss til sluttpunktet i tide og etterlater oss der.

Before.waits Before.lean 72

Den andre pekeren starter på sporet k pluss 2 og først flytter til en spesiell ventende slot.

Before.range Before.lean 77

Hvis den aldri frigjøres, forblir den andre pekeren i ventemålet fra første trinn og framover.

Before.later Before.lean 87

Hvis den slippes, blir den andre pekeren med på den opprinnelige banen til endpunktet ett skritt senere.

Before.different Before.lean 98

De to innstillingene for løslatelse gir den andre pekeren enten ikke flere ja-svar eller en retur en dag senere enn planlagt.

Before.witness Before.lean 110

Begge eksemplene på uenighet, en dag for sent og ingen retur i det hele tatt, bruker bare k pluss 4 stater.

Before.zero\_boundary Before.lean 139

Før vi ser noen gjenoppretting, den eksakte nedre grensen for en modell med uenighet er k pluss 4.

Before.all\_lengths Before.lean 147

Før den første nye ja, er den nedre grensen k pluss 4. Etter vi ser et nytt ja blir det to ganger k pluss m pluss 2.

## 87

**Hver lesing fra nå av**

En maskin har et utgangspunkt, et trinn og en test for å lese den. To stater er skille hvis de gir forskjellige avlesninger på en fremtidig dag.

Observer.suffix Observer.lean 27

Begynn å registrere igjen i den tilstanden som er oppnådd etter n trinn. Vi leser den delen av den opprinnelige posten fra slot n og framover.

Observer.shift Observer.lean 32

Ta et skritt fra en gitt tilstand og deretter begynne å lese. Dette dropper nøyaktig den første innlegget fra den opprinnelige post.

Observer.preserves Observer.lean 38

En oversettelse som bevarer trinn og avlesninger bevarer også alle fremtidige avlesninger fra hver tilstand.

Observer.agreement Observer.lean 44

Sammenlign også utgangspunktet, og alle kalenderene før og etter oversettelsen er i samsvar.

Observer.route Observer.lean 48

En oversettelse som bevarer starten og trinnet samsvarer med de fullstendige statene de to sidene besøker på hver dag.

Observer.one\_route Observer.lean 52

Hvis alle tilstander er tilgjengelige fra starten, kan det som mest være én oversettelse som bevarer utgangspunktet, trinnet og avlesningene.

Observer.into\_reduced Observer.lean 58

Anta at alle stater på begge sider er tilgjengelige og fremtiden skiller stater på mottaker side. Samme opptegnelser gir en unik oversettelse som dekker hele dette systemet.

## 88

**Hvordan kan vi eliminere uoverensstemmelser som vi ikke ser?**

Bytt hver tilstand med hele den fremtidige posten som starter der. Ulike poster gir det minste antall forskjellige stater vi trenger, selv om noen interne stater kan forbli skjult.

Minimal.reconstruction Minimal.lean 10

To maskiner med alle redundante stater fjernet gir den samme posten nøyaktig når det er en unik kamp av hele strukturen.

Minimal.path Minimal.lean 34

Ta de gjenværende delene av en kalender som stater. Etter n trinn har vi delen som starter på sporet n.

Minimal.actual Minimal.lean 44

En maskin bygget av de gjenværende delene leser ut den opprinnelige kalenderen dag for dag.

Minimal.reduced Minimal.lean 50

Hver av disse delene er tilgjengelig, og to forskjellige deler gir forskjellige avlesninger på et tidspunkt.

Minimal.compress Minimal.lean 62

Hvis hver tilstand i den opprinnelige maskinen er tilgjengelig, er det en unik måte å kartlegge den på maskinen, og bare holde distingible fortsettelser.

Minimal.tails Minimal.lean 67

Den reduserte maskinen har mest n stater nøyaktig når to av de første n pluss 1 fortsettelser er enige.

Minimal.lower Minimal.lean 74

Hver øvre grense for de nåelige tilstandene på en maskin som produserer den samme kalenderen, må dekke den reduserte maskinens tilstandsregning.

Minimal.exact\_memory Minimal.lean 79

Kan vi produsere kalenderen med maksimalt n stater? Vi trenger bare å sjekke om standard maskin bygget fra mulige fortsettelser passer innenfor den grensen.

Minimal.price Minimal.lean 86

For permanent gjenoppretting etter k påfølgende mørke spor med positiv k, trenger den reduserte maskinen nøyaktig k pluss 2 stater.

Minimal.invisible Minimal.lean 95

Den samme kalenderen kan komme fra en endelig serie av trinn eller fra en heltallklokke som besøker nye posisjoner for alltid.

## 89

**Hvilken ledetråd om identitet kan kalenderen gi oss?**

Den første posisjonen er allerede identifisert uavhengig. Når du ser etter den andre, skiller du mellom å teste bare et begrenset utvalg og å vite på forhånd at noen passer hele kalenderen.

Identify.source Identify.lean 14

Hvis den kjente kampen for den første personen må forbli fast, må kilden til en distinkt andre posisjon være en annen kvalifisert person.

Identify.one\_match Identify.lean 19

Med tre på hver side og den første allerede identifisert, er hele kampen unik akkurat når bare en av de to andre kvalifiserer.

Identify.detect Identify.lean 48

Når hver vei bruker færre tilstander enn observasjonsgrensen, tilsvarer en kandidat som passerer prøven en unik match som passer hele kalenderen.

Identify.known\_source Identify.lean 56

Anta at vi allerede vet nøyaktig én person passer hele kalenderen og de to sammen har for få stater til å skjule en uenighet. Da er det bare den personen som kan gi prøven.

Identify.zero\_known Identify.lean 63

Hvis vi ennå ikke har funnet ut hvem som er den rette personen, men fortsatt vet nøyaktig hvem som passer, kan vi også identifisere personen ved å kombinere antall under k pluss 4 tilstander.

Recognition.fits Recognition.lean 16

Gi de to kandidatene utgangspunkt i samme system. Vi kan nå bruke den kombinerte bundet for to veier i tre-person-eksemplet.

Recognition.distinguishes Recognition.lean 25

I et par av veier som avviker, passer nøyaktig én person hele kalenderen, men det begrensede utvalget kan ikke identifisere den personen unikt.

Recognition.sharp Recognition.lean 39

Hvis vi vet nøyaktig en person passer hele posten, den nøyaktige tilstand bundet som garanterer identifikasjon av endelige observasjoner avhenger av om vi allerede har sett den første gjenoppretting.

Recognition.demo\_small Recognition.lean 58

I demonstrasjonen besøker veien fra en persons utgangspunkt maksimalt fire komplette tilstander.

Recognition.demo\_sample Recognition.lean 68

Bare en av de to andre personene i demonstrasjonen sier nei de to første dagene og ja fra dag tre til dag fem.

Recognition. demo\_identifies Recognition.lean 75

I det eksempelet, gitt den første personen og en distinkt andre posisjon, bestemmer den endelige prøven en unik gyldig tabell med kamper.

## 90

**Den opprinnelige operasjonen i forrige bind og post 8**

Sammenligningene nedenfor importerer de to første bøkene separat. Her sammenligner vi den enkeltverdioperasjonen i denne boken med det tidligere genererende systemet og spør om operasjonen alene kan avgjøre tre navn.

Calibration.number Comparison.lean 14

De to bøkene uttrykker "nøyaktig tre personer" forskjellig. Når man sjekker hver del, ser man at uttrykkene er likeverdige.

Calibration.generation Comparison.lean 23

Refleksjons- og generasjonsforholdene i den tidligere boken er tilstrekkelige til å gjøre paringsoperasjonen oppfylle denne bokens krav til bytting og vilkårlig omdøpning.

Calibration.all\_choices Comparison.lean 37

Ta operasjonen i denne boken og velg to forskjellige personer som utgangspunktet og dens motstykke. Vi kan fullføre et system som oppfyller tidligere generasjons forhold.

Calibration.forget\_origin Comparison.lean 50

Med mer enn én person, sett bort det tidligere utgangspunktet og refleksjonen. Betingelsene for den gjenværende operasjonen er akkurat våre to regler.

Calibration.built\_in Comparison.lean 60

Den tidligere tolkningen inkluderer generasjonsbetingelsene per definisjon. Driften den utfører automatisk oppfyller de nye reglene.

Calibration.eight Comparison.lean 63

Punkt 8 i den tidligere boken sier at Faderen, Jesus og Den hellige ånd er forskjellige og sammen utgjør alle tre personene som er i betraktning.

Calibration.named\_points Comparison.lean 67

Under de roller som er gitt i punkt 8, gir det å anvende den opprinnelige operasjonen på Faderen og Jesus den gjenværende personen.

Calibration.every\_eighth Comparison.lean 76

Når vi har spesifisert hvilke to personer i den nye modellen som samsvarer med Faderen og Jesus, er den tredje matchingen og hele bordet unikt.

Calibration.no\_second Comparison.lean 82

Identifisere bare faren og to kamper fortsatt bevare hele operasjonen. Den ene sammenlikner en gitt person med Jesus, mens den andre ikke gjør det.

## 91

**Daglige avlesninger i punkt 17**

Sammenlign bare kolonnen som registrerer menneskets liv fra dødsdagen i den tidligere modellen. Dens tolkning krever allerede at livet fortsetter etter utvinning.

Calibration.Days.clock Comparison.lean 100

Tæl dødsdagen som dag en. Legg til et første ja til den gamle posten med ja fra dag tre og framover for å få det nye mønsteret.

Calibration. Days.projection Comparison.lean 115

I kolonnen som er i samsvar med både punkt 17 i forrige bind og med modellen for alle 31 punkter, gir det første jaet en uavbrutt rekke av ja-svar som starter nøyaktig på den tredje dagen.

Calibration. Days.admissible Comparison.lean 121

Noen faste tester kan matche en kalenderkolonne fra den tidligere modellen sammen med dag null nøyaktig når den komplette tilstanden til dag to aldri gjentas.

Calibration.Days.same\_law Comparison.lean 128

Forutsatt at de to første dagene med null er mulige, kan den faste regelen likevel ikke tvinge alle tillatte tester til å passe inn i kalenderen under punkt 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Hvis et trinn aldri fusjonerer stater og vi får kalenderen inkludert dag null og punkt 17, kan ingen endelig øvre grense dekke statene.

Calibration. Days.hidden\_state Comparison.lean 139

Under samme regel og test, gir to bryterinnstillinger identiske tidligere poster. En av dem passer til kalenderen til en modell som inneholder alle 31 elementene. Den andre feiler til og med kalenderen for punkt 17.

Calibration.Days.enough Comparison.lean 148

Med maksimalt fire tilstander, passerer vi prøven gjennom dag fem, gir det oss en modell av alle 31 elementer som samsvarer med denne kolonnen.

Calibration. Days.insufficient Comparison.lean 152

Den fireposisjonelle urskiven med lyset på dag tre og fire kan ikke passe hele kalenderen i tidligere punkt 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Uten å være bundet til tilstander, tillater enhver endelig rekke av observerte ja-svar to fortsettelser. En passer til kolonnen og en ikke passer.

## 92

**Sammenligning av identitet og kalender sammen**

Vi sammenligner fortsatt bare en identitet og en kalender kolonne. Den tidligere modellen oppfyller alle 31 punkter. Andre data som samsvarer med disse to egenskapene trenger fortsatt uavhengige grunner for alle 31.

Calibration.Joint.dated Comparison.lean 182

For en bestemt tidligere modell som allerede oppfyller punkt 17, er dette bokens kalendermønster tilsvarende et ja på dag null og en avtale dag for dag fra døden og framover.

Calibration. Joint.coordinate Comparison.lean 188

Når vi har fikset de tidligere kalenderbetingelsene, sammenligner både den første personen og de daglige avlesningene det samme som det nye prosjektets betingelse for å matche to posisjoner.

Calibration. Joint.identification Comparison.lean 195

Hvis den tidligere modellen oppfyller alle 31 elementer og hver vei besøker mest fire stater, gir en unik kandidat som passerer prøven nøyaktig en måte å matche identiteten ved hjelp av den kolonne.

Calibration. Joint.actual\_example Comparison.lean 201

Blant de tidligere modellene vi faktisk samlet, har en unik match med vår demonstrasjon på første person og en kalender kolonne.

Calibration. Joint.same\_record Comparison.lean 210

Endre den skjulte bryteren til den valgte kandidaten. Alle registrerer seg på dag to.

Calibration.Joint.detected Comparison.lean 222

Med en av tre personer allerede matched til den første, slå på en annen persons bryter kan gi en unik match til de to bitene av informasjon i den tidligere modellen.

Calibration.Joint.nobody Comparison.lean 236

Med avbryter, kalenderen fra døden og framover feiler punkt 17 av forrige bok for hver person vi kunne velge.

Calibration. Joint.all\_structure Comparison.lean 241

Hold tre-person operasjonen, den første personen, regelen, testen og de to første dagene fast. En forskjell på dag tre kan etterlate den ene siden med en unik match og den andre med ingen.

Sider · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Noen forutsetninger og kristen lære](book-4-1.md#1)

[Leseveiledning](README.md) · [Les sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Bibelspørsmål (265)](questions.md) · [Hva vi antar (144)](premises.md) · [Hva vi kan konkludere (49)](claims.md)
