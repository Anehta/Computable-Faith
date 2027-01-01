# Credo · 2 · Från existens till Kristus? · 41–72

[Läsguide](README.md) · [Läs tillsammans (5)](lessons.md) · [Bibelställen (66)](scripture.md) · [Bibelfrågor (265)](questions.md) · [Antaganden (144)](premises.md) · [Slutsatser (49)](claims.md)

Svenska · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Språkindex](../../LANGUAGES.md)

> Texten innehåller maskinöversättningar och kan ha fel. Jämför texten med originalet innan du delar den eller använder den i undervisning. EN markerar avsnitt på engelska.

Sidnumren följer originalet. Se originalet för figurer, formler och experiment.

Sidor · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Hur säger vi ”minst så här många”?**

Först se till att vi kan räkna det nödvändiga antalet objekt. Kombinera sedan de mindre frågorna till en tabell med svar efter nummer.

Equality.fill\_depth Spectrum.lean 43

Om man efter varandra frågar efter mer distinkta objekt läggs samma antal inbäddade kvantifierare till.

Equality.makes\_space Spectrum.lean 50

När vi väl har hittat ett visst antal olika föremål kan ingen kortare lista innehålla dem alla.

Equality.fill\_correct Spectrum.lean 64

Med några olika föremål i handen kan vi hitta det nödvändiga antalet färska precis när den totala kapaciteten räcker.

Equality.atLeast\_correct Spectrum.lean 85

Den mening vi skrev för "åtminstone så många" uttrycker verkligen en nedre gräns på räkningen.

Equality.capacity Spectrum.lean 88

Ett rum med ett fast antal platser kan rymma en grupp exakt när människorna inte är fler än platserna.

Equality.sharp Spectrum.lean 98

För att testa om det finns åtminstone ett till objekt ger ett fel svar om man stannar en kort. I allmänhet kan vi inte sänka gränsen på kontrollen.

Equality.word\_ok Spectrum.lean 109

Att skriva ett program som säger ja eller nej som en logisk mening bevarar svaret.

Equality.yes\_branch Spectrum.lean 112

När villkoret gäller behöver vi bara det första av de två svaren.

Equality.no\_branch Spectrum.lean 117

När villkoret misslyckas behöver vi bara det andra svaret.

## 42

**Vilka frågor är bortom själva språket?**

Vi använder bara första ordningens logik, jämlikhet och variabler utan vidare mening. Att lägga till namn, färger eller relationer kräver en ny studie.

Equality.profile\_correct Spectrum.lean 126

Förvandla svaren för varje räkning till en sekvens av frågor. Använd det slutliga svaret igen för varje räkning som överskrider den valda gränsen.

Equality.profile\_depth Spectrum.lean 140

Frågorna om antal stannar inom den utvalda gränsen för häckning.

Equality.sizes\_only Spectrum.lean 153

I ett språk med bara jämlikhet kan varje mening utan öppna variabler ersättas med en kombination av trösklar på räkningen. Detta fungerar i ändliga och oändliga domäner.

Equality.spectra Spectrum.lean 165

Ange sanningsvärdena för varje storlek med början vid noll. Satser som bara använder jämlikhet uttrycker exakt de listor som så småningom slutar förändras.

Equality.formula\_fixed Spectrum.lean 189

Med bara ett ställe kvar för att identifiera ett föremål och inga extra namn eller släktingar, omnämner allt bevarar domen.

Equality. formulas\_cannot\_name Spectrum.lean 193

Om en formel av detta slag väljer exakt ett objekt, kan det inte ha funnits två olika objekt från början.

Equality.no\_parity Spectrum.lean 197

Ingen enskild mening som bara använder likhet kan testa om storleken är jämn för varje positiv ändlig storlek.

Equality.nat\_room Spectrum.lean 205

Oavsett hur många platser vi anger, finns det tillräckligt många olika naturliga tal för att fylla dem.

Equality.no\_finiteness Spectrum.lean 209

Varje mening som bara använder likhet som gäller i varje ändligt icke-tomt område gäller också i det oändliga området för alla naturliga tal.

## 43

**Finns här och finns överallt**

Nödvändigheten är alltid relaterad till de möjligheter vi medger. Att hitta något här ger oss ingen rätt att anta att varje fall är icke-tom.

Possibility.unavoidable Possibility.lean 21

När varje sak måste komma med allt det behöver, är ett fall inte tomt exakt när den gemensamma källan är närvarande.

Possibility.necessary\_iff Possibility.lean 25

När alla beroenden respekteras, är den gemensamma källan närvarande i varje fall exakt när varje fall är icke-tom.

Possibility. one\_necessary\_source Possibility.lean 30

Kombinera de tre reglerna för en gemensam källa med två villkor på varje värld. Varje värld är icke-tom och innehåller allt som dess medlemmar behöver. Då finns en unik källa överallt.

Possibility. path\_characterization Possibility.lean 42

Varje lista som respekterar beroenden och inkluderar A måste inkludera B exakt när vi kan följa beroenden från A till B.

Possibility. robust\_necessity Possibility.lean 46

Bland alla icke-tomma listor som respekterar beroenden är den gemensamma källan ensam oumbärlig för varje lista.

Possibility. no\_modal\_shortcut Possibility.lean 59

Även med något här och en unik källa i diagrammet, tillåter en tom lista utesluter något som är närvarande överallt.

Possibility.shifting Possibility.lean 69

A och B växlar om. Någon är alltid närvarande, men ingen är närvarande varje gång.

Possibility. common\_by\_omission Possibility.lean 82

Antag att ingen lista är tom, vi kan kombinera frånvaron från två listor, och en lista är ändlig. Minst en person är aldrig frånvarande.

Possibility.endless\_loss Possibility.lean 106

Fortsätt att höja utgångspunkten i listan med heltal. Varje lista är icke-tom och vi kan fortsätta att begränsa den. Så småningom varje heltal faller ut.

Possibility. indistinguishable\_doubles Possibility.lean 114

Två personer kan alltid dyka upp tillsammans även när alla regler gäller. En ständig närvaro lämnar ensamhet öppen.

## 44

**Om människor är närvarande tillsammans, varför är deras antal fortfarande osäkert?**

Att begränsa listan så mycket som möjligt visar bara att alla som är kvar alltid är närvarande. Vi måste fortfarande fråga om två saker kan skiljas åt.

Presence.minimum Presence.lean 23

Om vi kan kombinera frånvaron och ha en ändlig lista, innehåller någon lista exakt de personer som alltid är närvarande.

Presence.iff\_minimum Presence.lean 49

Med en begränsad lista kan vi kombinera två olika uppsättningar av frånvaron exakt när en lista existerar som innehåller alla och bara de personer som alltid är närvarande.

Presence.unique\_pattern Presence.lean 55

Villkoren i förteckningarna säkerställer att minst en person alltid är närvarande. Alla sådana människor har ett gemensamt utseende.

Presence.unique\_bearer Presence.lean 61

Att kräva en lista som skiljer varje par av olika personer ger oss ytterligare garanti för att bara en person alltid är närvarande.

Presence.joint\_room Presence.lean 72

I exemplet där en person är valfri och alla andra alltid är närvarande, kan vi bevara frånvaron från två listor samtidigt.

Presence.necessary\_room Presence.lean 80

I det här exemplet är alla utom den valfria personen alltid närvarande.

Presence.mem\_enum Presence.lean 92

Den ändliga listan med siffror som vi genererar inkluderar verkligen alla siffror i det angivna området.

Presence.any\_size Presence.lean 103

