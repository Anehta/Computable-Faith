# Credo · 2 · Van het bestaan naar Christus? · 41–72

[Leesgids](README.md) · [Samen lezen (5)](lessons.md) · [Bijbelse passages (66)](scripture.md) · [Bijbelvragen (265)](questions.md) · [Aannames (144)](premises.md) · [Conclusies (49)](claims.md)

Nederlands · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Taalindex](../../LANGUAGES.md)

> Deze vertaling is deels automatisch gemaakt en kan fouten bevatten. Vergelijk deze tekst met het origineel voordat je hem deelt of bij het lesgeven gebruikt. EN markeert de Engelse tekst.

De paginanummers komen overeen met die van het origineel. Raadpleeg het origineel voor afbeeldingen, formules en proeven.

Pagina’s · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Hoe zeggen we "tenminste zoveel"?**

Zorg eerst dat we het vereiste aantal objecten kunnen tellen. Voeg dan kleinere vragen bij elkaar in een tabel met antwoorden per getal.

Equality.fill\_depth Spectrum.lean 43

Het opeenvolgend vragen naar meer verschillende objecten voegt hetzelfde aantal geneste kwantificatoren toe.

Equality.makes\_space Spectrum.lean 50

Zodra we een bepaald aantal verschillende objecten hebben gevonden, kan geen kortere lijst ze allemaal bevatten.

Equality.fill\_correct Spectrum.lean 64

Gezien een aantal verschillende objecten in de hand, kunnen we precies het vereiste aantal nieuwe vinden wanneer de totale capaciteit voldoende is.

Equality.atLeast\_correct Spectrum.lean 85

De zin die we hebben geschreven voor tenminste dit veel geeft echt een ondergrens aan op de telling.

Equality.capacity Spectrum.lean 88

Een zaal met een vast aantal zitplaatsen kan een groep precies plaatsen wanneer de mensen niet talrijker zijn dan de zitplaatsen.

Equality.sharp Spectrum.lean 98

Om te testen of er tenminste nog één object is, geeft het stopzetten van een kort antwoord een verkeerd antwoord. In het algemeen kunnen we de limiet op de cheque niet verlagen.

Equality.word\_ok Spectrum.lean 109

Schrijven van een programma s ja of nee als een logische zin behoudt het antwoord.

Equality.yes\_branch Spectrum.lean 112

Wanneer de voorwaarde geldt, hebben we alleen het eerste van de twee antwoorden nodig.

Equality.no\_branch Spectrum.lean 117

Als de voorwaarde faalt, hebben we alleen het tweede antwoord nodig.

## 42

**Welke vragen gaan verder dan de taal zelf?**

We gebruiken alleen eerste orde logica, gelijkheid en variabelen zonder verdere betekenis. Het toevoegen van namen, kleuren of relaties vereist een nieuwe studie.

Equality.profile\_correct Spectrum.lean 126

Verander de antwoorden voor elke telling in een reeks vragen. Voor elk getal dat boven de gekozen limiet ligt, wordt het laatste antwoord opnieuw gebruikt.

Equality.profile\_depth Spectrum.lean 140

De vragen over de tellingen blijven binnen de gekozen grens voor het nestelen.

Equality.sizes\_only Spectrum.lean 153

In een taal met alleen gelijkheid kan elke zin zonder open variabelen worden vervangen door een combinatie van drempels op de telling. Dit werkt in eindige en oneindige domeinen.

Equality.spectra Spectrum.lean 165

Vermeld de waarheidswaarden voor elke grootte vanaf nul. Zinnen die alleen gelijkheid gebruiken, drukken precies de lijsten uit die uiteindelijk niet meer veranderen.

Equality.formula\_fixed Spectrum.lean 189

Met slechts één plaats over om een object te identificeren en geen extra namen of relaties, behoudt het hernoemen van alles het oordeel.

Equality. formulas\_cannot\_name Spectrum.lean 193

Als een formule van dit soort precies één object selecteert, kunnen er in het begin niet twee verschillende objecten zijn geweest.

Equality.no\_parity Spectrum.lean 197

Geen enkele zin met alleen gelijkheid kan testen of de grootte even is voor elke positieve eindige grootte.

Equality.nat\_room Spectrum.lean 205

Hoe veel plaatsen we ook specificeren, er zijn genoeg verschillende natuurlijke getallen om ze te vullen.

Equality.no\_finiteness Spectrum.lean 209

Elke zin die gelijkheid alleen gebruikt die geldt in elk eindig niet-leeg domein geldt ook in het oneindige domein van alle natuurlijke getallen.

## 43

**Hier bestaan en overal bestaan**

Noodzaak is altijd relatief ten opzichte van de mogelijkheden die we toestaan. Het vinden van iets hier geeft ons niet het recht om aan te nemen dat elk geval niet-leeg is.

Possibility.unavoidable Possibility.lean 21

Wanneer elk ding met alles wat het nodig heeft moet komen, is een geval niet-leeg precies wanneer de gemeenschappelijke bron aanwezig is.

Possibility.necessary\_iff Possibility.lean 25

Wanneer alle afhankelijkheden worden gerespecteerd, is de gemeenschappelijke bron in elk geval precies aanwezig wanneer elk geval niet leeg is.

Possibility. one\_necessary\_source Possibility.lean 30

Combineer de drie regels voor een gemeenschappelijke bron met twee voorwaarden op elke wereld. Elke wereld is niet leeg en bevat alles wat haar leden nodig hebben. Dan is één unieke bron overal aanwezig.

Possibility. path\_characterization Possibility.lean 42

Elke lijst die de afhankelijkheden respecteert en A omvat, moet B precies bevatten als we afhankelijkheden van A naar B kunnen volgen.

Possibility. robust\_necessity Possibility.lean 46

Van alle niet-lege lijsten met betrekking tot de afhankelijkheden is alleen de gemeenschappelijke bron onmisbaar voor elke lijst.

Possibility. no\_modal\_shortcut Possibility.lean 59

Zelfs met iets hier en een unieke bron in het diagram, het toestaan van één lege lijst sluit alles uit dat overal aanwezig is.

Possibility.shifting Possibility.lean 69

A en B nemen de beurt. Iemand is altijd aanwezig, maar niemand is altijd aanwezig.

Possibility. common\_by\_omission Possibility.lean 82

Stel dat geen enkele lijst leeg is, we kunnen de afwezigheden van twee lijsten combineren, en één lijst is eindig. Tenminste één persoon is nooit afwezig.

Possibility.endless\_loss Possibility.lean 106

Blijf het beginpunt van de lijst met gehele getallen verhogen. Elke lijst is niet leeg en we kunnen het steeds verder beperken. Uiteindelijk valt elk geheel getal weg.

Possibility. indistinguishable\_doubles Possibility.lean 114

Twee mensen kunnen altijd samen verschijnen, zelfs als alle regels gelden. De constante aanwezigheid alleen al laat de uniekheid open.

## 44

**Als mensen samen aanwezig zijn, waarom is hun aantal dan nog steeds onzeker?**

Door de lijst zo beperkt mogelijk te maken, blijkt alleen maar dat iedereen die overblijft altijd aanwezig is. We moeten nog steeds vragen of er twee van elkaar te onderscheiden zijn.

Presence.minimum Presence.lean 23

Als we afwezigheden kunnen combineren en één eindige lijst hebben, bevat een lijst precies de mensen die altijd aanwezig zijn.

Presence.iff\_minimum Presence.lean 49

Gezien één eindige lijst, kunnen we twee soorten afwezigheden combineren wanneer er een lijst bestaat met alle en alleen de mensen die altijd aanwezig zijn.

Presence.unique\_pattern Presence.lean 55

De voorwaarden op de lijsten zorgen ervoor dat er altijd ten minste één persoon aanwezig is. Al deze mensen hebben een gemeenschappelijk uiterlijk patroon.

Presence.unique\_bearer Presence.lean 61

Het vereisen van een lijst die elk paar van verschillende mensen scheidt, geeft ons de verdere garantie dat er altijd maar één persoon aanwezig is.

Presence.joint\_room Presence.lean 72

In het voorbeeld waar één persoon optioneel is en alle anderen altijd aanwezig zijn, kunnen we de afwezigheden van twee lijsten tegelijk behouden.

Presence.necessary\_room Presence.lean 80

In dit voorbeeld is iedereen, behalve de optionele persoon, altijd aanwezig.

Presence.mem\_enum Presence.lean 92

De eindige lijst van getallen die we genereren bevat echt elk getal in het gespecificeerde bereik.

Presence.any\_size Presence.lean 103

