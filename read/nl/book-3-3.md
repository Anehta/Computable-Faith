# Credo · 3 · De innerlijke structuur van het bestaan · 81–92

[Leesgids](README.md) · [Samen lezen (5)](lessons.md) · [Bijbelse passages (66)](scripture.md) · [Bijbelvragen (265)](questions.md) · [Aannames (144)](premises.md) · [Conclusies (49)](claims.md)

Nederlands · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Taalindex](../../LANGUAGES.md)

> Deze vertaling is deels automatisch gemaakt en kan fouten bevatten. Vergelijk deze tekst met het origineel voordat je hem deelt of bij het lesgeven gebruikt. EN markeert de Engelse tekst.

De paginanummers komen overeen met die van het origineel. Raadpleeg het origineel voor afbeeldingen, formules en proeven.

Pagina’s · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Uitsluiten van onmogelijke monsters**

Sterk genoeg uitgangspunten kunnen onmogelijk te voldoen. We controleren ook of tenminste één machine deze metingen kan produceren.

Evidence.sample\_of\_pattern Evidence.lean 11

Neem een volledige kalender die voor altijd ja blijft na het herstel. Elk eindig deel voldoet vanaf het begin aan de desbetreffende waarnemingsvereisten.

Evidence.possible Evidence.lean 14

Voor positieve k en m is de kleinste grens die het monster toelaat, k plus de kleinste van m en 2.

Evidence.useful Evidence.lean 28

Om het monster mogelijk te maken en een permanente terugwinning te garanderen, moet de gebonden waarde ten minste k plus 2 zijn en strikt kleiner dan k plus m.

Evidence.least\_days Evidence.lean 33

Stel dat de bekende bovengrens n ten minste k plus 2 is. De kortste reeks van ja antwoorden die een garantie geeft is precies n min k plus 1 dagen.

Evidence.every\_cut Evidence.lean 48

Hoe veel opeenvolgende ja-antwoorden we ook zien, zolang k plus m staten zijn toegestaan hebben we nog steeds een tegenvoorbeeld voor de garantie.

Evidence.four Evidence.lean 53

Met vier staten zijn zowel de tweedaagse als de driedaagse rondes van ja mogelijk. Alleen de langere garandeert duurzaamheid.

## 82

**Een integer klok die we achteruit kunnen laten lopen**

De klok voegt er een bij elke stap. Stel nul vast en behoud zowel de stap als het beginpunt. Alleen de identiteitsfunctie blijft over. We kunnen nog steeds de test voor het lezen van de klok veranderen.

Shift.reversible Shift.lean 16

Het toevoegen van één bij elke stap op de gehele getallenlijn voegt nooit staten samen en elke positie heeft een voorganger.

Shift.forwards Shift.lean 19

Begin bij nul op de gehele getallenlijn en voeg er elke dag een toe. Het aantal dagen komt dan overeen met het bereikte gehele getal.

Shift.unbounded Shift.lean 26

De klok van de gehele getallen bezoekt een nieuwe staat voor altijd. Geen eindige grens omvat zijn bereikbare toestanden.

Shift.commutant Shift.lean 32

Elke functie van de gehele klok naar zichzelf die zijn stap behoudt verschuift de hele lijn met een vaste afstand.

Shift.rigid Shift.lean 55

Als we ook nul vasthouden, moet zelfs de verschuiving nul zijn. Elk punt blijft waar het is.

Shift.without\_origin Shift.lean 60

Zonder een aangewezen startpunt geeft een eigenschap die onveranderd blijft bij elke hernoeming die stappen behoudt, op twee willekeurige punten hetzelfde antwoord.

Shift.template Shift.lean 70

Een gehele klok en één vaste test kunnen een onderbreking van elke gewenste lengte veroorzaken, gevolgd door een permanente ja.

Shift.alternative Shift.lean 77

Een andere test gaat akkoord door het oneindige verleden tot de laatste dag van onderbreking en zegt dan nooit meer ja.

Shift.any\_horizon Shift.lean 91