Ett positivt heltal kan vara det exakta antalet personer som alltid är närvarande. Även om listorna varierar kan dessa personer ha samma utseende.

## 45

**Hur bildar individuella beroenden en väg?**

Här följer vi pilarna från resultat tillbaka till villkor. Att avsluta varje väg, återförena grenar och koppla samman diagrammet löser var och en ett annat problem.

Path.one Dependence.lean 20

Ett enda direkt beroende är redan en väg till beroende.

Path.append Dependence.lean 22

Om du kan nå A och sedan gå från A till B, leder det att du förenar de två vägarna till B.

Path.along Dependence.lean 27

En egenskap som bevaras längs varje kant bevaras hela vägen till den andra änden av en ändlig bana.

Ground.pinned Dependence.lean 56

Att spåra tillbaka från en punkt utan förutsättningar tar oss bara till själva punkten.

Ground.bound Dependence.lean 61

Om alla bakåtgående sökningar tar slut, kan vi komma från vilken punkt som helst till en utan ytterligare förutsättningar.

Ground.normal Dependence.lean 72

Om varje bakåtgående sökning slutar och varje gaffel kan återanslutas, når vi bara en slutlig utgångspunkt från en given plats.

Ground.transport Dependence.lean 90

Om varje bakåtgående sökning slutar och grenar kan återförenas, så leder två punkter som är kopplade när vi ignorerar pilriktningar tillbaka till samma slutliga utgångspunkt.

Ground.one\_source Dependence.lean 100

Ett icke-tomt nätverk, avslutande av varje bakåtgående sökning, grenar som kan återanslutas och ett sammanlänkat diagram tillsammans garanterar en unik gemensam källa.

Forks.without\_contact Forks.lean 11

Behåll avslutningen och regeln för gafflar men tillåt två isolerade punkter. Vi kan förlora den gemensamma källan.

Forks.without\_join Forks.lean 28

Behåll kopplingen och avslutningen men låt en sak bero på två orelaterade villkor. Återigen kan vi förlora den gemensamma källan.

## 46

**Utesluter det att ha en källa att spåra tillbaka för alltid?**

Att kunna nå samma plats i slutändan skiljer sig från att alla vägar har kommit till ett slut.

Ground.near\_forward Dependence.lean 106

Alla vägar vi kan följa längs pilarna förblir öppna efter att vi raderat riktningarna.

Ground.near\_backward Dependence.lean 111

Radera riktningarna och vi kan också följa en rutt längs pilarna i omvänd riktning.

Ground.conditions Dependence.lean 116

Med en gemensam källa finns det inga isolerade delar. Grenar av varje gaffel kan mötas vid källan.

Ground.exact Dependence.lean 122

I ett icke-tomt nätverk där varje bakåtgående sökning slutar, att ha en unik gemensam källa är likvärdigt med att vara ansluten med varje gaffel som kan återansluta.

Ground.unique\_primitive Dependence.lean 126

När vi har en gemensam källa utan förutsättningar, finns det ingen andra oberoende utgångspunkt i diagrammet.

Ground.rank Dependence.lean 129

Om en nivå som är markerad med ett naturligt tal minskar med varje steg tillbaka, måste sökningen avslutas.

Forks.without\_stop Forks.lean 51

Varje nummer är beroende av ett större. Diagrammet är sammankopplat och grenarna kan mötas, men vi når aldrig en utgångspunkt.

Forks. termination\_not\_required Forks.lean 76

Vid varje steg kan vi gå rakt till noll eller fortsätta gå till större tal. Det finns fortfarande en unik gemensam källa, men vissa vägar slutar aldrig.

## 47

**Vad kan vi lära oss av posterna?**

För att kunna söka upp ett svar krävs bara en korrespondens. Den lämnar det öppet om någon har lärt sig att använda den eller kan kontrollera utfallet.

Info.readable\_iff Information.lean 35

Vi kan leta upp ett svar från en signal ensam exakt när svaret är detsamma i två situationer som ger den signalen.

Info.complete\_iff Information.lean 45

En signal svarar på alla ja-eller-nej-frågor om prövningarna om och endast om distinkta prövningar alltid ger distinkta signaler.

Info.propagate Information.lean 54

Antag att det finns en gemensam källa, varje bakåtgående sökning slutar och ingångar bestämmer nedströmsresultat. Identiska poster vid källan ger sedan identiska poster i hela nätverket.

Info.source\_criterion Information.lean 63

I detta deterministiska nätverk kan källan exakt urskilja alla försök när hela nätverkets register tillsammans kan urskilja dem.

Info.first\_difference Information.lean 71

Om nätverket förändras och insatserna bestämmer nedströmseffekter kan endast källan ändras medan alla dess direkta insatser förblir fasta.

Info.frozen Information.lean 83

När insatserna bestämmer nedströmningsresultat och varje bakåtgående sökning slutar, fixar den gemensamma källan hela nätverket.

Info.powers Information.lean 87

Om signalen skiljer alla fall, att kunna ställa in den till alla möjliga värden är likvärdigt med att kunna förverkliga alla möjliga beskrivningar av ett fall.

Info.signal\_not\_control Information.lean 96

Samma bildskärm skiljer mellan två situationer. En styrenhet kan välja både och en annan kan välja endast en. Att se skillnaden ger ingen garanti för kontroll.

Info.internal\_limit Information.lean 106

Om varje delstat bara kan kodera en fråga kommer minst en ja-eller nej-fråga om delstaterna att saknas i listan.

Info.two\_laws Information.lean 118

Två punkter med ett enda ensidigt beroende uppfyller alla tre villkoren. Vägar slutar, grenar kan återförenas och diagrammet är sammankopplat.

Info.need\_local\_law Information.lean 129

Låt en nedströmspunkt förändras av sig själv. Källan kan stanna fast medan de kombinerade registerna fortfarande skiljer två fall från varandra.

## 48

**Hur kan vi koppla ihop två namn?**

Först behöver vi konsekventa ledtrådar. Läs varje länk från samma person i båda riktningarna och följ länkarna en efter en längs en kedja.

Names.rev Names.lean 25

Om en kedja av ledtrådar från samma person leder från A till B, leder den också från B till A.

Names.trans Names.lean 30

Om bevisen länkar A till B som samma person, och även länkar B till C på det sättet, så länkar den A till C.

Names.same Names.lean 32

Om varje ledtråd om samma person är tillförlitlig, identifierar en kedja av dessa ledtrådar fortfarande en person.

Names.conflict Names.lean 40

Om en tillförlitlig uppteckning säger att namn från två olika grupper hänvisar till olika människor, måste människorna i dessa grupper vara olika.

Names.card Names.lean 48

Två namn är kopplade till varandra genom länkar till samma person exakt när listorna över namn som kan nås från var och en är identiska.

Names.faithful Names.lean 55

Utan konflikt kan vi tilldela en annan person till varje grupp av namn och tillfredsställa alla ledtrådar.

Names.consistent Names.lean 59

Att tilldela alla namn till personer är möjligt exakt när inget par som uttryckligen kallas annorlunda också är anslutet med länkar från samma person.

Names.equality Names.lean 65

Med konsekventa ledtrådar och ingen gräns för antalet personer, två namn måste hänvisa till samma person bara om en kedja av samma person ledtrådar ansluter dem.

## 49

**När kan vi utesluta en annan person?**

Kan vi slå ihop två namn? Jämför en liknande fråga i nätverket. Om alla måste gå igenom en person, utesluter det andra framgångsrika lag?

Names.fuse Names.lean 71

När vi ersätter B s nummer med A s, båda har samma nummer.