Elk positief geheel getal kan het exacte aantal mensen zijn dat altijd aanwezig is. Zelfs als de lijsten verschillen, kunnen die mensen één patroon van uiterlijk delen.

## 45

**Hoe vormen individuele afhankelijkheden een pad?**

Hier volgen we pijlen van resultaten terug naar voorwaarden. Het beëindigen van elk pad, het opnieuw verbinden van takken en het verbinden van het diagram beantwoorden elk een ander probleem.

Path.one Dependence.lean 20

Een enkele directe afhankelijkheid is al een pad van afhankelijkheid.

Path.append Dependence.lean 22

Als je A kunt bereiken en dan van A naar B kunt gaan, brengt het verbinden van de twee paden je naar B.

Path.along Dependence.lean 27

Een eigenschap die langs elke rand wordt bewaard, wordt tot aan het andere uiteinde van een eindig pad bewaard.

Ground.pinned Dependence.lean 56

Terugsporen vanaf een punt zonder voorwaarden brengt ons alleen maar naar dat punt zelf.

Ground.bound Dependence.lean 61

Als elke achterwaartse zoektocht eindigt, kunnen we van elk punt naar één komen zonder verdere voorwaarden.

Ground.normal Dependence.lean 72

Als iedere achterwaartse zoektocht eindigt en iedere vork zich weer kan voegen, bereiken we slechts één uiteindelijk uitgangspunt vanaf een bepaalde plaats.

Ground.transport Dependence.lean 90

Als elke achterwaartse zoektocht eindigt en de takken zich kunnen herenigen, leiden twee punten die verbonden zijn als we de pijldirecties negeren, terug naar hetzelfde uiteindelijke beginpunt.

Ground.one\_source Dependence.lean 100

Een niet-leeg netwerk, beëindiging van elke achterwaartse zoektocht, takken die zich kunnen aansluiten en een met elkaar verbonden diagram garanderen een unieke gemeenschappelijke bron.

Forks.without\_contact Forks.lean 11

Houd de beëindiging en de regel voor vorken maar laat twee geïsoleerde punten toe. We kunnen de gemeenschappelijke bron verliezen.

Forks.without\_join Forks.lean 28

Houd verbondenheid en beëindiging maar laat één ding afhangen van twee niet-gerelateerde voorwaarden. Opnieuw kunnen we de gemeenschappelijke bron verliezen.

## 46

**Sluit het hebben van een bron traceren voor altijd uit?**

Eindelijk dezelfde plaats bereiken is iets heel anders dan alle paden tot een einde brengen.

Ground.near\_forward Dependence.lean 106

Elke route die we kunnen volgen langs de pijlen blijft open nadat we de aanwijzingen hebben gewist.

Ground.near\_backward Dependence.lean 111

Verwijder de aanwijzingen en we kunnen ook een route volgen langs de pijlen in omgekeerde.

Ground.conditions Dependence.lean 116

Met een gemeenschappelijke bron zijn er geen geïsoleerde delen. De takken van elke vork kunnen bij de bron samenkomen.

Ground.exact Dependence.lean 122

In een niet-leeg netwerk waar elk achterwaartse zoeken eindigt, is het hebben van een unieke gemeenschappelijke bron gelijk aan verbonden zijn met elke vork die zich weer kan aansluiten.

Ground.unique\_primitive Dependence.lean 126

Zodra we een gemeenschappelijke bron hebben zonder voorwaarden, is er geen tweede onafhankelijk uitgangspunt in het diagram.

Ground.rank Dependence.lean 129

Als een met een natuurlijk getal gemarkeerd niveau met elke stap achteruit strikt afneemt, moet de zoektocht eindigen.

Forks.without\_stop Forks.lean 51

Elk getal is afhankelijk van een groter getal. Het diagram is verbonden en de takken kunnen elkaar ontmoeten, maar we bereiken nooit een startpunt.

Forks. termination\_not\_required Forks.lean 76

Bij elke stap kunnen we rechtstreeks naar nul gaan of naar grotere getallen. Er is nog steeds een unieke gemeenschappelijke bron, maar sommige paden eindigen nooit.

## 47

**Wat kunnen we leren van de records?**

Om een antwoord te kunnen opzoeken, is alleen correspondentie nodig. Het laat open of iemand geleerd heeft het te gebruiken of de uitkomst kan beheersen.

Info.readable\_iff Information.lean 35

We kunnen op zoek naar een antwoord van een signaal alleen precies wanneer het antwoord is hetzelfde in twee situaties geven dat signaal.

Info.complete\_iff Information.lean 45

Een signaal beantwoordt elke ja-of-nee-vraag over de proeven als en alleen als afzonderlijke proeven altijd afzonderlijke signalen geven.

Info.propagate Information.lean 54

Stel dat er één gemeenschappelijke bron is, elke achterwaartse zoektocht eindigt en de ingangen bepalen de neerwaartse resultaten. Identieke records bij de bron geven dan identieke records door het hele netwerk.

Info.source\_criterion Information.lean 63

In dit deterministische netwerk kan de bron alle proeven precies onderscheiden wanneer de gegevens van het gehele netwerk ze samen kunnen onderscheiden.

Info.first\_difference Information.lean 71

Als het netwerk verandert en de ingangen bepalen de downstream-resultaten, kan alleen de bron veranderen, terwijl alle directe ingangen vast blijven.

Info.frozen Information.lean 83

Wanneer de ingangen de resultaten achteraf bepalen en elke achterwaartse zoektocht eindigt, wordt het hele netwerk gerepareerd door de gemeenschappelijke bron te repareren.

Info.powers Information.lean 87

Als het signaal elk geval onderscheidt, is het kunnen instellen op elke mogelijke waarde gelijk aan het kunnen realiseren van elke haalbare beschrijving van een geval.

Info.signal\_not\_control Information.lean 96

Dezelfde weergave onderscheidt twee situaties. Een controller kan beide selecteren en een andere kan slechts één selecteren. Het zien van het verschil geeft geen garantie van controle.

Info.internal\_limit Information.lean 106

Als elke staat slechts één vraag kan coderen, zal ten minste één ja-of-nee-vraag over de staten van de lijst ontbreken.

Info.two\_laws Information.lean 118

Twee punten met een enkele eenzijdige afhankelijkheid voldoen aan alle drie de voorwaarden. Paden eindigen, takken kunnen weer samenkomen en het diagram is verbonden.

Info.need\_local\_law Information.lean 129

Laat een stroomafwaartse punt zelf veranderen. De bron kan vast blijven staan terwijl de gecombineerde dossiers nog steeds twee gevallen uit elkaar houden.

## 48

**Hoe kunnen we twee namen met elkaar verbinden?**

Eerst vereisen consistente aanwijzingen. Lees elke zelfde-persoon link in beide richtingen en volg de links één voor één langs een keten.

Names.rev Names.lean 25

Als een ketting van aanwijzingen van dezelfde persoon leidt van A naar B, leidt het ook van B naar A.

Names.trans Names.lean 30

Als het bewijs A met B verbindt als dezelfde persoon, en ook B op die manier met C verbindt, dan verbindt het A met C.

Names.same Names.lean 32

Als elke aanwijzing van dezelfde persoon betrouwbaar is, identificeert een keten van deze aanwijzingen nog steeds één persoon.

Names.conflict Names.lean 40

Als een betrouwbaar verslag zegt dat namen van twee verschillende groepen betrekking hebben op verschillende mensen, moeten de mensen in die groepen verschillend zijn.

Names.card Names.lean 48

Twee namen worden met elkaar verbonden door links van dezelfde persoon wanneer de lijsten van namen die van elk bereikbaar zijn, identiek zijn.

Names.faithful Names.lean 55

Zonder conflicten kunnen we een ander persoon toewijzen aan elke verbonden groep namen en alle aanwijzingen bevredigen.

Names.consistent Names.lean 59

Het toewijzen van alle namen aan mensen is precies mogelijk wanneer geen enkel paar dat expliciet anders wordt genoemd, ook verbonden is door links van dezelfde persoon.

Names.equality Names.lean 65

Met consistente aanwijzingen en geen limiet op het aantal mensen, twee namen moeten verwijzen naar dezelfde persoon alleen als een keten van dezelfde persoon aanwijzingen verbindt hen.

## 49

**Wanneer kunnen we een ander persoon uitsluiten?**

Kunnen we twee namen samenvoegen? Vergelijk een soortgelijke vraag in het netwerk. Als iedereen door één persoon moet, sluit dat dan andere succesvolle teams uit?

Names.fuse Names.lean 71