Kies een willekeurige laatste dag van observatie. We kunnen altijd overschakelen naar een test die de hele dag goed is en onmiddellijk daarna verdwijnt.

Shift.unforced Shift.lean 103

Bevestig de integer klok en het startpunt. Het veranderen van alleen de test kan elke kalender produceren vanaf nul en verder.

## 83

**Verborgen informatie aan het begin**

Gebruik dezelfde omkeerbare stap en dezelfde vaste test. Deze keer bevat de uitgangstoestand een schakelaar die de eerdere metingen nog moeten onthullen.

Hidden.orbit Hidden.lean 18

In een toestand met een schakelaar verandert een stap alleen de tijd. De schakelaar blijft staan.

Hidden.reversible Hidden.lean 20

Zelfs met de schakelaar in de volledige staat, kunnen we elke stap achteruit volgen.

Hidden.state\_at Hidden.lean 25

Begin met de schakelaar in één positie. Na een willekeurig aantal dagen bereiken we de overeenkomstige datum met de schakelaar ongewijzigd.

Hidden.twin Hidden.lean 33

Beide schakelaarinstellingen komen overeen in het verleden tot de laatste dag van de onderbreking. Daarna geeft de ene een blijvend ja en de andere geeft nooit meer een ja.

Hidden.both\_gaps Hidden.lean 50

Beide uitgangspunten passen echt bij de eerste ja en de daaropvolgende onderbreking. De premissen zijn consistent.

Hidden.two\_outcomes Hidden.lean 54

Onder dezelfde regel en test geeft het ene uitgangspunt uiteindelijk voor altijd ja, terwijl het andere nooit weer een ja geeft.

Hidden.same\_full\_state Hidden.lean 61

Als de volledige toestanden op twee momenten echt overeenkomen, komen de metingen na een gelijk aantal verdere stappen ook overeen.

Hidden.externally\_distinct Hidden.lean 67

Geen enkele vertaling kan zowel de dagelijkse stap als de lezing behouden, terwijl het eerste uitgangspunt naar het tweede wordt overgebracht.

## 84

**Een ondergrens op de twee paden samen**

Eén kalender herstelt permanent op tijd. Een ander gaat akkoord via de cutoff maar slaagt er later niet in om te matchen. Tel alle verschillende toestanden die door de twee paden worden bezocht samen.

Diverge.mismatch Diverge.lean 16

Als twee records op een machine gelijk beginnen, kan een eerdere donkere sleuf zijn toestand niet delen met een later waargenomen sleuf op het andere pad. Voor de initiële sleuf controleer de volgende lezing ook.

Diverge.bad\_segment Diverge.lean 34

Op het pad dat later zal falen, moet elke staat van nul tot maar met uitzondering van de laatste bekende ja duidelijk zijn.

Diverge.aligned Diverge.lean 41

Als de paden elkaar op overeenkomstige tijden ontmoeten of het mislukte pad te snel aansluit op het permanente gedeelte van het andere pad, kunnen ze niet zo afwijken als nodig is.

Diverge.apart Diverge.lean 53

Geen van de eerste k plus 2 toestanden op het pad van permanent herstel kan worden gedeeld met de eerste k plus m toestanden op het andere pad.

Diverge.cost Diverge.lean 63

Voeg de twee disjoint sets van staten. Eén machine moet ruimte hebben voor ten minste tweemaal k plus m plus 2 toestanden.

## 85

**Kan dezelfde machine twee toekomst bevatten?**

Dezelfde lijn met een eindpunt, twee startpunten en één set metingen. Het is belangrijk om tenminste één teken van herstel te hebben gezien.

Common.offset Common.lean 17

Laat twee wijzers dezelfde rechte lijn volgen. De leidende wijzer begint bij slot k plus m en stopt bij het laatste slot.

Common.persistent Common.lean 27

Van het leidende startpunt krijgen we precies k donkere gleuven gevolgd door permanent licht.

Common.early Common.lean 36

Vanaf het achterste startpunt kunnen de metingen overeenkomen met het eerste pad door het hele monster, mits we al enig herstel hebben waargenomen.