Names.changed Names.lean 73

När vi bara sammanfogar två grupper av tal, måste alla tidigare olika tal som blir lika komma från dessa två grupper.

Names.can\_merge Names.lean 82

Om ingen ledtråd säger att de två grupperna heter olika personer, behandlar man dem som en person passar ändå alla kända villkor.

Names.inequality Names.lean 92

Med konsekventa ledtrådar måste två namn hänvisa till olika människor om och bara om åtminstone en ledtråd mellan de två grupperna säger att människorna är olika.

Names.undecided Names.lean 98

Med varken en kedja av samma person eller bevis för olika personer, kan vi ordna ett fall med en person och ett annat med två.

Names.elimination Names.lean 104

Om listan verkligen innehåller alla och vi har uteslutit alla andra kandidater, kan vi identifiera den som är kvar.

Network.aligns Network.lean 10

I testnätet är den person som bestämmer om teamet täcker alla rutter precis den person som varje rutt till en offentlig terminal måste passera.

Network.one Network.lean 24

Märk båda terminalerna som människor också. Det finns fortfarande bara en person genom vilken alla vägar måste passera.

Network.both\_teams Network.lean 36

Att en person ensam kan täcka alla rutter. De andra kan också lyckas genom att täcka båda terminalerna.

Network.weaker Network.lean 44

Även med bara en person på varje sträcka kan båda lagen i en division lyckas. De två kraven skiljer sig åt i styrka.

## 50

**Vilka punkter måste varje rutt passera?**

Ange vilka punkter vi kan använda längs en stig. Om det finns en väg genom den regionen kan vi studera vilka punkter varje väg behöver.

Route.start Routes.lean 19

En region som möjliggör en komplett rutt måste omfatta sin utgångspunkt.

Route.last Routes.lean 24

En region som möjliggör en komplett sträcka måste också omfatta dess destination.

Route.relax Routes.lean 29

Utöka regionen och alla tidigare öppna vägar förblir öppna.

Route.prepend Routes.lean 34

Lägg till ett steg framåt och inkludera den nya utgångspunkten i regionen för att göra en längre rutt.

Route.append Routes.lean 38

Två vägar som möts i samma region bildar också en väg i den regionen.

Route.plain Routes.lean 43

Lyft begränsningarna på punkter längs vägen och alla tidigare öppna vägar förblir öppna.

Route.paths Routes.lean 48

Om en väg existerar, kan vi följa den när varje punkt är tillåten.

Route.tails Routes.lean 53

Från varje punkt längs en tillåten rutt kan vi fortsätta till dess ursprungliga destination.

Route.trim Routes.lean 58

Genom att ta bort punkter som inte kan nås från en tidigare startplats bevaras denna del av rutten genom den nuvarande startpunkten.

RouteOrder.closed Routes.lean 71

Om det måste upphöra med att spåra tillbaka ett steg i taget, kan det inte heller fortsätta att spåra tillbaka åtminstone ett steg i taget för evigt.

RouteOrder.lower\_of\_ne Routes.lean 80

Att ta sig från punkt A till en annan punkt B kräver minst ett steg.

RouteOrder.no\_loop Routes.lean 85

Om varje bakåtgående sökning slutar, kan inget positivt antal steg ta oss tillbaka till samma plats.

## 51

**I vilken ordning måste vi gå igenom de punkterna?**

Spåra ett meddelande från mottagaren till källan. Om varje väg tillbaka från B går genom C, då är C närmare källan än B eller är B själv.

RouteOrder.antisym Routes.lean 89

Antag att varje bakåtsökning måste upphöra. Om vi kan spåra A tillbaka till B och B tillbaka till A, måste de vara samma position.

RouteOrder.minimal Routes.lean 95

När varje bakåt sökande slutar, har alla icke-tomma kandidatpunkter minst en som vi kan spåra tillbaka till ingen annan kandidat.

RouteOrder.self Routes.lean 108

Varje rutt som börjar på en punkt inkluderar den punkten.

RouteOrder.endpt Routes.lean 109

Alla rutter till en viss destination inkluderar den destinationen.

RouteOrder.transfer Routes.lean 111

Om en nödvändig punkt skiljer sig från utgångspunkten förblir den oundviklig efter varje första steg.

RouteOrder.below Routes.lean 114

Om vi kan nå källan, kan vi också nå varje punkt som ligger på alla vägar till den.

RouteOrder.comesAfter Routes.lean 117

Varje väg till källan går genom A. Varje väg från A till källan går igenom B. Så den ursprungliga vägen måste gå igenom B också.

RouteOrder.if\_children Routes.lean 120

Innan vi når källan, om en punkt är oundviklig efter varje möjligt första steg, är det redan oundviklig.

RouteOrder.compare Routes.lean 127

Punkterna på varje väg från en given plats till källan har en ordning. Minst en av två ligger på varje väg från den andra till källan.

RouteOrder.nearest Routes.lean 142

Från en icke-tom grupp av delade oundvikliga punkter kan vi välja den som är närmast källan. Alla andra måste passera genom den för att nå källan.

## 52

**När innebär möten i par att en person är närvarande hela tiden?**

Räkna bara punkter markerade som personer i förväg. Ruter kan dela en maskin utan att dela en enda person.

Bottleneck.flip Bottleneck.lean 25

Om rutterna från A och B delar en oundviklig punkt, så bevarar byte av A och B detta faktum.

Bottleneck.backwards Bottleneck.lean 29

Om tecknen på två banor inte överlappar varandra, lämnar byte av banor dem isär.

Bottleneck.consolidate Bottleneck.lean 35

Antag att varje möjligt nästa steg bakåt på den här sidan delar en oundviklig person med den andra sidan. Vi kan hitta en person som båda sidor redan måste passera.

Bottleneck.advance Bottleneck.lean 48

Om sidorna inte har någon oundviklig person gemensam, kan en sida som fortfarande saknar källan ta åtminstone ett steg tillbaka och behålla den egendomen.

Bottleneck.lift Bottleneck.lean 55

Antag att två vägar inte har några människor. Om den punkt vi vill lägga till delar ingen person med den andra vägen, kan vi säkert lägga till det steget.

Bottleneck.base Bottleneck.lean 63

När en ände redan är källan och de två sidorna delar ingen oundviklig person, kan vi direkt välja två vägar som delar ingen person.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Om alla bakåtsträvanden tar slut, har två sidor utan någon oundviklig gemensam person fullständiga vägar som inte delar några människor alls.

Bottleneck.pair\_iff Bottleneck.lean 92

Varje par av vägar spåras tillbaka från de två mottagare delar en person exakt när det finns en person ingen sida kan undvika.

Bottleneck.common Bottleneck.lean 113

Med en källa och en mottagare, tänk om varje bakåtgående sökning slutar och varje par fullständiga rutter delar en person. Av alla människor på varje rutt är det exakt en som är närmast källan.

Bottleneck.from\_gate Bottleneck.lean 130

Om en person är på varje väg, kommer två vägar naturligtvis att möta den personen.

Bottleneck.criterion Bottleneck.lean 133

Under våra nätverksförhållanden är det att testa om varje par av rutter delar en person som att testa för en unik gemensam budbärare närmast källan.

Bottleneck.failure Bottleneck.lean 139

Om ingen person är på varje rutt genom nätverket, kan vi välja två rutter som delar inga människor.

## 53

**Spåra skillnader i vad vi får tillbaka till avsändaren**

Lägg alla mottagarnas meddelanden ihop. Om insatserna bestämmer utgångarna, leder en skillnad i utgångarna tillbaka till en skillnad uppströms.