Zodra we het nummer van B vervangen door dat van A, hebben beide hetzelfde nummer.

Names.changed Names.lean 73

Als we twee groepen getallen samenvoegen, moeten alle getallen die gelijk zijn, uit die twee groepen komen.

Names.can\_merge Names.lean 82

Als er geen aanwijzing is dat de twee groepen verschillende mensen noemen, is het behandelen van hen als één persoon nog steeds geschikt voor elke bekende conditie.

Names.inequality Names.lean 92

Met consistente aanwijzingen moeten twee namen verwijzen naar verschillende mensen als en alleen als ten minste één aanwijzing tussen de twee groepen zegt dat de mensen verschillend zijn.

Names.undecided Names.lean 98

Zonder een ketting van dezelfde persoon noch bewijs van verschillende mensen, kunnen we één zaak regelen met één persoon en een andere met twee.

Names.elimination Names.lean 104

Als de lijst echt iedereen omvat en we alle andere kandidaten hebben uitgesloten, kunnen we degene identificeren die overblijft.

Network.aligns Network.lean 10

In het testnetwerk is de persoon die bepaalt of het team alle routes bestrijkt, dezelfde persoon die elke route naar een openbare terminal moet passeren.

Network.one Network.lean 24

Markeer beide terminals ook als mensen. Er is nog steeds maar één persoon door wie alle routes moeten gaan.

Network.both\_teams Network.lean 36

Dat één persoon alle routes kan afleggen. De anderen kunnen ook slagen door beide terminals te bestrijken.

Network.weaker Network.lean 44

Zelfs met slechts één persoon op elke route, kunnen beide teams in een divisie slagen. De twee eisen verschillen in sterkte.

## 50

**Door welke punten moet elke route gaan?**

Geef aan welke punten we langs een pad kunnen gebruiken. Als er een pad door dat gebied bestaat, kunnen we bestuderen welke punten elke route nodig heeft.

Route.start Routes.lean 19

Een gebied dat een volledige route mogelijk maakt, moet zijn startpunt omvatten.

Route.last Routes.lean 24

Een regio die een volledige route mogelijk maakt, moet ook zijn bestemming omvatten.

Route.relax Routes.lean 29

Vergroot het gebied en elke route blijft open.

Route.prepend Routes.lean 34

Voeg een stap aan de voorkant toe en sluit het nieuwe startpunt in de regio in om een langere route te maken.

Route.append Routes.lean 38

Twee paden die elkaar ontmoeten in hetzelfde gebied vormen ook een pad in dat gebied.

Route.plain Routes.lean 43

Verwijder de beperkingen op de punten langs de weg en elke eerder geopende route blijft open.

Route.paths Routes.lean 48

Als er een pad bestaat, kunnen we het volgen als elk punt is toegestaan.

Route.tails Routes.lean 53

Van elk punt langs een toegestane route kunnen we doorgaan naar de oorspronkelijke bestemming.

Route.trim Routes.lean 58

Het verwijderen van onbereikbare punten vanaf een eerdere startplaats behoudt dit deel van de route door het huidige startpunt.

RouteOrder.closed Routes.lean 71

Als het traceren van een stap achteruit op een gegeven moment moet eindigen, kan het traceren van ten minste een stap achteruit ook niet eeuwig doorgaan.

RouteOrder.lower\_of\_ne Routes.lean 80

Om van A naar een ander punt B te komen, is minstens één stap nodig.

RouteOrder.no\_loop Routes.lean 85

Als elke achterwaartse zoektocht eindigt, kan geen positief aantal stappen ons terug naar dezelfde plaats brengen.

## 51

**In welke volgorde moeten we die punten doorlopen?**

Volg een bericht van de ontvanger terug naar de bron. Als elke weg terug van B door C gaat, dan is C dichter bij de bron dan B of is B zelf.

RouteOrder.antisym Routes.lean 89

Stel dat elke achterwaartse zoektocht moet stoppen. Als we A terug kunnen traceren naar B en B terug naar A, moeten ze dezelfde positie hebben.

RouteOrder.minimal Routes.lean 95

Wanneer elke achterwaartse zoektocht eindigt, heeft elke niet-lege set van kandidaat-punten ten minste één die we kunnen terugleiden naar geen andere kandidaat.

RouteOrder.self Routes.lean 108

Elke route die op een punt begint, omvat dat punt.

RouteOrder.endpt Routes.lean 109

Alle routes naar een bepaalde bestemming omvatten die bestemming.

RouteOrder.transfer Routes.lean 111

Als een vereist punt verschilt van het uitgangspunt, blijft het onvermijdelijk na elke eerste stap.

RouteOrder.below Routes.lean 114

Als we de bron kunnen bereiken, kunnen we ook elk punt bereiken dat op alle paden naar de bron ligt.

RouteOrder.comesAfter Routes.lean 117

Elk pad naar de bron gaat door A. Elk pad van A naar de bron gaat door B. Dus het oorspronkelijke pad moet ook door B gaan.

RouteOrder.if\_children Routes.lean 120

Voordat we de bron bereiken, als een punt onvermijdelijk is na elke mogelijke eerste stap, is het al onvermijdelijk.

RouteOrder.compare Routes.lean 127

De punten op elke route van een bepaalde plaats naar de bron hebben een volgorde. Tenminste één van de twee ligt op elke route van de andere naar de bron.

RouteOrder.nearest Routes.lean 142

Van elke niet-lege groep van gedeelde onvermijdelijke punten kunnen we de dichtst bij de bron. Alle anderen moeten er doorheen om de bron te bereiken.

## 52

**Wanneer impliceren tweepersoonsvergaderingen dat één persoon de hele tijd aanwezig is?**

Tel alleen punten die vooraf als mensen zijn gemarkeerd. Routes kunnen een machine delen zonder één persoon te delen.

Bottleneck.flip Bottleneck.lean 25

Als de routes van A en B een onvermijdelijk punt delen, behoudt het ruilen van A en B dat feit.

Bottleneck.backwards Bottleneck.lean 29

Als de merken op twee paden niet overlappen, laat het ruilen van de paden ze disjoint.

Bottleneck.consolidate Bottleneck.lean 35

Stel dat elke mogelijke volgende stap achteruit aan deze kant een onvermijdelijke persoon deelt met de andere kant. We kunnen één persoon vinden die beide kanten al moeten passeren.

Bottleneck.advance Bottleneck.lean 48

Als de zijden geen onvermijdelijke persoon gemeen hebben, kan een zijde die nog te kort komt aan de bron ten minste één stap achteruit zetten en die eigenschap behouden.

Bottleneck.lift Bottleneck.lean 55

Stel dat twee routes geen mensen delen. Als het punt dat we willen toevoegen geen persoon deelt met de andere route, kunnen we die stap veilig toevoegen.

Bottleneck.base Bottleneck.lean 63

Als één eind al de bron is en de twee kanten geen onvermijdelijke persoon delen, kunnen we direct twee routes kiezen die geen mensen delen.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Als elke achterwaartse zoektocht eindigt, hebben twee partijen zonder onvermijdelijke persoon in gemeen complete routes die helemaal geen mensen delen.

Bottleneck.pair\_iff Bottleneck.lean 92

Elk paar routes van de twee ontvangers delen een persoon precies wanneer er een persoon is die geen van beide kan vermijden.

Bottleneck.common Bottleneck.lean 113

Gegeven een bron en een ontvanger, stel dat elke achterwaartse zoektocht eindigt en elk paar complete routes een persoon delen. Van de mensen op elke route is er precies één die het dichtst bij de bron is.

Bottleneck.from\_gate Bottleneck.lean 130

Als er op elke route één persoon is, zullen twee routes die persoon ontmoeten.

Bottleneck.criterion Bottleneck.lean 133

Onder onze netwerkomstandigheden is het testen of elk paar routes een persoon deelt, gelijk aan het testen op een unieke gemeenschappelijke boodschapper die het dichtst bij de bron is.

Bottleneck.failure Bottleneck.lean 139

Als er geen persoon op elke route door het netwerk is, kunnen we twee routes kiezen die geen mensen delen.

## 53

**Het traceren van verschillen in wat we ontvangen terug naar de afzender**

Zet alle berichten van de ontvangers samen. Als inputs de outputs bepalen, leidt een verschil in de outputs terug naar een verschil stroomopwaarts.

Transmission.trace\_change Transmission.lean 22

In een netwerk waar input de resultaten achteraf bepaalt, laten verschillende records bij de ontvanger ons een pad van verschillen terug naar de bron volgen.

Transmission. carries\_difference Transmission.lean 40