Common.extinguished Common.lean 45

Eén slot na de laatste waarneming geeft de trailing pointer weer nee.

Common.witness Common.lean 53

Onder dezelfde regel en lezingen geven deze twee uitgangspunten echt wel de vereiste onenigheid.

Common.budget Common.lean 62

Een lijn met twee keer k plus m plus 2 toestanden heeft ruimte voor beide paden.

Common.sharp Common.lean 72

Zodra we herstel hebben waargenomen, kan een gedeelde machine deze onenigheid precies produceren wanneer het ten minste twee keer k plus m plus 2 toestanden heeft.

Common.against\_known Common.lean 78

Stel dat we weten dat één uitgangspunt permanent herstel geeft en dat het totale aantal staten onder de drempel van onenigheid valt. Een ander uitgangspunt dat overeenkomt met de steekproef moet ook overeenkomen met de gehele kalender.

Common.seven\_or\_eight Common.lean 85

Na twee dagen van 'nee' gevolgd door twee dagen van 'ja', kunnen zeven gedeelde staten beide toekomst niet aan. Acht blikjes.

## 86

**Wanneer we nog geen enkel herstel moeten zien**

Behandelen m gelijk aan nul apart. De constructie op de vorige pagina heeft een positieve m nodig.

Before.disjoint Before.lean 9

Voordat we een herstel hebben gezien, kunnen de eerste twee slots van het andere pad ook niet de eerste k plus 2 staten delen die nodig zijn voor het permanente pad.

Before.cost Before.lean 32

Tel beide startpunten samen. Deze dubbelzinnigheid vereist ten minste k plus 4 volledige toestanden.

Before.on\_time Before.lean 62

In het extra voorbeeld, begint bij nul brengt ons naar het eindpunt op tijd en laat ons daar.

Before.waits Before.lean 72

De tweede wijzer begint bij slot k plus 2 en gaat eerst naar een speciaal wachtlot.

Before.range Before.lean 77

Als de tweede wijzer nooit wordt vrijgelaten, blijft hij vanaf de eerste stap in de wachtruimte.

Before.later Before.lean 87

Als de tweede aanwijzer wordt vrijgelaten, sluit hij zich één stap later aan bij het oorspronkelijke pad naar het eindpunt.

Before.different Before.lean 98

De twee instellingen voor vrijlating geven de tweede aanwijzer ofwel geen ja-antwoorden meer ofwel een terugkeer een dag later dan gepland.

Before.witness Before.lean 110

Beide voorbeelden van onenigheid, een dag te laat en helemaal geen terugkeer, gebruiken alleen k plus 4 staten.

Before.zero\_boundary Before.lean 139

Voordat we een herstel zien, is de exacte ondergrens voor een model met onenigheid k plus 4.

Before.all\_lengths Before.lean 147

Voor de eerste nieuwe ja, is de ondergrens k plus 4. Nadat we een nieuwe ja zien wordt het twee keer k plus m plus 2.

## 87

**Elke lezing vanaf nu**

Een machine heeft een startpunt, een stap en een test om het te lezen. Twee toestanden zijn onderscheidbaar als ze op een toekomstige dag verschillende waarden geven.

Observer.suffix Observer.lean 27

Begin de opname opnieuw in de toestand die na n stappen is bereikt. We lezen het deel van de originele record vanaf slot n verder.

Observer.shift Observer.lean 32

Neem een stap van een gegeven staat en begin dan te lezen. Dit is precies de eerste vermelding van het originele record.

Observer.preserves Observer.lean 38

Een vertaling die stappen en lezingen bewaart, bewaart ook alle toekomstige lezingen van elke staat.

Observer.agreement Observer.lean 44

Vergelijk ook de startpunten en de hele kalenders voor en na de vertaling komen overeen.

Observer.route Observer.lean 48

Een vertaling die het begin en de stap bewaart, komt overeen met de volledige staten die de twee partijen elke dag bezoeken.

Observer.one\_route Observer.lean 52

Als elke toestand vanaf het begin te bereiken is, kan hoogstens één vertaling het uitgangspunt, de stap en de metingen behouden.