Transmission.trace\_change Transmission.lean 22

I ett nätverk där ingångar bestämmer nedströmsresultat, olika poster på mottagaren låter oss spåra en väg av skillnader hela vägen tillbaka till källan.

Transmission. carries\_difference Transmission.lean 40

Om nedströms register skiljer två försök, måste posten vid varje oundviklig post skilja dem också.

Transmission.clarity Transmission.lean 46

Om de mottagna uppgifterna skiljer alla fall, skiljer även uppgifterna på varje post som är gemensamma för varje sträcka dem alla.

Transmission.source\_clear Transmission.lean 54

Om de mottagna posterna skiljer alla fall, skiljer posten vid källan också dem alla.

Transmission.read\_together Transmission.lean 58

Under dessa förhållanden kan källan och den delade posten svara på samma ja-eller nej-frågor om försöken från sina register.

Transmission.source Transmission.lean 91

Under fullständiga nätvillkor finns en enda gemensam källa. Det finns i varje fall och dess register skiljer alla rättegångar.

Transmission.channel Transmission.lean 97

För en sådan källa finns det exakt en närmaste mänsklig post gemensam för varje rutt. Den upptar en annan plats än källan och skiljer lika många prövningar åt.

Transmission.combined Transmission.lean 104

Att föra de två argumenten till ett nätverk identifierar både den unika gemensamma källan och den delade posten som är närmast den.

Transmission.no\_visibility Transmission.lean 111

Om nedströmsregistren inte kan skilja alla försök, kan vi ge ett exempel där källan skiljer försök som den oundvikliga posten inte kan.

## 54

**Kombinera listor från oändligt många personer**

Börja med en allmän matematisk metod. Lägg till en person i taget och låt en kedja av inbäddade listor kombineras.

Chain.le\_self Chain.lean 26

Alla på en lista tillhör den listan.

Chain.antisym Chain.lean 28

Om var och en av två listor innehåller den andra, listar de samma personer.

Chain.trans Chain.lean 31

Alla på lista A är på lista B. Alla på lista B är på lista C. Så alla på lista A är på list C.

Chain.member Chain.lean 34

Kombinera personerna från flera listor och varje originallista finns i den kombinerade.

Chain.extend Chain.lean 50

Om man lägger till en utvald person så finns alla redan på listan.

Chain.compareWith Chain.lean 52

Jämför varje steg med ett steg som uppfyller regeln för att lägga till en person i taget. Det andra steget passar antingen in i den eller innehåller redan nästa steg.

Chain.tight Chain.lean 72

Varje steg vi bygger som specificerat uppfyller regeln för att lägga till en person i taget.

Chain.tower Chain.lean 102

Listor som odlats på det angivna sättet kan jämföras. Av två, måste den ena innehålla den andra.

Chain.top Chain.lean 108

Välj en ny person när någon saknas och låt inbäddade listor kombineras. Vi kan till slut inkludera alla.

Chain.induction Chain.lean 120

Antag att en egenskap gäller för den tomma listan, överlever att lägga till någon person och överlever att kombinera inbäddade listor. Då gäller det för listan över alla.

## 55

**Hur mycket innebär tre omröstningsregler tillsammans?**

Fler ja-röster kan inte skada. Att vända på varje omröstning vänder på resultatet. Att räkna rader först och kolumner först ger samma svar på varje kvadratiskt bord.

Selection.endpoints Selection.lean 31

Om fler ja-röster inte kan skada och omvända alla röster vänder resultatet, förlorar enhälligt avslag och enhälligt godkännande vinner.

Selection.exclusive Selection.lean 36

Enligt dessa två regler kan inte två team utan gemensamma medlemmar bära förslaget på egen hand.

Selection.no\_split Selection.lean 40

När alla tre röstningsreglerna gäller, förlorar två lag som förlorar separat också tillsammans.

Selection.chain\_limit Selection.lean 68

Ta en kedja av inbäddade förlorande lag av vilken längd som helst. De tre reglerna garanterar att även det kombinerade laget förlorar.

Selection.single Selection.lean 86

Även med oändligt många väljare säkerställer de tre reglerna att någon kan genomföra förslaget med en enda röst.

Selection.individual Selection.lean 95

Antag att fler ja-röster inte skadar och att vända varje röst ändrar resultatet. Om en person kan vinna ensam, måste förslaget förlora utan den personen.

Selection.identity Selection.lean 106

Om resultatet av varje röst alltid matchar både A:s röst och B:s röst, måste A och B vara samma person.

Selection.exactly\_one Selection.lean 109

Tillsammans ger de tre reglerna en unik beslutsfattare. Resultatet stämmer alltid överens med den personens svar.

Selection.point\_laws Selection.lean 114

Att välja en avgörande väljare i förväg och ta den personens svar som resultat uppfyller verkligen alla tre reglerna.

Selection.as\_point Selection.lean 117

Om en regel stämmer överens med en persons röst i varje omröstning är det samma funktion som att läsa rösten direkt.

Selection.characterization Selection.lean 122

De tre röstvillkoren tillsammans motsvarar exakt en väljare vars röst alltid avgör resultatet.

Selection.no\_anonymous Selection.lean 132

Med två olika personer kan vi inte hålla alla tre villkor och samtidigt insistera på att byta några två röster aldrig ändrar resultatet.

## 56

**Vad kan förändras om vi släpper en regel?**

Kontrollera de tre villkoren på små exempel. Fråga sedan om det går att hjälpa alla tillsammans och varje person individuellt.

Choices.more\_mono Choices.lean 19

När en majoritet av tre redan godkänner, kan en mer ja röst inte orsaka en förlust.

Choices.more\_dual Choices.lean 25

Om man vänder alla tre röster så vänder man också majoritetsresultatet.

Choices.table\_result Choices.lean 33

På samma fyrkantiga bord med tre personer vinner den som har majoritet i rad först och den som har majoritet på kolumn först förlorar.

Choices.without\_exchange Choices.lean 36

Majoritetsröstning mellan tre uppfyller de två första reglerna. Utan rad- och kolumnregeln behöver en person inte avgöra resultatet.

Choices.without\_dual Choices.lean 46

Låt en ja-röst räcka. Mer ja röster kan inte skada och rader och kolumner är överens, men att vända alla röster kan hålla resultatet oförändrat. Ingen enskild väljare behöver bestämma det.

Choices.without\_mono Choices.lean 62

Ta alltid motsatsen till en viss omröstning. Detta respekterar omkastning och räkningsordningen, ändå kan fler ja-röster göra ont. Regeln kopierar ingens röst.

Choices.common Choices.lean 82

Antag att framgång för alla tillsammans följer de tre reglerna och ingen enskild mottagare har två skilda framgångsrika team. En och samma person avgör då framgången för varje stödmottagare.

Choices. joint\_can\_hide\_backups Choices.lean 99

Även när allas framgångar tillsammans beror på en enda person, kan en viss stödmottagare ha andra medhjälpare. Kontrollera "Alla tillsammans" och "Varje person" separat.

## 57

**Vem möter vi på varje stig?**

Ett team lyckas när varje färdig rutt möter minst en medlem av teamet.

Cuts.increasing Cuts.lean 23

När ett team har täckt alla överföringsvägar, håller man alla vägar täckta om man lägger till folk.

Cuts.presence Cuts.lean 28

Med en mottagare och en tillgänglig källa kan någon täcka varje rutt ensam exakt när den personen är på varje rutt.

Cuts.all\_or\_none Cuts.lean 40

Om ett lag misslyckas måste de återstående lyckas. Detta villkor är detsamma som att kräva att varje par av rutter delar en person.