Als stroomafwaarts in de verslagen twee proeven worden onderscheiden, moet het verslag op elke onvermijdelijke post ze ook onderscheiden.

Transmission.clarity Transmission.lean 46

Indien het ontvangen dossier alle gevallen onderscheidt, onderscheidt het dossier op elke post die gemeenschappelijk is voor elke route ook alle gevallen.

Transmission.source\_clear Transmission.lean 54

Als de ontvangen verslagen alle gevallen onderscheiden, dan onderscheidt ook de verslagen bij de bron ze allemaal.

Transmission.read\_together Transmission.lean 58

Onder deze omstandigheden kunnen de bron en de gedeelde post dezelfde ja-of-nee vragen over de proeven uit hun archieven beantwoorden.

Transmission.source Transmission.lean 91

Onder de voorwaarden van het volledige netwerk is er een enkele gemeenschappelijke bron. Het is aanwezig in elk geval en zijn verslagen onderscheiden alle processen.

Transmission.channel Transmission.lean 97

Voor zo'n bron is er precies één dichtstbijzijnde menselijke post gemeenschappelijk voor elke route. Het neemt een andere plaats in dan de bron en onderscheidt evenveel beproevingen.

Transmission.combined Transmission.lean 104

Het samenbrengen van de twee argumenten in één netwerk identificeert zowel de unieke gemeenschappelijke bron als de gedeelde post die er het dichtst bij ligt.

Transmission.no\_visibility Transmission.lean 111

Als downstream records niet alle proeven onderscheiden, kunnen we een voorbeeld geven waar de bron proeven onderscheidt die de onvermijdelijke post niet kan.

## 54

**Combineren van lijsten van oneindig veel mensen**

Begin met een algemene wiskundige methode. Voeg één persoon tegelijk toe en laat elke keten van geneste lijsten combineren.

Chain.le\_self Chain.lean 26

Iedereen op een lijst hoort bij die lijst.

Chain.antisym Chain.lean 28

Als twee lijsten elkaar bevatten, zijn het dezelfde mensen.

Chain.trans Chain.lean 31

Iedereen op lijst A is op lijst B. Iedereen op lijst B is op lijst C. Iedereen op lijst A is dus op lijst C.

Chain.member Chain.lean 34

Combineer de mensen van meerdere lijsten en elke originele lijst zit in de gecombineerde.

Chain.extend Chain.lean 50

Het toevoegen van een gekozen persoon houdt iedereen al op de lijst.

Chain.compareWith Chain.lean 52

Vergelijk elke fase met een fase die voldoet aan de regel voor het toevoegen van één persoon tegelijk. De andere fase past er ofwel in of bevat al zijn volgende stap.

Chain.tight Chain.lean 72

Elke fase die we bouwen, voldoet aan de regel om één persoon tegelijk toe te voegen.

Chain.tower Chain.lean 102

Lijsten die op de gespecificeerde manier zijn gekweekt, kunnen worden vergeleken. Van alle twee, moet de ene de andere bevatten.

Chain.top Chain.lean 108

Kies een nieuwe persoon als er iemand ontbreekt en laat geneste lijsten combineren. We kunnen uiteindelijk iedereen opnemen.

Chain.induction Chain.lean 120

Stel dat een eigenschap geldt voor de lege lijst, overleeft het toevoegen van een persoon en overleeft het combineren van geneste lijsten. Dan geldt het voor de lijst van iedereen.

## 55

**Hoeveel impliceren drie stemregels samen?**

Meer ja-stemmen kunnen geen kwaad. Elke stemming omkeren keert het resultaat om. Eerst rijen tellen en eerst kolommen geeft op elke vierkante tafel hetzelfde antwoord.

Selection.endpoints Selection.lean 31

Als meer ja-stemmen geen kwaad kunnen en het omkeren van alle stemmen de uitkomst omkeert, verliest een unanieme afwijzing en wint een unanieme goedkeuring.

Selection.exclusive Selection.lean 36

Volgens deze twee regels kunnen twee teams zonder gezamenlijke leden het voorstel niet elk afzonderlijk uitvoeren.

Selection.no\_split Selection.lean 40

Als alle drie de stemmingsregels gelden, verliezen twee teams die afzonderlijk verliezen ook samen.

Selection.chain\_limit Selection.lean 68

Neem een keten van geneste verloren teams van elke lengte. De drie regels garanderen dat zelfs het gecombineerde team verliest.

Selection.single Selection.lean 86

Zelfs met een oneindig aantal kiezers, zorgen de drie regels ervoor dat iemand het voorstel met één stem kan dragen.

Selection.individual Selection.lean 95

Stel dat meer ja-stemmen geen kwaad kunnen en het omkeren van elke stem de uitslag omkeert. Als één persoon alleen kan winnen, moet het voorstel zonder die persoon verliezen.

Selection.identity Selection.lean 106

Als het resultaat van elke stem altijd overeenkomt met zowel de stem van A als die van B, dan moeten A en B dezelfde persoon zijn.

Selection.exactly\_one Selection.lean 109

Samen vormen de drie regels een unieke beslissende kiezer. Het resultaat komt altijd overeen met het antwoord van die persoon.

Selection.point\_laws Selection.lean 114

Het vooraf kiezen van een beslissende kiezer en het nemen van het antwoord van die persoon als resultaat voldoet echt aan alle drie de regels.

Selection.as\_point Selection.lean 117

Als een regel overeenstemt met de stem van één persoon in elke stemming, is het dezelfde functie als het rechtstreeks lezen van die stem.

Selection.characterization Selection.lean 122

De drie stemmingsvoorwaarden samen zijn gelijk aan het hebben van precies één kiezer wiens stem altijd het resultaat bepaalt.

Selection.no\_anonymous Selection.lean 132

Met twee verschillende mensen kunnen we niet aan alle drie de voorwaarden voldoen en ook volhouden dat het uitwisselen van twee stemmen het resultaat nooit verandert.

## 56

**Wat kan er veranderen als we één regel laten vallen?**

Controleer de drie voorwaarden op kleine voorbeelden. Vraag vervolgens afzonderlijk of iedereen samen geholpen kan worden en of iedereen afzonderlijk geholpen kan worden.

Choices.more\_mono Choices.lean 19

Wanneer een meerderheid van drie reeds instemt, kan nog een ja-stem geen verlies veroorzaken.

Choices.more\_dual Choices.lean 25

Omgekeerd alle drie stemmen en de meerderheid resultaat omgekeerd ook.

Choices.table\_result Choices.lean 33

Op dezelfde driepersoons vierkanttafel wint degene die eerst de rijmajoriteit heeft en verliest degene die eerst de kolommajoriteit heeft.

Choices.without\_exchange Choices.lean 36

De meerderheid bij drie stemmen voldoet aan de eerste twee regels. Zonder de rij- en kolomregel hoeft één persoon de uitkomst niet te bepalen.

Choices.without\_dual Choices.lean 46

Laat één ja-stem volstaan. Meer ja-stemmen kunnen geen kwaad en rijen en kolommen zijn het eens, maar het omkeren van alle stemmen kan het resultaat ongewijzigd houden. Geen enkele kiezer hoeft dat te beslissen.

Choices.without\_mono Choices.lean 62

Neem altijd het tegenovergestelde van een bepaalde stem. Dit respecteert de omkering en de volgorde van het tellen, maar meer ja-stemmen kunnen pijn doen. De regel kopieert niemands stem.

Choices.common Choices.lean 82

Stel dat succes voor iedereen samen de drie regels volgt en geen enkele individuele begunstigde twee gescheiden succesvolle teams heeft. Eén en dezelfde persoon beslist dan over het succes van elke begunstigde.

Choices. joint\_can\_hide\_backups Choices.lean 99

Zelfs wanneer het succes van iedereen samen afhangt van één persoon, kan een bepaalde begunstigde andere helpers hebben. Controleer "iedereen samen" en "iedereen afzonderlijk".

## 57

**Wie komen we op elk pad tegen?**

Een team slaagt als elke complete route ten minste één lid van het team ontmoet.

Cuts.increasing Cuts.lean 23

Zodra een team alle overdrachtsroutes heeft afgedekt, blijven alle routes afgedekt door mensen toe te voegen.

Cuts.presence Cuts.lean 28

Gezien een ontvanger en een bereikbare bron, kan iemand elke route alleen afdekken precies wanneer die persoon op elke route is.

Cuts.all\_or\_none Cuts.lean 40

Als een team faalt, moeten de overgebleven mensen slagen. Deze voorwaarde is gelijk aan het vereisen van elk paar routes om een persoon te delen.