Observer.into\_reduced Observer.lean 58

Stel dat alle staten aan beide kanten bereikbaar zijn en de toekomst staten aan de ontvangende kant onderscheidt. Identieke verslagen geven een unieke vertaling die dat gehele systeem bestrijkt.

## 88

**Hoe kunnen we verschillen die we niet kunnen zien, wegnemen?**

Vervang elke staat door het hele toekomstige record vanaf daar. Onderscheidende registers geven het minimale aantal onderscheidbare toestanden dat we nodig hebben, hoewel sommige interne toestanden verborgen kunnen blijven.

Minimal.reconstruction Minimal.lean 10

Twee machines met alle redundante toestanden verwijderd geven precies dezelfde record wanneer er een unieke match is van hun hele structuren.

Minimal.path Minimal.lean 34

Neem de resterende delen van een kalender als staten. Na n stappen hebben we het deel dat begint bij slot n.

Minimal.actual Minimal.lean 44

Een machine die met de overgebleven delen is gebouwd, leest de oorspronkelijke kalender dag na dag voor.

Minimal.reduced Minimal.lean 50

Elk van deze delen is bereikbaar, en twee verschillende delen geven op een bepaald moment verschillende waarden.

Minimal.compress Minimal.lean 62

Als elke staat in de originele machine te bereiken is, is er een unieke manier om het in kaart te brengen op de machine waarbij alleen onderscheidbare voortzetting wordt behouden.

Minimal.tails Minimal.lean 67

De gereduceerde machine heeft ten hoogste n toestanden precies wanneer twee van de eerste n plus 1 voortzetting overeenkomen.

Minimal.lower Minimal.lean 74

Elke bovengrens van de bereikbare toestanden van een machine die dezelfde kalender produceert, moet het aantal toestanden van de gereduceerde machine dekken.

Minimal.exact\_memory Minimal.lean 79

Kunnen we de kalender met hooguit n staten produceren? We hoeven alleen maar te controleren of de standaardmachine die uit de mogelijke voortzetting is opgebouwd binnen die limiet past.

Minimal.price Minimal.lean 86

Voor permanent herstel na k opeenvolgende donkere gleuven met positieve k, heeft de gereduceerde machine precies k plus 2 toestanden nodig.

Minimal.invisible Minimal.lean 95

Dezelfde kalender kan afkomstig zijn van een eindige reeks stappen of van een heelgetallenklok die voor altijd nieuwe posities bezoekt.

## 89

**Welke aanwijzing voor identiteit kan de kalender ons geven?**

De eerste positie is al onafhankelijk geïdentificeerd. Bij het zoeken naar de tweede, onderscheid het testen van slechts een eindige steekproef van het van tevoren weten dat iemand in de hele kalender past.

Identify.source Identify.lean 14

Als de bekende match voor de eerste persoon vast moet blijven, moet de bron van een duidelijke tweede positie een andere gekwalificeerde persoon zijn.

Identify.one\_match Identify.lean 19

Met drie aan elke kant en de eerste al geïdentificeerd, de hele wedstrijd is uniek precies wanneer slechts één van de andere twee kwalificeert.

Identify.detect Identify.lean 48

Wanneer elk pad minder toestanden gebruikt dan de waarnemingsdrempel, is één kandidaat die de steekproef overschrijdt, gelijk aan een unieke overeenkomst die past in de volledige kalender.

Identify.known\_source Identify.lean 56

Stel dat we al precies weten dat één persoon past in de hele kalender en de twee samen hebben te weinig staten om een meningsverschil te verbergen. Dan kan alleen die persoon het monster doorgeven.

Identify.zero\_known Identify.lean 63

Als we nog geen herstel hebben gezien, maar nog steeds precies weten dat één persoon past, kan een gecombineerd aantal onder k plus 4 staten ons ook die persoon uit de steekproef identificeren.

Recognition.fits Recognition.lean 16

Geef de twee kandidaten uitgangspunten in hetzelfde systeem. We kunnen nu de gecombineerde grens gebruiken voor twee paden in het driepersoonsvoorbeeld.