Cuts.sole Cuts.lean 61

Alla utom en viss person misslyckas även tillsammans exakt när det finns en väg som möter ingen annan budbärare.

Cuts.exact\_person Cuts.lean 76

Ett lags framgång beror endast på om en viss person går med exakt när varje rutt möter den personen och minst en rutt möter endast den personen.

Cuts.dual\_point Cuts.lean 89

I ett nätverk med en rot där spårning bakåt alltid slutar, lyckas exakt en sida av varje division om och bara om någon är på varje rutt och är den enda personen på åtminstone en rutt.

Cuts.coincide Cuts.lean 103

Om exakt en sida vinner i varje division gäller alla tre röstvillkoren.

Cuts.no\_second Cuts.lean 111

Om exakt en sida lyckas i varje division, kan inte två olika personer täcka alla rutter ensamma.

## 58

**Att kunna hjälpa till och vara villig att hjälpa till**

Det finns två sätt att använda en kupong. Ange först vad som kan göras och vad det kostar. Jämför sedan valen under olika sätt att poängsätta.

Gift.singles Gift.lean 23

Om namn inte gör någon skillnad för poängen, ska två utfall som gynnar bara en person ha samma poäng.

Gift.strict\_iff Gift.lean 31

Antag att alla enskilda mottagare räknas lika och att hjälpa en person till alltid förbättrar resultatet. Ett alternativ är bättre än att hjälpa bara en person när det hjälper åtminstone två.

Gift.capacity Gift.lean 57

Enligt omröstningsreglerna, om varje person saknar ett oberoende backup team, exakt en deltagare kan ge framgång till alla ensam och behövs av varje framgångsrikt team.

Gift.outcome Gift.lean 74

Om nyckelpersonen kan gynna alla ensam och väljer att ge upp sin egen andel, precis de andra människor gynnas.

Gift.offered Gift.lean 78

Under dessa antaganden om förmåga och poäng finns det en unik nyckelperson som kan överföra sina fördelar till andra. Resultatet förbättras när åtminstone två andra gynnas.

Gift.still\_more Gift.lean 90

Att ge en viss person extra poäng kan fortfarande bevara regeln att hålla alla nuvarande mottagare och lägga till en mer förbättrar resultatet.

Gift.reversal Gift.lean 101

För samma två användningsområden av kupongen kan det omvända preferensen om man bara ger sig själv extra vikt samtidigt som man värderar varje extra mottagare.

Roster.sample Roster.lean 10

Med tillräckligt många olika objekt på en lista, kan vi matcha var och en av ett givet antal etiketter till ett annat objekt.

Roster.expand Roster.lean 25

Om vi kan matcha varje person i A med en annan person i B så har B plats för minst lika många personer som A.

Roster.capacity\_of Roster.lean 29

Om alla passar in i en begränsad uppsättning av separata platser, finns det en exakt räkning. Vi kan lista så många människor och inte mer.

Roster.finite\_score Roster.lean 41

För varje begränsad population finns det ett sätt att poängsätta som ignorerar namn och belöningar för att hjälpa en person till samtidigt som man behåller alla tidigare mottagare.

Roster.test\_case Roster.lean 81

Ge tre personer samma valmöjligheter för att lösa in en kupong. Två sätt att värdera en ytterligare mottagare kan fortfarande vara oense om att ge upp kupongen.

## 59

**Tidpunkten för ett meddelande och dess avsändares livslängd**

Två försök har identiska tidigare ingångar och olika senare svar. Vid den oundvikliga posten måste personen tala personligen medan han lever.

History.view\_iff History.lean 54

Två poster stämmer upp till en tidpunkt när de stämmer på varje ögonblick vid eller före den tiden.

History.causal History.lean 62

Om ingångarna fram till varje tidpunkt bestämmer resultaten fram till den tidpunkten bestämmer hela ingångshistoriken hela resultatet.

History.lost\_signal History.lean 68

På en post som är reserverad för en levande person som talar personligen sänds inget meddelande när den personen är död.

History.silent History.lean 74

Antag att de tidigare posterna stämmer överens, personen förblir död under hela det senare intervallet och ingen kan skicka ett meddelande i deras ställe. Posterna på posten stämmer fortfarande överens i båda försöken.

History.living\_window History.lean 85

Om tidigare inmatningar stämmer men nya svar skiljer sig åt, och skillnaden måste gå igenom en post där bara en levande person kan tala personligen, var den personen levande i minst ett ögonblick däremellan.

History.actual\_again History.lean 94

Koppla en bekräftad död med ett senare ögonblick när samma person är vid liv. Detta ger uppföljningen av att leva igen efter döden.

History.same\_bearer History.lean 101

Under fullständiga nätverksförhållanden, tänk om samma oundvikliga person verkligen dog. Ett nytt svar som uppfyller villkoren för personligt tal antyder att personen var vid liv igen inom det angivna intervallet.

History.next\_slot History.lean 110

Om tidsintervallet krymper till bara nästa intervall, äger den aktuella aktiviteten rum i detta intervall.

History.fresh\_origin History.lean 117

I ett nätverk där nedströmspunkterna inte kan förändras utan orsak eller se framtiden, måste en skillnad i nya svar återspegla en ny skillnad vid källan.

## 60

**Test av förinspelade och levande svar**

En terminal ansluts till endast en relästolpe. Att byta ledningar kan lämna utgången oförändrad, så register ensam kan leda oss att identifiera fel person som oundviklig.

Relay.src Relay.lean 34

Med ledningarna i reläexperimentet leder varje punkt tillbaka till samma källa som inte är beroende av någon annan punkt.

Relay.graph Relay.lean 43

Den här ledningen uppfyller de tre villkoren. Genom att spåra bakåt kan grenarna återförenas och hela diagrammet är sammankopplat.

Relay.gate Relay.lean 52

Budbäraren som är ansluten till terminalen ligger på varje komplett rutt.

Relay.short Relay.lean 63

För varje terminal kan vi ge en komplett rutt med bara tre punkter, terminalen, den person som är ansluten till den och källan.

Relay.unique\_gate Relay.lean 69

Följ den kortaste vägen. Ingen annan budbärare än den som är ansluten till terminalen kan vara på varje rutt.

Relay.first Relay.lean 77

Denna budbärare är den vanligaste budbäraren närmast källan.

Relay.signal Relay.lean 91

Skicka en signal vid den valda tidpunkten och signalposten skiljer de två ingångsvärdena.

Relay.echo Relay.lean 96

Om mottagandet inte kan föregå sändningen och två sändningsloggar är överens om en viss tid, kan försenad leverans inte skapa en tidigare skillnad.

Relay.causalPast Relay.lean 106

När ett meddelande skickas vid eller före mottagandet använder detta reläexperiment ingen ingång innan den finns.

Relay.laws Relay.lean 117

Om sändningen föregår mottagningen eller om de sker samtidigt, uppfyller reläexperimentet alla nätverksvillkor som anges här.

## 61

**Hur påverkar tidsskillnaden vårt omdöme?**

Använd intervall 0 för liv före döden och intervall 1 för döden. Jämför förklaringar av ett meddelande som endast mottagits i intervallet 2.

Relay.original Relay.lean 128

Källan i experimentet är närvarande i varje fall och dess register skiljer alla fall.

Relay.channel Relay.lean 131

Det ofrånkomliga inlägget upptar en annan punkt från källan och förmedlar tillräckligt med information för att skilja varje fall.

Relay.chosen\_iff Relay.lean 135

En person är den första oundvikliga mellanhand vi söker om och endast om förbindelsen faktiskt går genom den personen.