Cuts.sole Cuts.lean 61

Iedereen behalve een bepaalde persoon faalt zelfs samen precies wanneer er een route is die geen andere boodschapper ontmoet.

Cuts.exact\_person Cuts.lean 76

Het succes van een team hangt alleen af van de vraag of een bepaalde persoon zich precies aansluit wanneer elke route die persoon ontmoet en ten minste één route alleen die persoon ontmoet.

Cuts.dual\_point Cuts.lean 89

In een netwerk met een wortel waar achterwaarts volgen altijd eindigt, slaagt precies één kant van elke divisie als en alleen als iemand op elke route is en de enige persoon is op ten minste één route.

Cuts.coincide Cuts.lean 103

Voor deze regels over het afdekken van routes, als precies één kant slaagt in elke divisie, alle drie stemmen voorwaarden al gelden.

Cuts.no\_second Cuts.lean 111

Als precies één kant in elke divisie slaagt, kunnen twee verschillende mensen niet alle routes alleen afleggen.

## 58

**In staat zijn en bereid zijn te helpen**

Er zijn twee manieren om een voucher te gebruiken. Geef eerst aan wat er gedaan kan worden en wat het kost. Vervolgens vergelijken de keuzes onder verschillende manieren van scoren.

Gift.singles Gift.lean 23

Als namen geen verschil maken voor de score, moeten twee uitkomsten die slechts één persoon ten goede komen, gelijke scores hebben.

Gift.strict\_iff Gift.lean 31

Stel dat alle alleenstaande ontvangers gelijk tellen en dat het helpen van één persoon het resultaat altijd verbetert. Een alternatief is beter dan één persoon te helpen wanneer het ten minste twee mensen helpt.

Gift.capacity Gift.lean 57

Volgens de stemregels, als elke persoon geen onafhankelijk back-up team heeft, kan precies één deelnemer succes brengen voor iedereen alleen en is nodig voor elk succesvol team.

Gift.outcome Gift.lean 74

Als de belangrijkste deelnemer kan profiteren van iedereen alleen en kiest om hun eigen aandeel opgeven, precies de andere mensen profiteren.

Gift.offered Gift.lean 78

Onder deze veronderstellingen over bekwaamheid en scoren, is er een unieke sleutelpersoon die hun voordeel kan overdragen aan anderen. Het resultaat wordt strikt verbeterd wanneer ten minste twee anderen er baat bij hebben.

Gift.still\_more Gift.lean 90

Het geven van extra punten aan een bepaalde persoon kan nog steeds de regel behouden dat het houden van alle huidige ontvangers en het toevoegen van een extra punt het resultaat verbetert.

Gift.reversal Gift.lean 101

Voor dezelfde twee toepassingen van de voucher kan het geven van extra gewicht alleen aan zichzelf de voorkeur omkeren terwijl elke extra ontvanger nog steeds gewaardeerd wordt.

Roster.sample Roster.lean 10

Met genoeg verschillende objecten op een lijst, kunnen we elk van een gegeven aantal labels matchen met een ander object.

Roster.expand Roster.lean 25

Als we elke persoon in A kunnen matchen met een andere persoon in B, dan heeft B ruimte voor minstens evenveel mensen als A.

Roster.capacity\_of Roster.lean 29

Als iedereen past in een eindige set van afzonderlijke stoelen, is er een exacte telling. We kunnen zo veel mensen opnoemen en niet meer.

Roster.finite\_score Roster.lean 41

Voor elke eindige populatie is er een manier van scoren die namen en beloningen negeert om nog één persoon te helpen terwijl alle eerdere ontvangers behouden blijven.

Roster.test\_case Roster.lean 81

Geef drie mensen dezelfde opties voor het inwisselen van een voucher. Twee manieren om een extra ontvanger te waarderen kunnen het nog steeds oneens zijn over het opgeven van de voucher.

## 59

**De timing van een bericht en de levensduur van de afzender**

Twee proeven hebben identieke eerdere input en verschillende latere antwoorden. Op de onvermijdelijke post moet de persoon persoonlijk spreken terwijl hij nog leeft.

History.view\_iff History.lean 54

Twee records komen overeen tot een tijdstip waarop ze overeenkomen op elk moment op of vóór dat tijdstip.

History.causal History.lean 62

Indien de ingangen tot aan elke tijd de resultaten tot aan die tijd bepalen, bepaalt de gehele ingangsgeschiedenis het gehele resultaat.

History.lost\_signal History.lean 68

Op een post die gereserveerd is voor een levend persoon die persoonlijk spreekt, gaat er geen bericht uit op het moment dat die persoon dood is.

History.silent History.lean 74

Stel dat de eerdere records overeenkomen, de persoon blijft dood gedurende het latere interval en niemand kan een bericht sturen in hun plaats. De dossiers bij de post komen nog steeds overeen in beide proeven.

History.living\_window History.lean 85

Als eerdere antwoorden overeenkomen, maar nieuwe antwoorden verschillen, en het verschil moet door een post gaan waar alleen een levend persoon persoonlijk kan spreken, was die persoon minstens één moment in het tussentijdse leven.

History.actual\_again History.lean 94

Koppel een bevestigde dood aan een later moment, wanneer dezelfde persoon nog leeft. Dit geeft de volgorde van het opnieuw leven na de dood.

History.same\_bearer History.lean 101

Onder de volledige netwerkomstandigheden, stel dat dezelfde onvermijdelijke persoon echt is overleden. Een nieuw antwoord dat voldoet aan de voorwaarden voor persoonlijke toespraak impliceert dat de persoon binnen het gegeven interval weer in leven was.

History.next\_slot History.lean 110

Als het tijdsbestek tot het volgende interval wordt verkleind, vindt de betrokken activiteit plaats in dat interval.

History.fresh\_origin History.lean 117

In een netwerk waar stroomafwaartse punten niet zonder oorzaak kunnen veranderen of de toekomst kunnen zien, moet een verschil in nieuwe antwoorden een nieuw verschil bij de bron weerspiegelen.

## 60

**Testing van vooraf opgenomen en live antwoorden**

Een terminal is verbonden met slechts één relaispaal. Het veranderen van de bedrading kan de uitgang onveranderd laten, dus records alleen kunnen ons leiden tot het identificeren van de verkeerde persoon als onvermijdelijk.

Relay.src Relay.lean 34

Met de bedrading in het relay-experiment leidt elk punt terug naar dezelfde bron die niet afhankelijk is van een ander punt.

Relay.graph Relay.lean 43

Deze bedrading voldoet aan de drie voorwaarden. Door de uiteinden achteruit te trekken, kunnen de takken weer bij elkaar komen en is het hele diagram verbonden.

Relay.gate Relay.lean 52

De met de terminal verbonden boodschapper bevindt zich op elke volledige route.

Relay.short Relay.lean 63

Voor elke terminal kunnen we een volledige route geven met slechts drie punten, de terminal, de persoon die ermee verbonden is en de bron.

Relay.unique\_gate Relay.lean 69

Volg de kortste weg. Geen andere boodschapper dan degene die verbonden is met de terminal kan op elke route zijn.

Relay.first Relay.lean 77

Deze boodschapper is de gemeenschappelijke boodschapper die het dichtst bij de bron staat.

Relay.signal Relay.lean 91

Stuur een signaal op het gekozen tijdstip en het signaalrecord maakt onderscheid tussen de twee ingevulde waarden.

Relay.echo Relay.lean 96

Als ontvangst niet voorafgaand kan gaan aan verzending en twee verzendlogs tot een bepaald tijdstip overeenkomen, kan vertraagde levering geen eerder verschil veroorzaken.

Relay.causalPast Relay.lean 106

Wanneer een bericht wordt verzonden bij of voor ontvangst, gebruikt dit relay-experiment geen input voordat deze bestaat.

Relay.laws Relay.lean 117

Indien de verzending voorafgaat aan de ontvangst of zij tegelijkertijd plaatsvinden, voldoet het relay-experiment aan alle hier vermelde netwerkomstandigheden.

## 61

**Hoe beïnvloedt het tijdsverschil ons oordeel?**

Gebruik interval 0 voor het leven voor de dood en interval 1 voor de dood. Vergelijk verklaringen van een bericht dat alleen in interval 2 is ontvangen.

Relay.original Relay.lean 128

De bron in het experiment is in elk geval aanwezig en het record onderscheidt alle gevallen.

Relay.channel Relay.lean 131

De onvermijdelijke post neemt een ander punt in dan de bron en geeft voldoende informatie om elk geval te onderscheiden.