Recognition.distinguishes Recognition.lean 25

In een paar uiteenlopende paden past precies één persoon in de hele kalender, maar de eindige steekproef kan die persoon niet uniek identificeren.

Recognition.sharp Recognition.lean 39

Als we precies weten dat één persoon past in het volledige record, is de precieze staat gebonden die identificatie garandeert door eindige waarnemingen afhankelijk van of we al het eerste herstel hebben gezien.

Recognition.demo\_small Recognition.lean 58

In de demonstratie bezoekt het pad vanaf het uitgangspunt van een persoon maximaal vier volledige toestanden.

Recognition.demo\_sample Recognition.lean 68

Slechts één van de andere twee mensen in de demonstratie zegt nee op de eerste twee dagen en ja van dag drie tot dag vijf.

Recognition. demo\_identifies Recognition.lean 75

In dat voorbeeld, gelet op de eerste persoon en een duidelijke tweede positie, bepaalt de eindige steekproef een unieke geldige tabel van overeenkomsten.

## 90

**De oorspronkelijke operatie in het vorige volume en item 8**

De onderstaande vergelijkingen bevatten de eerste twee boeken afzonderlijk. Hier vergelijken we de eenwaarde-operatie in dit boek met het eerdere generatiesysteem en vragen of de operatie alleen al drie namen kan regelen.

Calibration.number Comparison.lean 14

In de twee boeken wordt 'precies drie personen' op verschillende manieren uitgedrukt. Het controleren van elk deel laat zien dat de uitdrukkingen gelijkwaardig zijn.

Calibration.generation Comparison.lean 23

De weerspiegelings- en generatievoorwaarden in het vroegere boek volstaan om de koppeling te laten voldoen aan de vereisten van dit boek voor swaps en willekeurige hernoeming.

Calibration.all\_choices Comparison.lean 37

Neem de operatie in dit boek en kies twee verschillende mensen als uitgangspunt en de tegenhanger. We kunnen een systeem voltooien dat voldoet aan de voorwaarden van de vorige generatie.

Calibration.forget\_origin Comparison.lean 50

Met meer dan één persoon, zet het eerdere beginpunt en de reflectie opzij. De voorwaarden voor de resterende operatie zijn precies onze twee regels.

Calibration.built\_in Comparison.lean 60

De eerdere interpretatie omvat per definitie de productievoorwaarden. De werking ervan voldoet automatisch aan de nieuwe regels.

Calibration.eight Comparison.lean 63

In punt 8 van het eerdere boek wordt gezegd dat de Vader, Jezus en de Heilige Geest onderscheiden zijn en tezamen voor alle drie personen in aanmerking komen.

Calibration.named\_points Comparison.lean 67

Onder de in punt 8 genoemde rollen geeft het toepassen van de oorspronkelijke werking op de Vader en Jezus de overgebleven persoon.

Calibration.every\_eighth Comparison.lean 76

Als we eenmaal aangeven welke twee personen in het nieuwe model overeenkomen met de Vader en Jezus, is de derde match en de hele tafel uniek.

Calibration.no\_second Comparison.lean 82

Identificeer alleen de vader en twee overeenkomsten behouden de hele operatie. De ene komt overeen met een bepaalde andere persoon met Jezus en de andere niet.

## 91

**De dagelijkse lezingen in punt 17**

Vergelijk alleen maar de kolom die het leven van een mens vanaf de dag van het overlijden opschrijft met het vroegere model. Zijn interpretatie vereist al dat het leven na het herstel doorgaat.

Calibration.Days.clock Comparison.lean 100

Tel de sterfdag als de eerste dag. Voeg een eerste ja toe aan het oude record met een ja vanaf dag drie om het nieuwe patroon te verkrijgen.

Calibration. Days.projection Comparison.lean 115

In de kolom consistent zowel met item 17 van het vorige deel als met het model van alle 31 items, geeft het toevoegen van het initiële ja een ononderbroken reeks ja-antwoorden die precies op de derde dag beginnen.

Calibration. Days.admissible Comparison.lean 121