Relay.timing Relay.lean 141

I detta experiment krävs att ett nytt svar skickas efter den ursprungliga avskärmningsgränsen och tas emot inom den nya tidsfristen. Även dessa villkor är tillräckliga.

Relay.involved Relay.lean 170

Varje mänsklig post ger sin utgång samtidigt. Att kräva att bara de levande talar är därför likvärdigt med att kräva att alla dessa människor lever när de skickar.

Cases.died Cases.lean 26

På båda kalendrarna var personen vi valde vid liv tidigare och död första dagen.

Cases.recovered Cases.lean 30

På dessa kalendrar avgör växlingen till en senare återkomst till livet exakt om den utvalda personen lever igen.

Cases.still Cases.lean 39

På kalendern med ingen återkomst till livet, förblir den personen död från dag ett och framåt.

Cases.old Cases.lean 57

En inspelning som gjorts i förväg gör det möjligt för personen att leva igen senare eller förbli död för evigt. Båda fallen passar experimentet.

Cases.newTrial Cases.lean 62

Alternativet där personen lever igen och ger ett nytt svar vid den tidpunkten uppfyller också alla villkor.

Cases.late\_but\_old Cases.lean 67

Inget dröjsmål med att leverera den tidigare inspelningen gör det till ett nytt svar i betydelsen identiska tidigare poster följt av olika svar.

## 62

**Hur fungerar ett i förväg valt manus?**

Skicka ett nummer i början. Ett automatiskt system använder det för att välja ett svar. Denna konstruktion tillåter alla sökbord och lämnar dess verkliga genomförbarhet öppen.

Archive.coding Archive.lean 38

Lägg en gemensam formatmarkör på varje offentlig post så kan vi fortfarande se vilket originalinnehåll som var detsamma.

Archive.key\_read Archive.lean 42

Ge varje försök ett eget nummer. Att läsa det en gång skiljer försöken.

Archive.read Archive.lean 47

Om de offentliga registerna var skilda från början, håller samma publiceringsformat dem skilda.

Archive.key\_iff Archive.lean 51

I denna konstruktion kan två olika försök ha identiska historia vid källan eller nyckelposten först innan numret skickas.

Archive.causal\_iff Archive.lean 67

Vi kan publicera alla poster i tid utan att använda framtida information tidigt exakt när olika försök har identiska resultat innan antalet anländer.

Archive.laws Archive.lean 89

När försöken har tydliga uppgifter och ingen av dem skiljer sig från varandra innan antalet anländer, uppfyller vårt system alla krav för nätverket.

Archive.role Archive.lean 99

Det förutbestämda systemet har fortfarande en giltig gemensam källa och en oundviklig post som vidarebefordrar all särskiljande information.

Archive.active Archive.lean 105

Så länge alla är vid liv när numret överlämnas, respekterar senare automatisk publicering regeln att människor bara talar personligen medan de lever.

Archive.fresh\_iff Archive.lean 112

Med den korrekta tidsrubriken, en ny skillnad visas exakt när numret går ut efter den ursprungliga cutoff och de offentliga register skiljer sig från den nya tidsfristen.

## 63

**Hur länge behöver vi ett offentligt register?**

Utan en oberoende gräns för när manuset valdes, kan vi hålla varje offentligt budskap exakt densamma och ändå ge motsatta resultat för livet.

Archive.recordable Archive.lean 147

Antag att varje rättegång har en särskild offentlig rekord. Om vi tilldelar nummer i början, kan vi leverera de exakta uppgifterna oavsett om personen senare återvänder till livet.

Archive.no\_public\_test Archive.lean 155

Låt manuset väljas i förväg, och även en offentlig redogörelse av vilken längd som helst kan passa två motsatta livskalendrar. Båda klarar nätverkskontrollen.

Archive.compatible\_live Archive.lean 163

En del berättelser som först senare skiljer sig åt kan också komma från en person som har återvänt till livet och som svarar direkt. Dessa uppfyller villkoren för ett verkligt nytt svar.

Archive.remove\_duplicates Archive.lean 171

Behandla identiska offentliga register som en enda utgång. Varje ursprunglig rättegång kan fortfarande återhämta sin fullständiga post.

Archive.nobody Archive.lean 184

I en berättelse om två personer, dör en och förblir död medan den andra förblir vid liv. Ingen lever igen efter döden.

Archive.stronger\_target Archive.lean 194

Om vi tillåter förhandsbestämmelser, kan inte ens en uppteckning som följer en bestämd personlig väg garantera något starkare påstående som kräver att någon skall leva igen efter döden.

Archive.existence\_only Archive.lean 202

Om ett krav kräver att åtminstone en person lever igen efter döden, kan bara existensen av något inte etablera det över varje icke-tomt område och varje livskalender.

Archive.both\_signs Archive.lean 209

I samma icke-tomma område kan vi ordna så att någon lever igen efter döden eller så att ingen gör det.

Archive.all\_logs Archive.lean 217

Om vi tillåter förhandsval av ett skript och obegränsade söktabeller, tillåter varje uppsättning offentliga register motsatta utfall för livet. Detta inkluderar upprepade poster.

## 64

**Vad kan samma budskap utesluta?**

Att fixa den offentliga posten skiljer sig från att fixa de kompletta posterna vid varje punkt. Även det sistnämnda kan lämna senare livet oroligt.

Cases.fresh Cases.lean 70

Exemplet med ett svar på plats uppfyller kravet på identiska tidigare poster och olika nya svar på dag två.

Cases.same\_visible\_history Cases.lean 73

En tidigare inspelning och ett svar på plats kan använda samma ledningar och ge identiska poster vid varje offentlig terminal hela tiden.

Cases.output\_is\_sensitive Cases.lean 79

Även svar som exakt återspeglar två olika ingångar kan ha spelats in i förväg.

Cases.both Cases.lean 86

Fixa namnen, rutterna och alla meddelanden i nätverket. Vi har fortfarande en kalender där personen lever igen och en där personen aldrig gör det.

Cases.even\_identified Cases.lean 94

Även om samma person fyller rollerna som källa och budbärare, tillåter den tidigare inspelningen fortfarande båda resultaten för livet.

Cases.strong\_independence Cases.lean 100

Alla dessa strukturella förhållanden tillsammans med ett bekräftat dödsfall garanterar varken en senare återkomst till livet eller fortsatt frånvaro av liv.

Cases.stronger Cases.lean 108

Om ett starkare påstående kräver att den utvalda personen lever igen efter döden, kan de villkor som dessa experiment delar inte heller garantera det starkare påstående.

Cases.from\_existence Cases.lean 113

I denna modell kan det blotta faktum att en domän inte är tom visserligen inte fastställa påståenden som inte ens de starkare experimentella villkoren kan fastställa.

Cases.next\_life Cases.lean 120

Antag att bara denna person kan tala personligen på posten, personen är död på dag ett och ett genuint nytt svar dyker upp på dag två. Personen lever på dag två.

## 65

**På vilken dag är personen först vid liv igen?**

Testa ett automatiserat svar, där en person fyller två roller och samma poster under olika ledningar separat. Datumet behöver fortfarande bevis för båda gränserna.

Cases.realized Cases.lean 128

Vi kan skriva ut ett konkret matematiskt exempel på det villkorade argumentet ovan. Dess premisser passar ihop.

Cases.machine Cases.lean 131

Att låta en maskin svara efter att personen dött och även ett helt nytt svar senare ger ingen garanti för att personen levde igen.

Cases.no\_identification Cases.lean 139

