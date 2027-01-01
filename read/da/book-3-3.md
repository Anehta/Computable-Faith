# Credo · 3 · Eksistensens indre struktur · 81–92

[Læsevejledning](README.md) · [Læs sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Spørgsmål om Bibelen (265)](questions.md) · [Hvad vi antager (144)](premises.md) · [Hvad vi kan konkludere (49)](claims.md)

Dansk · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Sprogindeks](../../LANGUAGES.md)

> Denne tekst blev oversat af computer og kan indeholde fejl. Sammenlign denne oversættelse med originalen, før du underviser ud fra den. Den engelske tekst vises, hvor en oversættelse mangler.

Denne læseudgave følger de oprindelige sidenumre. Kontroller den oprindelige for diagrammer, formler og eksperimenter.

Sider · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Udelukkelse af umulige prøver**

Det kan være umuligt at opfylde tilstrækkeligt stærke premisser. Vi kontrollerer også, at mindst én maskine kan give disse aflæsninger.

Evidence.sample\_of\_pattern Evidence.lean 11

Tag en hvilken som helst kalender, der holder sig til evig tid efter at have fået det godt igen. Hver endelig del opfylder fra starten de tilsvarende observationskrav.

Evidence.possible Evidence.lean 14

For positive k og m er den mindste bund, der tillader prøven, k plus den mindste af m og 2.

Evidence.useful Evidence.lean 28

For at prøveudtagningen kan lade sig gøre og for at sikre en permanent udvinding, skal bindingen være mindst k plus 2 og strengt mindre end k plus m.

Evidence.least\_days Evidence.lean 33

Antag, at den kendte øvre grænse n er mindst k plus 2. Den korteste række af ja-svar, der giver en garanti er præcis n minus k plus 1 dage.

Evidence.every\_cut Evidence.lean 48

Uanset hvor mange på hinanden følgende ja-svar vi ser, så længe k plus m-tilstande er tilladt, har vi stadig et modeksempel til garantien.

Evidence.four Evidence.lean 53

Med fire stater er både to- og tre-dages forløb af ja muligt. Kun den længste garanterer varighed.

## 82

**Et heltal ur, vi kan køre baglæns**

Uret tilføjer et for hvert skridt. Fiks nul og bevare både trin og udgangspunkt. Kun identitetsfunktionen er tilbage. Vi kan stadig ændre testen til at læse uret.

Shift.reversible Shift.lean 16

At tilføje en til hvert trin på heltallinien fusionerer aldrig tilstande, og hver position har en forgænger.

Shift.forwards Shift.lean 19

Start ved nul på hele talrækken og tilføj en hver dag. Dagens nummer matcher så det heltal, der er nået frem til.

Shift.unbounded Shift.lean 26

Heltal uret besøger en frisk tilstand for evigt. Ingen endeligt grænse dækker dens opnåelige stater.

Shift.commutant Shift.lean 32

Hver funktion fra hele tal uret til sig selv, der bevarer sin skridt skifter hele linjen med en fast afstand.

Shift.rigid Shift.lean 55

Hvis vi også holder nul fast, så skal selv forskydningen være nul. Hvert punkt forbliver, hvor det er.

Shift.without\_origin Shift.lean 60

Med ingen udpeget startpunkt, giver en egenskab uændret under hver omdøben, der bevarer trin, det samme svar på to punkter.

Shift.template Shift.lean 70

Et heltal ur og en fast test kan producere en afbrydelse af en hvilken som helst længde efterfulgt af et permanent ja.

Shift.alternative Shift.lean 77

En anden test er enig gennem den uendelige fortid, indtil den sidste dag af afbrydelsen og siger aldrig ja igen.

Shift.any\_horizon Shift.lean 91

Vælg en hvilken som helst sidste dag. Vi kan altid skifte til en test, der passer hele dagen og går mørkt umiddelbart efter.

Shift.unforced Shift.lean 103

Læg hele talklokken og startpunktet fast. Ved at ændre bare testen kan man lave en hvilken som helst kalender fra nul og frem.

## 83

**Skjulte oplysninger i starten**

Der anvendes samme reversible trin og samme faste prøvning. Denne gang indeholder starttilstanden en switch, som de tidligere målinger endnu ikke har afsløret.

Hidden.orbit Hidden.lean 18

I en tilstand, der omfatter en switch, ændrer et trin kun tiden. Skifteet forbliver på plads.

Hidden.reversible Hidden.lean 20