Relay.chosen\_iff Relay.lean 135

Een persoon is de eerste onvermijdelijke tussenpersoon die we zoeken als en alleen als de verbinding daadwerkelijk via die persoon gaat.

Relay.timing Relay.lean 141

In dit experiment vereist een nieuw antwoord het versturen na de oorspronkelijke cutoff en de ontvangst binnen de nieuwe deadline. Deze voorwaarden zijn ook voldoende.

Relay.involved Relay.lean 170

Elke menselijke post geeft zijn output op hetzelfde moment. Het vereisen dat alleen de levenden spreken, is dan ook gelijk aan het vereisen dat al deze mensen in leven zijn wanneer zij zenden.

Cases.died Cases.lean 26

Op beide kalenders was de persoon die we gekozen hadden eerder levend en op de eerste dag dood.

Cases.recovered Cases.lean 30

Op deze kalenders bepaalt de schakelaar voor een latere terugkeer naar het leven precies of de gekozen persoon weer leeft.

Cases.still Cases.lean 39

Op de kalender zonder terugkeer naar het leven, blijft die persoon dood vanaf de eerste dag.

Cases.old Cases.lean 57

Een opname die van tevoren wordt gemaakt, stelt de persoon in staat om later weer te leven of voor eeuwig dood te blijven. Beide gevallen passen bij het experiment.

Cases.newTrial Cases.lean 62

Het alternatief waarin de persoon opnieuw leeft en op dat moment een nieuw antwoord geeft, voldoet ook aan alle voorwaarden.

Cases.late\_but\_old Cases.lean 67

Wanneer er geen vertraging is bij het afleveren van de eerdere inschrijving, is het een nieuw antwoord in de zin van identieke eerdere inschriften gevolgd door verschillende antwoorden.

## 62

**Hoe werkt een vooraf gekozen script?**

Stuur een nummer bij het begin. Een automatisch systeem gebruikt het om een antwoord te kiezen. Deze constructie staat elke opzoektabel toe en laat de haalbaarheid ervan in de echte wereld open.

Archive.coding Archive.lean 38

Zet een gemeenschappelijk formaat marker op elk openbaar record en we kunnen nog steeds vertellen welke originele inhoud hetzelfde was.

Archive.key\_read Archive.lean 42

Geef elke proef een eigen nummer. Het eenmaal lezen onderscheidt de proeven.

Archive.read Archive.lean 47

Als de openbare records om te beginnen onderscheiden waren, houdt het toepassen van hetzelfde publicatieformaat ze onderscheiden.

Archive.key\_iff Archive.lean 51

In deze constructie kunnen twee verschillende proeven identieke geschiedenissen hebben bij de bron of de sleutelpost voordat het nummer wordt verzonden.

Archive.causal\_iff Archive.lean 67

We kunnen alle gegevens tijdig publiceren zonder gebruik te maken van toekomstige informatie vroegtijdig, precies wanneer verschillende proeven identieke resultaten hebben voordat het aantal aankomt.

Archive.laws Archive.lean 89

Wanneer de proeven duidelijke gegevens hebben en er geen verschillen zijn voordat het aantal aankomt, voldoet ons systeem aan alle vereisten voor het netwerk.

Archive.role Archive.lean 99

Het vooraf geregelde systeem heeft nog steeds een geldige gemeenschappelijke bron en een onvermijdelijke post die alle onderscheidende informatie doorgeeft.

Archive.active Archive.lean 105

Zolang iedereen nog leeft wanneer het nummer wordt overhandigd, respecteert latere automatische publicatie de regel dat mensen alleen persoonlijk spreken als ze nog leven.

Archive.fresh\_iff Archive.lean 112

Met de juiste tijdsvolgorde verschijnt een nieuw verschil precies wanneer het nummer na de oorspronkelijke afsluitingsdatum wordt uitgegeven en de openbare verslagen verschillen per nieuwe deadline.

## 63

**Hoe lang hebben we een openbaar dossier nodig?**

Zonder een onafhankelijke limiet op wanneer het script is gekozen, kunnen we elke publieke boodschap precies hetzelfde houden en nog steeds tegenovergestelde resultaten geven voor het leven.

Archive.recordable Archive.lean 147

Stel dat elk proces een duidelijk openbaar dossier heeft. Als we nummers toewijzen aan het begin, kunnen we die exacte gegevens leveren of de persoon later weer tot leven komt of niet.

Archive.no\_public\_test Archive.lean 155

Laat het script van tevoren worden gekozen en zelfs een openbaar verslag van elke lengte kan passen in twee tegengestelde levenskalenders. Beiden slagen de netwerkcontroles.

Archive.compatible\_live Archive.lean 163

Sommige verslagen die pas later verschillen, kunnen ook afkomstig zijn van iemand die weer tot leven is gekomen en ter plekke antwoorden geeft. Deze beantwoorden aan de voorwaarden voor een werkelijk nieuw antwoord.

Archive.remove\_duplicates Archive.lean 171

Identieke openbare dossiers behandelen als één enkele output. Elke originele proef kan nog steeds zijn volledige record herstellen.

Archive.nobody Archive.lean 184

In één verhaal over twee mensen, sterft de ene en blijft dood terwijl de andere blijft leven. Niemand leeft weer na de dood.

Archive.stronger\_target Archive.lean 194

Als wij voorafgaande afspraken toestaan, kan zelfs een verslag dat een bepaalde persoonlijke weg volgt, geen sterkere bewering garanderen dat iemand na de dood weer moet leven.

Archive.existence\_only Archive.lean 202

Als een claim vereist dat ten minste één persoon na de dood weer leeft, kan het loutere bestaan van iets het niet vaststellen over elk niet-leeg domein en elke kalender van het leven.

Archive.both\_signs Archive.lean 209

In hetzelfde niet-lege domein kunnen wij ervoor zorgen dat iemand na de dood weer leeft of dat niemand dat doet.

Archive.all\_logs Archive.lean 217

Als we vooraf keuze van een script en onbeperkte zoektabellen toestaan, staat elke set openbare gegevens tegengestelde uitkomsten voor het leven toe. Dit geldt ook voor herhaalde records.

## 64

**Wat kan dezelfde boodschap uitsluiten?**

Het vaststellen van het openbaar dossier verschilt van het vaststellen van de volledige dossiers op elk punt. Zelfs het laatste kan het latere leven onzeker maken.

Cases.fresh Cases.lean 70

Het voorbeeld van een antwoord ter plaatse voldoet aan het vereiste van identieke eerdere gegevens en verschillende nieuwe antwoorden op dag twee.

Cases.same\_visible\_history Cases.lean 73

Een eerdere opname en een antwoord ter plaatse kunnen dezelfde bedrading gebruiken en identieke opnames geven op elke openbare terminal op elk moment.

Cases.output\_is\_sensitive Cases.lean 79

Zelfs antwoorden die twee verschillende ingangen nauwkeurig weergeven, kunnen van tevoren zijn opgetekend.

Cases.both Cases.lean 86

Fix de namen, de routes en alle berichten in het netwerk. We hebben nog steeds een kalender waarin de persoon weer leeft en een waarin de persoon dat nooit doet.

Cases.even\_identified Cases.lean 94

Zelfs als dezelfde persoon de rollen van bron en boodschapper vervult, laat de eerdere opname nog steeds beide uitkomsten voor het leven toe.

Cases.strong\_independence Cases.lean 100

Al deze structurele omstandigheden, samen met een bevestigde dood, garanderen noch een latere terugkeer naar het leven, noch een voortdurende afwezigheid van leven.

Cases.stronger Cases.lean 108

Als een sterkere bewering vereist dat de gekozen persoon na de dood weer leeft, kunnen de voorwaarden die deze experimenten delen die sterkere bewering ook niet garanderen.

Cases.from\_existence Cases.lean 113

In dit model kan het blote feit van een niet-leeg domein zeker geen beweringen vaststellen die zelfs de sterkere experimentele omstandigheden niet kunnen vaststellen.

Cases.next\_life Cases.lean 120

Stel dat alleen deze persoon persoonlijk op de post kan spreken, de persoon is op de eerste dag overleden en een echt nieuw antwoord verschijnt op de tweede dag. De persoon leeft nog op dag twee.

## 65

**Op welke dag wordt de persoon voor het eerst weer levend?**

Test een geautomatiseerd antwoord, waarbij één persoon twee rollen vervult en dezelfde gegevens onder verschillende bedrading afzonderlijk worden gebruikt. De datum heeft nog bewijs voor beide grenzen nodig.

Cases.realized Cases.lean 128