Behåll hela experimentet, döden och det senare nya svaret. En person kan fylla i både källan och posten, eller två personer kan fylla i dem separat.

Cases. same\_records\_different\_gate Cases.lean 148

Håll meddelandena på varje punkt och ändra bara ledningarna. En annan person kan bli den som varje väg måste passera genom.

Calendar.unique\_time Calendar.lean 19

Efter en död kan två olika datum inte båda vara den första dagen tillbaka till livet.

Calendar.interval Calendar.lean 22

För att fastställa en första återkomst på en viss dag, utesluta liv i den mellanliggande perioden och bekräfta liv den dagen. Tillsammans räcker dessa också.

Calendar.third\_iff Calendar.lean 34

Räkna dödsdagen som den första dagen. En första återkomst på dag tre betyder exakt att personen fortfarande är död på dag två och levande på dag tre.

Calendar.date Calendar.lean 48

Om personen är död varje tidigare dag under intervallet och ett nytt svar som kräver att personen verifieras vid tidsfristen, kan vi identifiera den första dagen tillbaka till livet.

Calendar.inclusive Calendar.lean 56

Kombinera död, fortsatt frånvaro av liv på dag två, ett nytt svar på dag tre och regeln som kräver ett personligt svar i ett nätverk. Vi får en första återkomst på dag tre och en tid av livet efter döden.

## 66

**Hur exakt sätter ett färskt svar fingret på dagen?**

Håll svaren fasta och ändra bara livets kalender. Hitta de poster som måste stå "levande" och de som kan förbli tomma.

Calendar.dies Calendar.lean 73

Vilket återkomstdatum vi än väljer för den här kalendern, så motsvarar dag ett definitionen av att vara död.

Calendar.when Calendar.lean 76

På en kalender där livet återupptas och fortsätter från en viss dag, är det verkligen den första dagen tillbaka till livet.

Calendar.test\_at Calendar.lean 84

Om personen återvänder vid tidpunkten för sändningen och sänder vid tidpunkten för mottagandet, kan döden, personligt tal och överföring alla uppfylla villkoren i denna typ av experiment.

Calendar.any\_time Calendar.lean 91

Håll det nya svaret och alla data som skickats fasta. Den första återupplivningen kan inträffa vilken dag som helst efter dag ett fram till och med dagen för svaret.

Calendar.fixed\_data Calendar.lean 98

Samma svar på dag tre passar både en retur på dag två och en första retur på dag tre.

Calendar.actual\_third Calendar.lean 106

Ett konkret exempel är döden på dag ett, inget liv på dag två, ett nytt svar på dag tre och en första återkomst samma dag. Dessa förhållanden kan hålla ihop.

Coverage.sound Coverage.lean 26

"En människa kan bara tala medan hon lever" kräver exakt att varje ögonblick av personligt tal räknas till livets ögonblick.

Coverage.range Coverage.lean 31

Med tanke på de tider som är kända för att vara levande och de möjliga livslängderna ligger de tillåtna kalendrarna exakt mellan dessa gränser och inkluderar varje dag av personligt tal.

Coverage.extremes Coverage.lean 38

Närhelst villkoren har en lösning, ger både de minsta och största möjliga uppsättningarna av levande dagar giltiga kalendrar.

Coverage.complete Coverage.lean 47

Oavsett hur många datum vi nämner, behöver vi bara kontrollera de två yttersta kalendrarna för att kontrollera om de nödvändiga staterna håller fast vid varje tillåten kalender.

## 67

**Hur långt kan vi utöka verksamhetsrapporten?**

Jämför att fråga om varje intervall med att fråga många gånger eller till och med oändligt många gånger.

Coverage.forced Coverage.lean 57

Eftersom det inte finns några andra lagar om livet, är en dag garanterad att vara en livsdag exakt när det befintliga dokumentet eller bekräftade personliga tal kräver det.

Coverage.excluded Coverage.lean 61

När tvångsfaktorerna passar ihop måste personen vara död på en viss dag exakt när den tillåtna livslängden utesluter det.

Coverage.after\_iff Coverage.lean 65

För att garantera liv åtminstone en gång efter en viss dag, måste en rekord eller personliga tal tvinga åtminstone en senare dag att vara en dag av livet.

Coverage.finite\_limit Coverage.lean 74

Om oberoende garantier och personliga meddelanden stannar vid ett slutgiltigt datum, kan vi alltid lägga till en senare dag utan liv. Att livet fortsätter för evigt är inte bevisat.

Sequence.earlier Sequence.lean 15

När de tidigare uppgifterna från två rättegångar stämmer överens, kan vi flytta avskärningsgränsen tidigare och den senare skillnaden i svar kvarstår.

Sequence.forever Sequence.lean 21

Döden, fortsatt frånvaro av liv nästa dag, en nödvändig personlig roll och verkligt nya svar varje dag från den tredje dagen och framåt räcker för att fastställa fortsatt liv dag för dag från den tredje dagen.

Sequence.past Sequence.lean 46

Ett system som bara sänder ut en signal vid en viss tidpunkt i varje försök kan helt och hållet drivas med information som redan finns tillgänglig vid varje tillfälle.

Sequence.laws Sequence.lean 53

Om alla försök har distinkta signaltider uppfyller detta ensignalsupplägg nätvillkoren.

Sequence.base Sequence.lean 67

Även med en signal per försök kan vi ha en gemensam källa och en oundviklig post som vidarebefordrar all information.

## 68

**En kontinuerlig ström av svar och ett fortsatt liv**

Att testa varje dag från dag tre ger den starkaste garantin om tid. För att identifiera personen, behöver vi två överlappande register av tillstånd.

Sequence.voice Sequence.lean 74

Dessa rättegångar uppfyller regeln om och endast om varje talare är vid liv i varje ögonblick när den personen kan tala.

Sequence.ask Sequence.lean 84

Jämför ett försök med en tidigare signal med ett försök med en senare signal. Vi kan upptäcka en ny skillnad när den tidigare signalen går ut.

Sequence.repeated Sequence.lean 100

Ordna försöken så att en signal är möjlig varje dag från dag tre. Då kan vi testa nya svar dag för dag.

Sequence.achieved Sequence.lean 106

Vi ger ett konkret exempel som uppfyller alla nätverksvillkor med död på dag ett, inget liv på dag två och ett test för nya svar varje dag från dag tre.

Sequence.intermittence Sequence.lean 120

Även oändligt många giltiga nya svar på dag tre, fem, sju och så vidare lämnar plats för en dag utan liv däremellan.

Identification.utterance Identification.lean 20

När försöken skiljer sig åt med bara ett intervall och identiska tidigare poster ger plats för olika nya svar, skickar det ofrånkomliga posten faktiskt något i det intervallet i minst ett försök.

Identification. earlier\_source Identification.lean 38

I detta deterministiska nätverk är det samma sak att kontrollera att tidigare poster stämmer överens i hela nätverket som att kontrollera bara de tidigare posterna vid den gemensamma källan.

Identification.listed Identification.lean 46

Om endast personer på listan får skicka meddelanden, måste personen på den oundvikliga posten i intervallet mellan det nya svaret finnas på listan.

Identification.identify Identification.lean 54

Två intervaller ger nya svar. Om samma person innehar samma post hela tiden och bara en kandidat finns på båda listorna, kan vi identifiera den personen.

## 69

**Hur kan två tester identifiera B?**

Efter det allmänna argumentet för att identifiera en person kontrolleras tre fasta kandidater en efter en. En lista visar vilka som är berättigade. Vi måste fortfarande fastställa vem som agerade.