Selv med skiftet inkluderet i den komplette tilstand, kan vi stadig spore hvert skridt tilbage.

Hidden.state\_at Hidden.lean 25

Start med at sætte kontakten i én position. Efter et hvilket som helst antal dage når vi den tilsvarende dato uden at skiftet er ændret.

Hidden.twin Hidden.lean 33

Begge switchindstillinger er ens i hele fortiden gennem den sidste afbrydelsesdag. Derefter siger den ene et permanent ja, og den anden siger aldrig mere ja.

Hidden.both\_gaps Hidden.lean 50

Begge udgangspunkter passer virkelig til det indledende ja og det efterfølgende afbrydelse. Præmisserne stemmer overens.

Hidden.two\_outcomes Hidden.lean 54

Under samme regel og test giver det ene udgangspunkt til sidst et evigt ja, mens det andet aldrig igen giver et andet ja.

Hidden.same\_full\_state Hidden.lean 61

Hvis de komplette tilstande på to tidspunkter virkelig stemmer overens, stemmer aflæsningerne efter et hvilket som helst antal yderligere trin også overens.

Hidden.externally\_distinct Hidden.lean 67

Ingen oversættelse kan bevare både det daglige trin og læsningen, mens den tager det første udgangspunkt til det andet.

## 84

**En nedre grænse på de to veje kombineret**

En kalender er altid i tide. En anden er enig gennem afskæringen, men senere ikke matche. Tæl alle de forskellige stater, som de to stier har besøgt.

Diverge.mismatch Diverge.lean 16

Hvis to poster på én maskine starter ens, kan et tidligere mørkt slot ikke dele sin tilstand med et senere observeret slot på den anden vej. For det indledende slot tjekke den næste læsning også.

Diverge.bad\_segment Diverge.lean 34

På den vej, der vil mislykkes senere, skal hver tilstand fra nul op til, men med undtagelse af det sidste kendte ja, være særskilt.

Diverge.aligned Diverge.lean 41

Hvis stierne mødes på matchende tidspunkter, eller den fejlslagne sti slutter sig til den permanente del af den anden sti for tidligt, kan de ikke afvige som krævet.

Diverge.apart Diverge.lean 53

Ingen af de første k plus 2 tilstande på vejen til permanent genopretning kan deles med de første k plus m tilstande på den anden vej.

Diverge.cost Diverge.lean 63

Addér de to uafhængige mængder af tilstande. En maskine skal have plads til mindst to gange k plus m plus 2 tilstande.

## 85

**Kan den samme maskine rumme to futures?**

Samme linje med et slutpunkt, to udgangspunkter og et sæt aflæsninger. At have set et tegn på helbredelse betyder noget her.

Common.offset Common.lean 17

Lad to peger følge den samme lige linje. Den førende peger begynder på slot k plus m og stopper på det sidste slot.

Common.persistent Common.lean 27

Fra det ledende udgangspunkt får vi præcis k mørke huller efterfulgt af permanent lys.

Common.early Common.lean 36

Fra det sidste udgangspunkt kan aflæsningerne matche den første vej gennem prøven, forudsat at vi allerede har observeret en vis genopretning.

Common.extinguished Common.lean 45

En time efter den sidste observation giver den bageste peger igen nej.

Common.witness Common.lean 53

I henhold til samme regel og læsning giver disse to udgangspunkter virkelig den nødvendige uenighed.

Common.budget Common.lean 62

En linje med to gange k plus m plus 2 stater har plads til begge stier.

Common.sharp Common.lean 72

Når vi har observeret genoprettelse, kan en delt maskine producere denne uenighed nøjagtigt, når det har mindst to gange k plus m plus 2 stater.

Common.against\_known Common.lean 78

Lad os antage, at vi ved, at ét udgangspunkt giver permanent genopretning, og at det samlede antal stater falder under tærsklen for uenighed. Et andet udgangspunkt, der matcher prøven, skal også passe til hele kalenderen.

Common.seven\_or\_eight Common.lean 85

Efter to dage med nej efterfulgt af to dage med ja, kan syv delte stater ikke rumme begge fremtidsperspektiver. Otte dåser.

## 86

**Når vi endnu ikke har set en eneste genopretning**

Behandl m lig med nul separat. Konstruktionen på den foregående side har brug for en positiv m.

Before.disjoint Before.lean 9

Før vi har set nogen genopretning, kan de første to slots af den anden vej også ikke dele de første k plus 2 stater, der er nødvendige for den permanente vej.

Before.cost Before.lean 32