We kunnen een concreet wiskundig voorbeeld schrijven van het voorwaardelijke argument hierboven. De aannames passen bij elkaar.

Cases.machine Cases.lean 131

Laat een machine antwoorden nadat de persoon is overleden en zelfs een echt nieuw antwoord geeft later geen garantie dat de persoon weer levend was.

Cases.no\_identification Cases.lean 139

Bewaar het volledige experiment, de dood en het latere nieuwe antwoord. Eén persoon kan zowel de bron als de post invullen, of twee mensen kunnen ze afzonderlijk invullen.

Cases. same\_records\_different\_gate Cases.lean 148

Houd de berichten op elk punt en verander alleen de bedrading. Een ander persoon kan degene worden door wie elke route moet passeren.

Calendar.unique\_time Calendar.lean 19

Na één dood kunnen twee verschillende datums niet allebei de eerste dag van het leven zijn.

Calendar.interval Calendar.lean 22

Om een eerste terugkeer op een bepaalde dag vast te stellen, sluit je leven in de tussentijd uit en bevestig je leven op die dag. Samen zijn deze ook voldoende.

Calendar.third\_iff Calendar.lean 34

Tel de sterfdag als de eerste dag. Een eerste terugkeer op dag drie betekent precies dat de persoon op dag twee nog dood is en op dag drie nog leeft.

Calendar.date Calendar.lean 48

Als de persoon is overleden op elke eerdere dag in het interval en een nieuw antwoord dat die persoon vereist wordt geverifieerd op de deadline, kunnen we de eerste dag terug tot leven identificeren.

Calendar.inclusive Calendar.lean 56

Combineer dood, voortdurende afwezigheid van leven op dag twee, een nieuw antwoord op dag drie en de regel die een persoonlijk antwoord vereist in één netwerk. We krijgen een eerste terugkeer op dag drie en een tijd van leven na de dood.

## 66

**Hoe nauwkeurig kan een nieuw antwoord de dag bepalen?**

Houd de antwoorden vast en verander alleen de kalender van het leven. Zoek de vermeldingen die moeten zeggen "levend" en die die leeg mogen blijven.

Calendar.dies Calendar.lean 73

Welke terugkeerdatum we ook kiezen voor deze kalender, dag één voldoet aan de definitie van dood zijn.

Calendar.when Calendar.lean 76

Op een kalender waar het leven hervat en voortduurt vanaf een bepaalde dag, is dat echt de eerste dag terug naar het leven.

Calendar.test\_at Calendar.lean 84

Als de persoon terugkeert op het moment van verzenden en zendt op het moment van ontvangst, kunnen dood, persoonlijke spraak en overdracht allemaal voldoen aan de voorwaarden in dit soort experimenten.

Calendar.any\_time Calendar.lean 91

Houd het nieuwe antwoord en alle verzendende gegevens vast. De eerste terugkeer naar het leven kan vallen op elke dag na dag één tot en met de dag van de repliek.

Calendar.fixed\_data Calendar.lean 98

Hetzelfde antwoord op dag drie past zowel bij een retour op dag twee als bij een eerste retour op dag drie.

Calendar.actual\_third Calendar.lean 106

Een concreet voorbeeld is de dood op dag één, geen leven op dag twee, een nieuw antwoord op dag drie en een eerste terugkeer op die dag. Deze voorwaarden kunnen samen blijven bestaan.

Coverage.sound Coverage.lean 26

Een mens kan alleen spreken als hij leeft vereist precies dat elk moment van persoonlijke spraak wordt gerekend tot de momenten van het leven.

Coverage.range Coverage.lean 31

Gezien de tijden waarvan bekend is dat ze leven en het bereik van het mogelijke leven, liggen de toegestane kalenders precies tussen die grenzen en omvatten ze elke dag van persoonlijke spraak.

Coverage.extremes Coverage.lean 38

Wanneer de voorwaarden een oplossing hebben, geven zowel de kleinste als de grootste mogelijke sets van dagen in leven geldige kalenders.

Coverage.complete Coverage.lean 47

Hoe veel datums wij ook noemen, om te controleren of de vereiste staten zich houden aan elke toegestane kalender hoeven wij slechts de twee extreme kalenders te controleren.

## 67

**Hoe ver kunnen we het record van activiteit uitbreiden?**

Vergelijk vragen over elk interval met vragen vele malen of zelfs oneindig veel malen.

Coverage.forced Coverage.lean 57

Met geen andere wetten over het leven, is een dag gegarandeerd een dag van het leven precies wanneer het bestaande record of bevestigde persoonlijke toespraak het vereist.

Coverage.excluded Coverage.lean 61

Wanneer de beperkingen bij elkaar passen, moet de persoon op een bepaalde dag precies dood zijn wanneer het toegestane levensbereik het uitsluit.

Coverage.after\_iff Coverage.lean 65

Om ten minste één keer na een bepaalde dag leven te garanderen, moet een verslag of persoonlijke toespraak ten minste één latere dag dwingen een dag van leven te zijn.

Coverage.finite\_limit Coverage.lean 74

Als onafhankelijke garanties en persoonlijke berichten op een eindige datum stoppen, kunnen we altijd een latere dag zonder leven toevoegen. Het voortbestaan van het eeuwige leven blijft onbewezen.

Sequence.earlier Sequence.lean 15

Als de eerdere verslagen van twee rechtszaken overal overeenkomen, kunnen we de grens eerder verleggen en het latere verschil in antwoorden blijft bestaan.

Sequence.forever Sequence.lean 21

De dood, de voortdurende afwezigheid van leven de volgende dag, een vereiste persoonlijke rol en werkelijk nieuwe antwoorden elke dag vanaf dag drie volstaan om dagelijks leven vanaf dag drie vast te stellen.

Sequence.past Sequence.lean 46

Een systeem dat op een bepaald moment in elke proef slechts één signaal uitzendt, kan volledig werken op basis van informatie die op dat moment al beschikbaar is.

Sequence.laws Sequence.lean 53

Als alle proeven verschillende signaaltijden hebben, voldoet deze regeling met één enkel signaal aan de netwerkvoorwaarden.

Sequence.base Sequence.lean 67

Zelfs met één signaal per proef, kunnen we een gemeenschappelijke bron hebben en een onvermijdelijke post die alle informatie doorgeeft.

## 68

**Een voortdurende stroom van antwoorden en een voortdurend leven**

Elke dag testen vanaf dag drie geeft de sterkste garantie over tijd. Om de persoon te identificeren, hebben we nog twee overlappende vergunningen nodig.

Sequence.voice Sequence.lean 74

Deze proeven voldoen aan de persoonlijke spraakregel als en alleen als elke spreker leeft op elk moment dat die persoon zou kunnen spreken.

Sequence.ask Sequence.lean 84

Vergelijk een proef met een eerder signaal met een met een later signaal. We kunnen een nieuw verschil detecteren als het eerdere signaal uitgaat.

Sequence.repeated Sequence.lean 100

Regel de proeven zodanig dat vanaf dag drie elke dag een signaal mogelijk is. Dan kunnen we elke dag nieuwe antwoorden testen.

Sequence.achieved Sequence.lean 106

Wij geven een concreet voorbeeld dat aan alle netwerkvoorwaarden voldoet met dood op dag één, geen leven op dag twee en een test voor nieuwe antwoorden elke dag vanaf dag drie.

Sequence.intermittence Sequence.lean 120

Zelfs oneindig veel geldige nieuwe antwoorden op dag drie, vijf, zeven enzovoort laten ruimte voor een dag zonder leven ertussen.

Identification.utterance Identification.lean 20

Wanneer de proeven slechts met één interval verschillen en identieke eerdere verslagen plaats maken voor verschillende nieuwe antwoorden, stuurt de onvermijdelijke post daadwerkelijk iets in dat interval in ten minste één proef.

Identification. earlier\_source Identification.lean 38

In dit deterministische netwerk is het controleren of eerdere records overal in het netwerk overeenkomen, gelijk aan het controleren van alleen de eerdere records bij de gemeenschappelijke bron.

Identification.listed Identification.lean 46

Indien alleen personen die op de lijst staan, berichten mogen verzenden, moet de persoon die op de onvermijdelijke post in het interval van het nieuwe antwoord staat, op de lijst staan.

Identification.identify Identification.lean 54

Twee intervallen geven nieuwe antwoorden. Als dezelfde persoon de hele tijd dezelfde functie bekleedt en er maar één kandidaat op beide lijsten staat, kunnen we die persoon identificeren.

## 69

**Hoe kunnen twee testen B identificeren?**