Sommige vaste tests kunnen een kalenderkolom van het eerdere model samen met dag nul exact overeenstemmen wanneer de volledige toestand van dag twee zich nooit herhaalt.

Calibration.Days.same\_law Comparison.lean 128

Voor zover de eerste twee dagen van nul mogelijk zijn, kan de vaste regel nog steeds niet elke toegestane test dwingen om in de kalender van punt 17 te passen.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Als een stap nooit staten samenvoegt en we de kalender verkrijgen met dag nul en item 17, kan geen eindige bovengrens de staten dekken.

Calibration. Days.hidden\_state Comparison.lean 139

Onder dezelfde regel en test geven twee schakelaarinstellingen identieke eerdere gegevens. Eentje komt overeen met de kalender van een model dat alle 31 items bevat. De andere slaagt zelfs niet in de kalender van punt 17.

Calibration.Days.enough Comparison.lean 148

Met maximaal vier staten, geeft het passeren van de steekproef door dag vijf ons een model van alle 31 items die overeenkomen met deze kolom.

Calibration. Days.insufficient Comparison.lean 152

De vierpositie wijzerplaat met het licht aan op dag drie en dag vier kan niet in de hele kalender van het eerdere punt 17 passen.

Calibration. Days.arbitrary\_length Comparison.lean 160

Zonder bound on-toestanden laat elke eindige reeks van waargenomen ja-antwoorden twee voortzetting toe. Eén komt overeen met de kolom en één niet.

## 92

**Identiteit en kalender samen vergelijken**

We vergelijken nog steeds slechts één identiteit en één kalenderkolom. Het eerdere model voldoet aan alle 31 punten. Andere gegevens die overeenkomen met deze twee kenmerken hebben nog steeds onafhankelijke gronden nodig voor alle 31.

Calibration.Joint.dated Comparison.lean 182

Voor een bepaald ouder model dat al aan punt 17 voldoet, is het kalenderpatroon van dit boek gelijk aan een ja op dag nul en een akkoord dag na dag vanaf het overlijden.

Calibration. Joint.coordinate Comparison.lean 188

Zodra we de eerdere kalendervoorwaarden hebben vastgesteld, is het vergelijken van zowel de eerste persoon als de dagelijkse metingen gelijk aan de voorwaarde van het nieuwe project voor het matchen van twee posities.

Calibration. Joint.identification Comparison.lean 195

Als het eerdere model voldoet aan alle 31 items en elk pad bezoekt maximaal vier staten, geeft een unieke kandidaat die de steekproef doorgeeft precies één manier om de identiteit te matchen met behulp van die kolom.

Calibration. Joint.actual\_example Comparison.lean 201

Een van de eerdere modellen die we hebben samengesteld, heeft een unieke overeenkomst met onze demonstratie op de eerste persoon en een kalenderkolom.

Calibration. Joint.same\_record Comparison.lean 210

Verander de verborgen schakelaar van de gekozen kandidaat. Iedereen's record door dag twee blijft hetzelfde.

Calibration.Joint.detected Comparison.lean 222

Met één van de drie mensen die al gekoppeld zijn aan de eerste, kan het inschakelen van de schakelaar van een andere persoon een unieke overeenkomst geven met die twee stukjes informatie in het eerdere model.

Calibration.Joint.nobody Comparison.lean 236

Met de schakelaar uit, de kalender van de dood af mist punt 17 van het vorige boek voor elke persoon die we konden kiezen.

Calibration. Joint.all\_structure Comparison.lean 241

Houd de driepersoonsoperatie, de eerste persoon, de regel, de test en de eerste twee dagen vast. Een verschil op dag drie kan de ene kant met een unieke match laten en de andere met geen.

Pagina’s · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Enkele aannames en de christelijke leer](book-4-1.md#1)

[Leesgids](README.md) · [Samen lezen (5)](lessons.md) · [Bijbelse passages (66)](scripture.md) · [Bijbelvragen (265)](questions.md) · [Aannames (144)](premises.md) · [Conclusies (49)](claims.md)