Tæl begge udgangspunkter sammen. Denne tvetydighed kræver mindst k plus 4 komplette tilstande.

Before.on\_time Before.lean 62

I det ekstra eksempel, tager start fra nul os til slutpunktet i tide og efterlader os der.

Before.waits Before.lean 72

Den anden peger starter på slot k plus 2 og flytter først til et særligt ventet slot.

Before.range Before.lean 77

Hvis den anden peger aldrig frigives, forbliver den i ventespærren fra første trin og frem.

Before.later Before.lean 87

Hvis den løsnes, slutter den anden peger den oprindelige vej til slutpunktet et skridt for sent.

Before.different Before.lean 98

De to indstillinger for frigivelse giver den anden peger enten ingen flere ja-svar eller en tilbagevenden en dag senere end planlagt.

Before.witness Before.lean 110

Begge eksempler på uenighed, en dag for sent og ingen retur overhovedet, bruger bare k plus 4 stater.

Before.zero\_boundary Before.lean 139

Før vi ser nogen genoprettelse, den nøjagtige nedre grænse for en model med uenighed er k plus 4.

Before.all\_lengths Before.lean 147

Før det første nye ja, er den nederste grænse k plus 4. Når vi ser et nyt ja, bliver det to gange k plus m plus 2.

## 87

**Hver gang, jeg læser noget,**

En maskine har et udgangspunkt, et trin og en test for at læse den. To stater kan skelnes, hvis de giver forskellige aflæsninger på en fremtidig dag.

Observer.suffix Observer.lean 27

Start optagelsen igen i den tilstand, der er opnået efter n trin. Vi læser den del af den oprindelige optegnelse fra slot n og frem.

Observer.shift Observer.lean 32

Tag et skridt fra en given tilstand og begynd at læse. Det er den første post i den oprindelige post.

Observer.preserves Observer.lean 38

En oversættelse, der bevarer trin og aflæsninger, bevarer også alle fremtidige aflæsninger fra hver tilstand.

Observer.agreement Observer.lean 44

Sammenlign også udgangspunktet, og hele kalenderen før og efter oversættelsen stemmer overens.

Observer.route Observer.lean 48

En oversættelse, der bevarer starten og trinnet, matcher de komplette stater, som de to sider besøger hver dag.

Observer.one\_route Observer.lean 52

Hvis alle tilstande kan nås fra starten, kan højst én oversættelse bevare udgangspunktet, trinnet og aflæsningerne.

Observer.into\_reduced Observer.lean 58

Antag, at alle stater på begge sider er tilgængelige, og at fremtiden skelner mellem stater på modtagersiden. Identike optegnelser giver en unik oversættelse af hele dette system.

## 88

**Hvordan kan vi fjerne uoverensstemmelser som vi ikke kan se?**

Udskift hver tilstand med hele den fremtidige post der starter der. Forskellige optegnelser giver det mindste antal skelnelige tilstande, vi har brug for, selvom nogle interne tilstande kan forblive skjulte.

Minimal.reconstruction Minimal.lean 10

To maskiner med alle redundante tilstande fjernet giver den samme post nøjagtigt, når der er en unik match af deres hele strukturer.

Minimal.path Minimal.lean 34

Tag de resterende dele af en kalender som stater. Efter n trin har vi den del, der starter ved slot n.

Minimal.actual Minimal.lean 44

En maskine der er bygget af de resterende dele, læser den oprindelige kalender dag for dag.

Minimal.reduced Minimal.lean 50

Hver af disse dele er tilgængelig, og enhver to forskellige dele giver forskellige læsninger på et givent tidspunkt.

Minimal.compress Minimal.lean 62

Hvis alle tilstander i den oprindelige maskine er tilgængelige, er der en unik måde at kortlægge det på maskinen ved kun at holde skelnelige fortsættelser.

Minimal.tails Minimal.lean 67

Den reducerede maskine har højst n tilstande, når to af de første n plus 1 fortsættelser stemmer overens.

Minimal.lower Minimal.lean 74

Hver øvre grænse for de opnåelige tilstande på en maskine, der producerer den samme kalender, skal dække den reducerede maskins tilstandsregning.

Minimal.exact\_memory Minimal.lean 79

Kan vi producere kalenderen med højst n stater? Vi skal blot kontrollere, om den standardmaskine, der er bygget ud fra de mulige fortsættelser, passer ind i den grænse.

Minimal.price Minimal.lean 86

For permanent genopretning efter k på hinanden følgende mørke slots med positiv k, skal den reducerede maskine have nøjagtigt k plus 2 tilstande.