Na het algemene argument voor het identificeren van een persoon, controleer drie vaste kandidaten één voor één. Een lijst vertelt ons wie in aanmerking komt. We moeten nog vaststellen wie heeft gehandeld.

Identification.named\_date Identification.lean 63

Gebruik het netwerk en de twee antwoorden om de gemeenschappelijke post en de persoon die deze bekleedt, te identificeren. Voeg bevestigde dood toe, geen leven op dag twee en de persoonlijke spraakregel om een eerste terugkeer op dag drie vast te stellen.

Identification. named\_series Identification.lean 81

Ook is een test voor nieuwe antwoorden vereist in elk interval vanaf dag drie. Dan volgt voortgezet leven voor dezelfde persoon die door de twee lijsten wordt geïdentificeerd.

Lists.overlap Lists.lean 38

Alleen B kan op de lijsten van in aanmerking komende personen in beide intervallen staan.

Lists.not\_single Lists.lean 41

Elke lijst heeft twee verschillende in aanmerking komende personen. Geen van beide lijsten alleen identificeert één unieke kandidaat.

Lists.past Lists.lean 46

Het driepersoons-experiment gebruikt nooit informatie die pas later aankomt.

Lists.laws Lists.lean 56

Dit specifieke bedradingsschema voor drie mensen voldoet aan alle voorwaarden voor transmissie.

Lists.pin Lists.lean 69

In dit apparaat, wanneer een menselijke post een signaal stuurt, identificeert de bedrading de B-post en de tijd die aan die proef is toegewezen.

Lists.access Lists.lean 79

Elke persoonlijke output van het apparaat voldoet op het tijdstip waarop het zich voordoet aan de subsidiabiliteitsvereisten.

Lists.personal Lists.lean 84

Met B de leiding overal, elke menselijke output van het apparaat gebeurt terwijl de verantwoordelijke persoon leeft.

Lists.before Lists.lean 89

In het voorbeeld was B eerder levend, op dag één dood en nog steeds dood op dag twee.

## 70

**Om de beurt nemen als tegenvoorbeeld van de eerdere definitie van tijd**

Controleer eerst het voorbeeld van drie personen en vergelijk dan de levenskalender met het vorige boek. De vergelijking impliceert de eerdere interpretaties afzonderlijk.

Lists.repeated Lists.lean 92

In elk interval vanaf de derde dag vinden wij twee rechtszaken met identieke geschiedenissen tot op dat punt en verschillende antwoorden daarna.

Lists.realized Lists.lean 110

In het voorbeeld dat we hebben opgebouwd, vinden we een unieke eerste onvermijdelijke post en identificeren we B als de houder ervan. We stellen vast dat B op dag drie weer tot leven komt en op dag vier blijft leven.

Lists.continued Lists.lean 116

Hetzelfde experiment met drie personen voldoet ook aan de voorwaarden om de test elke dag voort te zetten. Hiermee wordt het voortbestaan van het leven vanaf de derde dag bevestigd.

Lists.relay Lists.lean 124

Laat A en C om de beurt. Een levende, geautoriseerde persoon stuurt nog steeds elk bericht, terwijl B dood kan blijven.

Comparison.exact17 Comparison.lean 28

Volgens de lezing die in het vorige boek werd aangenomen, is punt 17 gelijk aan een eerste terugkeer naar het leven volgens de menselijke natuur op dag drie.

Comparison.transport17 Comparison.lean 36

Zodra we de persoon en de dag van overlijden uitdrukkelijk matchen, impliceren item 17 in het vorige boek en de eerste terugkeer op dag drie in de nieuwe kalender elkaar.

Comparison.pattern17 Comparison.lean 41

Het vorige boek vereist al dat het leven doorgaat. Als punt 17 geldt, is de toestand van elke dag na de dood geregeld.

Comparison.projection Comparison.lean 56

Vergelijk de kalender van het leven met de dag van de dood. Elke kalender die past bij punt 17 kan ook een voorbeeld uit het vorige boek passen waar alle 31 punten passen. Dit resultaat betreft alleen die kolom.

Comparison.instantiates Comparison.lean 68

Het voorbeeld met voortgezet leven vanaf dag drie komt overeen met de tijdkolom van een model in het vorige boek dat voldoet aan alle 31 items.

## 71

**Vergeleken met post 17 van het vorige deel**

Controleer alleen de kalender van het leven vanaf de dag van de dood. We moeten nog steeds de andere voorwaarden van het vorige boek afzonderlijk verstrekken.

Comparison.never Comparison.lean 73

De kalender zonder terugkeer naar het leven past niet bij punt 17 in het vorige boek.

Comparison.old\_independent Comparison.lean 77

Hetzelfde opgenomen bericht en persoon kunnen in twee kalenders passen. Eén komt overeen met de tijdscolumn van het volledige eerdere voorbeeld. De andere faalt zelfs punt 17.

Comparison. fresh\_independent Comparison.lean 87

Zelfs wanneer een nieuw antwoord en een werkelijke terugkeer naar het leven na de dood worden vastgesteld, kan de eerste datum verschillen. De ene kalender voldoet aan de eerdere tijdsvoorwaarden en de andere niet.

Comparison.alternative Comparison.lean 102

Zodra we de persoon en tijd matchen, bevestigen we de afwezigheid van leven op dag twee en een nieuw persoonlijk antwoord op dag drie. Punt 17 volgt dan onder de eerdere lezing.

Comparison.nonvacuous Comparison.lean 111

Een geldige set van gegevens voldoet echt aan die extra eisen samen. De conclusie geldt zonder enige tegenstrijdigheid tussen de voorwaarden.

Comparison.complete\_time Comparison.lean 121

Met nieuwe antwoorden elke dag en de andere vereisten op zijn plaats, kan de kalender een compleet ouder model passen. Het vorige voorbeeld is nog steeds van toepassing op de andere kolommen.

Comparison.gaps\_matter Comparison.lean 132

Zelfs bij een eerste terugzending op dag drie is de kalender met hiaten tussen afwisselende dagen van antwoorden niet aan de eerdere eis van continuïteit. Het kan niet passen in de volledige lezing van punt 17.

Comparison.read\_day Comparison.lean 143

Kies een willekeurige startdatum en persoon. Met een echte match tussen de kalenders, kunnen we de claim over de eerste terugkeer controleren.

## 72

**Terug naar de veronderstelling dat er iets bestaat**

In elk niet-leeg domein kunnen we twee tegengestelde levenskalenders invullen als de andere wiskundige voorwaarden de kalender vrijlaten.

Comparison.named\_route Comparison.lean 150

We laten open welke rol bepalend is. Uit het netwerk, de twee kwalificatielijsten en de nieuwe reactie leiden we af wie de taak op zich neemt en dat het eerste herstel op de derde dag plaatsvindt. Het identificeren van deze persoon met de persoon in het vorige deel vergt een apart argument.

Comparison.three\_people Comparison.lean 161

Het voorbeeld met drie personen geeft een kalender die overeenstemt met punt 17 in het vorige deel. De data komen overeen. We moeten nog vaststellen of de persoon in het experiment de historische Jezus is.

Comparison.no\_name\_rescues Comparison.lean 171

In een voorbeeld waarin niemand na de dood weer leeft, kan zelfs de vrije keuze van namen en data achteraf niet overeenkomen met punt 17.

Comparison.necessary\_part Comparison.lean 186

Als de kalender van het leven en de dood van een persoon past in een volledig model van het vorige deel, past deze ook in punt 17 van dat model.

Comparison.arbitrary\_name Comparison.lean 197

Kies een kandidaat. We kunnen twee kalenders overeen laten komen tot dag twee. Vervolgens komt de ene overeen met de tijdkolom van het volledige eerdere voorbeeld en de andere mist voor iedereen punt 17.

Comparison.free\_background Comparison.lean 216

Elke extra achtergrond met een niet-leeg voorbeeld dat de kalender van het leven vrij laat, staat deze twee tegengestelde voltooiingen nog steeds toe.

Comparison. from\_bare\_existence Comparison.lean 224

Een niet-leeg domein alleen garandeert noch dat iemand sterft en terugkeert zoals punt 17 vereist noch sluit een kalender uit die volledig past bij het vorige voorbeeld.

Pagina’s · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[De innerlijke structuur van het bestaan](book-3-1.md#1)

[Leesgids](README.md) · [Samen lezen (5)](lessons.md) · [Bijbelse passages (66)](scripture.md) · [Bijbelvragen (265)](questions.md) · [Aannames (144)](premises.md) · [Conclusies (49)](claims.md)