Identification.named\_date Identification.lean 63

Använd nätverket och de två svaren för att identifiera den gemensamma posten och den person som innehar den. Lägg till bekräftad död, inget liv på dag två och den personliga talregeln för att fastställa en första återkomst på dag tre.

Identification. named\_series Identification.lean 81

Kräv också ett test för nya svar i varje intervall från dag tre. Därefter fortsätter livet för samma person som identifierats i de två listorna.

Lists.overlap Lists.lean 38

Endast B kan vara med på listan över berättigade personer under båda perioderna.

Lists.not\_single Lists.lean 41

Varje lista har två olika berättigade personer. Ingen av dessa listor identifierar en enda kandidat.

Lists.past Lists.lean 46

Experimentet med tre personer använder aldrig information som kommer först senare.

Lists.laws Lists.lean 56

Den här kabeldiagrammet för tre personer uppfyller alla villkor för överföring.

Lists.pin Lists.lean 69

I denna anordning, när en mänsklig post skickar en signal, identifierar ledningen Bs post och den tid som tilldelats den försöket.

Lists.access Lists.lean 79

Varje personlig utmatning från enheten uppfyller kraven för berättigande vid den tidpunkt då den uppstår.

Lists.personal Lists.lean 84

Med B som ansvarig hela tiden sker varje mänsklig utgång från enheten medan den ansvariga personen lever.

Lists.before Lists.lean 89

I exemplet var B vid liv tidigare, död på dag ett och fortfarande död på dag två.

## 70

**Att ta tur till tur som ett motexempel till den tidigare definitionen av tid**

Kolla exemplet med tre personer först, och jämföra sedan livets kalender med föregående bok. Jämförelsen omfattar de tidigare tolkningarna separat.

Lists.repeated Lists.lean 92

I varje intervall från den tredje dagen och framåt kan vi finna två rättegångar med identiska historier fram till den punkten och olika svar efteråt.

Lists.realized Lists.lean 110

I vårt exempel hittar vi en unik första oundviklig post och identifierar B som dess innehavare. Vi kan fastställa att B återvänder till livet på dag tre och förblir vid liv på dag fyra.

Lists.continued Lists.lean 116

Samma experiment med tre personer uppfyller också villkoren för att fortsätta testet varje dag. Detta innebär att livet fortsätter från den tredje dagen och framåt.

Lists.relay Lists.lean 124

Låt A och C ta tur. En levande, auktoriserad person skickar fortfarande varje meddelande, medan B kan förbli död hela tiden.

Comparison.exact17 Comparison.lean 28

Enligt den tolkning som antogs i föregående bok motsvarar punkt 17 en första återkomst till livet enligt människans natur på den tredje dagen.

Comparison.transport17 Comparison.lean 36

När vi har matchat personen och dödsdagen uttryckligen, så antyder punkt 17 i föregående bok och den första återkomsten på dag tre i den nya kalendern varandra.

Comparison.pattern17 Comparison.lean 41

Den föregående boken kräver redan att livet fortsätter. När punkt 17 gäller, så bestäms tillståndet för varje dag efter döden.

Comparison.projection Comparison.lean 56

Jämför bara livets kalender med dödens dag. En kalender som passar punkt 17 kan också passa ett exempel från föregående bok där alla 31 punkter passar. Detta resultat gäller bara den kolumnen.

Comparison.instantiates Comparison.lean 68

Exemplet med fortsatt livslängd från dag tre stämmer överens med tidskolumnen i en modell i föregående bok som uppfyller alla 31 punkter.

## 71

**Jämförelse med punkt 17 i föregående volym**

Kolla bara livskalendern från dödens dag. Vi måste fortfarande tillhandahålla de andra villkoren i föregående bok separat.

Comparison.never Comparison.lean 73

Kalendern med ingen återkomst till livet kan inte passa punkt 17 i föregående bok.

Comparison.old\_independent Comparison.lean 77

Samma inspelade meddelande och person får plats i två kalendrar. Den ena matchar tidskolumnen i det fullständiga tidigare exemplet. Den andra misslyckas till och med punkt 17.

Comparison. fresh\_independent Comparison.lean 87

Även när ett nytt svar och en verklig återkomst till livet efter döden har fastställts, kan det första datumet variera. En kalender uppfyller de tidigare tidsvillkoren och en annan misslyckas med dem.

Comparison.alternative Comparison.lean 102

När vi har matchat personen och tiden, bekräfta frånvaron av liv på dag två och ett nytt personligt svar på dag tre. Punkt 17 följer sedan under den tidigare behandlingen.

Comparison.nonvacuous Comparison.lean 111

En giltig uppsättning data uppfyller verkligen dessa extra krav tillsammans. Slutsatsen gäller utan någon motsägelse mellan villkoren.

Comparison.complete\_time Comparison.lean 121

Med nya svar varje dag och de andra kraven på plats kan kalendern passa en komplett tidigare modell. Det tidigare exemplet fyller fortfarande de andra kolumnerna.

Comparison.gaps\_matter Comparison.lean 132

Även med en första återlämning på dag tre, misslyckas kalendern med luckor mellan varvdagar av svar med det tidigare kravet på kontinuitet. Det kan inte passa den fullständiga tolkningen av punkt 17.

Comparison.read\_day Comparison.lean 143

Välj vilket startdatum och vem som helst. Med en äkta matchning mellan kalendrarna, kan vi kontrollera påståendet om den första återvändande över dem.

## 72

**Tillbaka till antagandet att något finns**

I alla icke-tomma domäner kan vi fylla i två motsatta livskalendrar om de andra matematiska villkoren lämnar kalendern fri.

Comparison.named\_route Comparison.lean 150

Vi lämnar öppet vilken roll som är avgörande. Från nätverket, de två förteckningarna över kvalifikationer och det nya svaret, får vi reda på vem som tar på sig uppgiften och att den första återhämtningen sker på den tredje dagen. Att identifiera den här personen med personen i föregående volym kräver ett separat argument.

Comparison.three\_people Comparison.lean 161

Exemplet med tre personer ger en kalender som överensstämmer med punkt 17 i föregående volym. Datumen radar upp sig. Vi har ännu inte fastställt att personen i experimentet är den historiske Jesus.

Comparison.no\_name\_rescues Comparison.lean 171

I ett exempel där ingen lever igen efter döden, kan inte ens ett fritt val av namn och datum efteråt ge oss en matchning för punkt 17.

Comparison.necessary\_part Comparison.lean 186

Om kalendern över en persons död och liv passar en komplett modell från föregående volym, passar den också punkt 17 i den modellen.

Comparison.arbitrary\_name Comparison.lean 197

Välj vilken kandidat som helst. Vi kan få två kalendrar att överensstämma under dag två. Därefter stämmer den ena med tidsspalten i det fullständiga föregående exemplet och den andra misslyckas med punkt 17 för alla.

Comparison.free\_background Comparison.lean 216

Varje ytterligare bakgrund med ett icke-tomt exempel som lämnar livets kalender fri tillåter fortfarande dessa två motsatta kompletteringar.

Comparison. from\_bare\_existence Comparison.lean 224

En icke-tom domän ensam garanterar varken att någon dör och återvänder som punkt 17 kräver eller utesluter en kalender som passar det fulla tidigare exemplet.

Sidor · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Tillvarons inre struktur](book-3-1.md#1)

[Läsguide](README.md) · [Läs tillsammans (5)](lessons.md) · [Bibelställen (66)](scripture.md) · [Bibelfrågor (265)](questions.md) · [Antaganden (144)](premises.md) · [Slutsatser (49)](claims.md)