Minimal.invisible Minimal.lean 95

Den samme kalender kan komme fra en endelig række af trin eller fra et heltal ur, der besøger nye positioner for evigt.

## 89

**Hvad kan kalenderen give os at vide om vores identitet?**

Den første position er allerede blevet identificeret uafhængigt. Når du leder efter den anden, skelne mellem at teste bare en begrænset stikprøve og at vide på forhånd at nogen passer til hele kalenderen.

Identify.source Identify.lean 14

Hvis den kendte match for den første person skal forblive fast, skal kilden til en særskilt anden position være en anden kvalificeret person.

Identify.one\_match Identify.lean 19

Med tre på hver side og den første allerede identificeret, er hele kampen unik, når kun en af de to andre kvalificerer sig.

Identify.detect Identify.lean 48

Når hver vej bruger færre tilstande end observationsgrænsen, svarer en kandidat, der passerer stikprøven, til en unik match, der passerer hele kalenderen.

Identify.known\_source Identify.lean 56

Lad os antage, at vi allerede ved, at én person passer ind i hele kalenderen, og de to sammen har for få stater til at skjule en uenighed. Så er det kun den person, der kan give prøven videre.

Identify.zero\_known Identify.lean 63

Hvis vi endnu ikke har set en genoprettelse, men stadig ved præcis, hvem der passer, så kan vi med en samlet tæller under k plus 4 også identificere den pågældende person fra prøven.

Recognition.fits Recognition.lean 16

Angiv de to kandidaters udgangspunkt i samme system. Vi kan nu bruge den kombinerede bundet for to stier i tre person eksempel.

Recognition.distinguishes Recognition.lean 25

I et par af stier, der afviger, passer præcis én person til hele kalenderen, men det begrænsede stikprøve kan ikke identificere den person unikt.

Recognition.sharp Recognition.lean 39

Hvis vi ved, at en person passer til hele optegnelsen, så afhænger den præcise tilstandsbinding, der garanterer identifikation ved begrænsede observationer, af om vi allerede har set den første genoprettelse.

Recognition.demo\_small Recognition.lean 58

I demonstrationen besøger stien fra enhver persons udgangspunkt højst fire komplette tilstande.

Recognition.demo\_sample Recognition.lean 68

Kun en af de to andre i demonstrationen siger nej de første to dage og ja fra dag tre til dag fem.

Recognition. demo\_identifies Recognition.lean 75

I dette eksempel, givet den første person og en særskilt anden position, bestemmer den endelige prøve en unik gyldig tabel med matcher.

## 90

**Den oprindelige transaktion i det foregående bind og punkt 8**

Sammenligningerne nedenfor importerer de to første bøger separat. Her sammenligner vi den enkeltværdioperation i denne bog med det tidligere genererende system og spørger, om operationen alene kan afgøre tre navne.

Calibration.number Comparison.lean 14

De to bøger udtrykker "egentlig tre personer" forskelligt. Hvis man undersøger hver del, viser det sig, at udtrykkene er ækvivalente.

Calibration.generation Comparison.lean 23

Reflektions- og generationsbetingelserne i den tidligere bog er tilstrækkelige til, at parringsoperationen opfylder denne bogs krav til swaps og vilkårlig omdøgn.

Calibration.all\_choices Comparison.lean 37

Tag operationen i denne bog og vælg to forskellige personer som udgangspunkt og modstykke. Vi kan færdiggøre et system, der opfylder de tidligere generations betingelser.

Calibration.forget\_origin Comparison.lean 50

Med mere end én person, læg det tidligere udgangspunkt og refleksion til side. Betingelserne for den resterende operation er præcis vores to regler.

Calibration.built\_in Comparison.lean 60

Den tidligere fortolkning omfatter produktionsbetingelserne per definition. Den operation, den udfører, opfylder automatisk de nye regler.

Calibration.eight Comparison.lean 63

I punkt 8 i den tidligere bog siges det at Faderen, Jesus og Helligånden er adskilte og sammen tegner sig for alle tre personer.

Calibration.named\_points Comparison.lean 67

Under de roller der er nævnt i punkt 8, giver det at anvende den oprindelige operation på Faderen og Jesus den resterende person.

Calibration.every\_eighth Comparison.lean 76

Når vi har specificeret, hvilke to personer i den nye model der matcher Faderen og Jesus, er den tredje match og hele bordet unikt.

Calibration.no\_second Comparison.lean 82

Identificer kun faderen, og to matches bevarer hele operationen. Den ene svarer til en bestemt person med Jesus, mens den anden ikke gør det.

## 91

**Daglige aflæsninger i punkt 17**

Sammenlign bare kolonnen der registrerer menneskets liv fra den dag, han døde, med den tidligere model. Dens fortolkning kræver allerede, at livet fortsætter efter helbredelse.

Calibration.Days.clock Comparison.lean 100

Tæl dødens dag som dag 1. Tilføj et indledende ja til den gamle post med ja fra dag tre og frem for at få det nye mønster.

Calibration. Days.projection Comparison.lean 115

I den kolonne, der er i overensstemmelse både med punkt 17 i det foregående bind og med modellen for alle 31 punkter, giver tilføjelsen af det indledende ja en uafbrudt række af ja-svar, der begynder præcis på den tredje dag.

Calibration. Days.admissible Comparison.lean 121

Nogle faste tests kan matche en kalenderkolonne i den tidligere model sammen med dag nul nøjagtigt, når den komplette tilstand på dag to aldrig gentages.

Calibration.Days.same\_law Comparison.lean 128

Forudsat at de to første dage med nej er mulige, kan den faste regel stadig ikke tvinge alle tilladte prøvninger til at passe til kalenderen i punkt 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Hvis et trin aldrig fusionerer stater, og vi får kalenderen, herunder dag nul og punkt 17, kan ingen endelig øvre grænse dække staterne.

Calibration. Days.hidden\_state Comparison.lean 139

Under samme regel og test giver to skiftindstillinger identiske tidligere poster. En af dem matcher kalenderen på en model, der indeholder alle 31 punkter. Den anden mangler endda kalenderen for punkt 17.

Calibration.Days.enough Comparison.lean 148

Med højst fire tilstande, giver det at passere prøven gennem dag fem os en model af alle 31 elementer, der matcher denne kolonne.

Calibration. Days.insufficient Comparison.lean 152

Det firestående urskive med lys på dag tre og fire kan ikke passe hele kalenderen i det tidligere punkt 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Med ingen bundet på stater, enhver endelig række af observerede ja-svar tillader to fortsættelser. Én passer til kolonnen og én ikke passer til den.

## 92

**Sammenligning af identitet og kalender**

Vi sammenligner stadig kun én identitet og én kalenderkolonne. Den tidligere model opfylder alle 31 punkter. Andre data, der svarer til disse to kendetegn, kræver stadig uafhængige grunde for alle 31.

Calibration.Joint.dated Comparison.lean 182

For en bestemt tidligere model, der allerede opfylder punkt 17, svarer dette bogs kalendermønster til et ja på dag nul og en aftale dag for dag fra dødsfaldet og fremefter.

Calibration. Joint.coordinate Comparison.lean 188

Når vi har fastlagt de tidligere kalenderbetingelser, svarer sammenligningen af både den første person og de daglige aflæsninger til den nye projektbetingelse for at matche to positioner.

Calibration. Joint.identification Comparison.lean 195

Hvis den tidligere model opfylder alle 31 elementer, og hver vej besøger højst fire stater, giver en unik kandidat, der passerer stikprøven, præcis én måde at matche identiteten på ved hjælp af den pågældende kolonne.

Calibration. Joint.actual\_example Comparison.lean 201

Blandt de tidligere modeller, vi faktisk har samlet, har en unik match med vores demonstration på den første person og en kalender kolonne.

Calibration. Joint.same\_record Comparison.lean 210

Ændre den skjulte knap på den valgte kandidat. Alle registrerer sig på dag to.

Calibration.Joint.detected Comparison.lean 222

Med en af tre personer allerede matchet til den første, kan det at tænde på en anden persons switch give en unik match til de to stykker information i den tidligere model.

Calibration.Joint.nobody Comparison.lean 236

Når vi slukker for den, vil kalenderen fra døden og frem, fejle punkt 17 i den foregående bog for alle de personer, vi kunne vælge.

Calibration. Joint.all\_structure Comparison.lean 241

Hold tre-personers operationen, den første person, reglen, testen og de første to dage fast. En forskel på dag tre kan efterlade den ene side med en unik match og den anden med ingen.

Sider · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Et par antagelser og kristen lære](book-4-1.md#1)

[Læsevejledning](README.md) · [Læs sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Spørgsmål om Bibelen (265)](questions.md) · [Hvad vi antager (144)](premises.md) · [Hvad vi kan konkludere (49)](claims.md)
