# Credo · 3 · Tillvarons inre struktur · 81–92

[Läsguide](README.md) · [Läs tillsammans (5)](lessons.md) · [Bibelställen (66)](scripture.md) · [Bibelfrågor (265)](questions.md) · [Antaganden (144)](premises.md) · [Slutsatser (49)](claims.md)

Svenska · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Språkindex](../../LANGUAGES.md)

> Texten innehåller maskinöversättningar och kan ha fel. Jämför texten med originalet innan du delar den eller använder den i undervisning. EN markerar avsnitt på engelska.

Sidnumren följer originalet. Se originalet för figurer, formler och experiment.

Sidor · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Utesluta omöjliga prover**

Tillräckligt starka premisser kan vara omöjliga att uppfylla. Vi kontrollerar också att åtminstone en maskin kan ge dessa avläsningar.

Evidence.sample\_of\_pattern Evidence.lean 11

Ta en fullständig kalender som stannar ja för alltid efter återhämtning. Varje ändlig del uppfyller från början de motsvarande observationskraven.

Evidence.possible Evidence.lean 14

För positiva k och m är den minsta gräns som tillåter provet k plus den minsta av m och 2.

Evidence.useful Evidence.lean 28

För att provtagningen ska vara möjlig och för att garantera en permanent återvinning, måste gränsen vara minst k plus 2 och strikt mindre än k plus m.

Evidence.least\_days Evidence.lean 33

Antag att den kända övre gränsen n är minst k plus 2. Det kortaste antalet ja-svar som ger en garanti är exakt n minus k plus 1 dag.

Evidence.every\_cut Evidence.lean 48

Oavsett hur många på varandra följande ja-svar vi ser, så länge som k plus m tillstånd är tillåtna har vi fortfarande ett mot-exempel till garantin.

Evidence.four Evidence.lean 53

Med fyra stater är både tvådagars och tre dagars körningar av ja möjliga. Endast den längre garanterar varaktighet.

## 82

**En heltalsklocka vi kan köra bakåt**

Klockan lägger till en för varje steg. Fixera noll och bevara både steget och startpunkten. Endast identitetsfunktionen kvarstår. Vi kan fortfarande ändra testet för att läsa klockan.

Shift.reversible Shift.lean 16

Att lägga till en i varje steg på heltalslinjen sammanfogar aldrig tillstånd och varje position har en föregångare.

Shift.forwards Shift.lean 19

Börja på noll på heltalslinjen och lägg till en varje dag. Dagens nummer matchar då det heltal som nås.

Shift.unbounded Shift.lean 26

Integerklockan besöker ett nytt tillstånd för alltid. Inga ändliga gränser täcker dess nåbara tillstånd.

Shift.commutant Shift.lean 32

Varje funktion från heltalsklockan till sig själv som bevarar sitt steg flyttar hela linjen med ett fast avstånd.

Shift.rigid Shift.lean 55

Om vi dessutom håller nollan fast måste även skiftet vara noll. Varje punkt stannar där den är.

Shift.without\_origin Shift.lean 60

Med ingen utsedd startpunkt ger en egenskap som är oförändrad under varje omnämning som bevarar steg samma svar på två punkter.

Shift.template Shift.lean 70

En heltalsklocka och ett fast prov kan producera ett avbrott av valfri längd följt av ett permanent ja.

Shift.alternative Shift.lean 77

Ett annat test håller med i det oändliga förflutna fram till den sista avbrottsdagen och säger sedan aldrig "ja" igen.

Shift.any\_horizon Shift.lean 91

Välj vilken sista observationsdag som helst. Vi kan alltid byta till ett test som håller med genom den dagen och går mörkt direkt efteråt.

Shift.unforced Shift.lean 103

Fixa heltalsklockan och startpunkten. Att ändra bara testet kan producera någon kalender från noll och framåt.

## 83

**Gömd information i början**

Använd samma omvändbara steg och samma fasta prov. Den här gången innehåller starttillståndet en omkoppling som de tidigare avläsningarna ännu inte har avslöjat.

Hidden.orbit Hidden.lean 18

I ett tillstånd som innehåller en växel ändrar ett steg endast tiden. Brytaren sitter kvar.

Hidden.reversible Hidden.lean 20

Även med omkopplingen inkluderad i fullständigt tillstånd kan vi spåra varje steg bakåt.

Hidden.state\_at Hidden.lean 25

Börja med att sätta omkopplingen i ett läge. Efter ett givet antal dagar når vi motsvarande datum med omkopplingen oförändrad.

Hidden.twin Hidden.lean 33

Båda switchinställningarna håller med under hela det förflutna genom den sista dagen av avbrott. Efteråt ger den ena ett permanent ja och den andra ger aldrig ja igen.

Hidden.both\_gaps Hidden.lean 50

Båda utgångspunkterna passar verkligen in på det inledande ja och det efterföljande avbrottet. Premisserna är konsekventa.

Hidden.two\_outcomes Hidden.lean 54

Under samma regel och test ger den ena utgångspunkten så småningom ett evigt ja, medan den andra aldrig ger ett nytt ja.

Hidden.same\_full\_state Hidden.lean 61

Om de fullständiga tillstånden vid två tillfällen verkligen stämmer överens, stämmer avläsningarna efter ett lika antal ytterligare steg också överens.

Hidden.externally\_distinct Hidden.lean 67

Ingen översättning kan bevara både det dagliga steget och läsningen medan den tar den första utgångspunkten till den andra.

## 84

**En nedre gräns på de två vägarna tillsammans**

En kalender återhämtar sig permanent i tid. En annan samtycker genom cutoff men senare misslyckas att matcha. Räkna alla distinkta stater besöks av de två vägarna tillsammans.

Diverge.mismatch Diverge.lean 16

Om två poster på en maskin börjar lika, kan en tidigare mörk plats inte dela sitt tillstånd med en senare observerad plats på den andra vägen. För den inledande platsen kontrollera nästa läsning också.

Diverge.bad\_segment Diverge.lean 34

På den väg som kommer att misslyckas senare måste varje tillstånd från noll upp till men exklusive det sista kända ja vara distinkt.

Diverge.aligned Diverge.lean 41

Om banorna möts vid motsvarande tidpunkter eller om den misslyckade vägen förenas med den permanenta delen av den andra vägen för tidigt, kan de inte avvika så som krävs.

Diverge.apart Diverge.lean 53

Ingen av de första k plus 2-staterna på vägen till permanent återhämtning kan delas med de första k plus m-staterna på den andra vägen.

Diverge.cost Diverge.lean 63

Lägg ihop de två separata staterna. En maskin måste ha plats för minst två gånger k plus m plus 2 tillstånd.

## 85

**Kan samma maskin rymma två framtider?**

Samma linje med en slutpunkt, två startpunkter och en uppsättning avläsningar. Att ha sett åtminstone ett tecken på återhämtning är viktigt här.

Common.offset Common.lean 17

Låt två pekare följa samma raka linje. Den ledande pekaren börjar vid k plus m och slutar vid den sista platsen.

Common.persistent Common.lean 27

Från den ledande utgångspunkten får vi exakt k mörka hål följt av permanent ljus.

Common.early Common.lean 36

Från den sista utgångspunkten kan avläsningarna matcha den första vägen genom hela provet, förutsatt att vi redan har observerat viss återhämtning.

Common.extinguished Common.lean 45

En plats efter den sista observationen ger den efterföljande pekaren ett nej igen.

Common.witness Common.lean 53

Under samma regel och tolkning ger dessa två utgångspunkter verkligen den nödvändiga oenigheten.

Common.budget Common.lean 62

En linje med två gånger k plus m plus 2 stater har plats för båda vägarna.

Common.sharp Common.lean 72

När vi har observerat återhämtning, kan en delad maskin producera denna oenighet exakt när den har minst två gånger k plus m plus 2 stater.

Common.against\_known Common.lean 78

Antag att vi vet att en utgångspunkt ger permanent återhämtning och det totala antalet stater faller under tröskeln för oenighet. En annan utgångspunkt som matchar provet måste också passa in i hela kalendern.

Common.seven\_or\_eight Common.lean 85

Efter två dagar av nej följt av två observerade dagar av ja, kan sju delade stater inte rymma båda framtiderna. Åtta kan.

## 86

**När vi ännu inte har sett en enda återhämtning**

Behandla m lika med noll separat. Konstruktionen på föregående sida behöver en positiv m.

Before.disjoint Before.lean 9

Innan vi har sett någon återhämtning, kan de två första platserna i den andra vägen också inte dela de första k plus 2 stater som behövs av den permanenta vägen.

Before.cost Before.lean 32

Räkna båda utgångspunkterna tillsammans. Denna tvetydighet kräver minst k plus 4 fullständiga tillstånd.

Before.on\_time Before.lean 62

I det extra exemplet tar start från noll oss till slutpunkten i tid och lämnar oss där.

Before.waits Before.lean 72

Den andra pekaren startar vid k plus 2 och flyttar först till ett speciellt vänteläge.

Before.range Before.lean 77

Om den aldrig släpps, förblir den andra pekaren i väntetiden från det första steget och framåt.

Before.later Before.lean 87

Om den släpps, ansluter den andra pekaren sig till den ursprungliga vägen till slutpunkten ett steg för sent.

Before.different Before.lean 98

De två inställningarna för frisläppande ger den andra pekaren antingen inga fler ja-svar eller en återkomst en dag senare än planerat.

Before.witness Before.lean 110

Båda exemplen på oenighet, en dag för sent och ingen återkomst alls, använder bara k plus 4 stater.

Before.zero\_boundary Before.lean 139

Innan vi ser någon återhämtning, den exakta nedre gränsen för en modell med oenighet är k plus 4.

Before.all\_lengths Before.lean 147

Innan det första nya ja, är den nedre gränsen k plus 4. När vi ser ett nytt ja blir det två gånger k plus m plus 2.

## 87

**Varje läsning från och med nu**

En maskin har en startpunkt, ett steg och ett test för att läsa den. Två tillstånd kan särskiljas om de ger olika avläsningar en dag i framtiden.

Observer.suffix Observer.lean 27

Börja spela in igen vid det tillstånd som uppnåtts efter n steg. Vi läser den del av den ursprungliga posten från slot n och framåt.

Observer.shift Observer.lean 32

Ta ett steg från ett givet tillstånd och börja sedan läsa. Detta släpper exakt den första posten från den ursprungliga posten.

Observer.preserves Observer.lean 38

En översättning som bevarar steg och avläsningar bevarar också alla framtida avläsningar från varje tillstånd.

Observer.agreement Observer.lean 44

Matcha utgångspunkterna också och hela kalendrarna före och efter översättningen överensstämmer.

Observer.route Observer.lean 48

En översättning som bevarar början och steget matchar de fullständiga staterna som de två sidorna besöker varje dag.

Observer.one\_route Observer.lean 52

Om varje tillstånd kan nås från början, kan högst en översättning bevara utgångspunkten, steget och avläsningarna.

Observer.into\_reduced Observer.lean 58

Antag att alla stater på båda sidor är nåbara och att framtiden skiljer stater på mottagarens sida. Samma uppteckningar ger en unik översättning som omfattar hela detta system.

## 88

**Hur kan vi eliminera skillnader som vi inte kan se?**

Ersätt varje tillstånd med hela framtida post som börjar där. Olika register ger det minsta antalet distinkta tillstånd vi behöver, även om vissa interna tillstånd kan förbli dolda.

Minimal.reconstruction Minimal.lean 10

Två maskiner med alla överflödiga tillstånd borttagna ger exakt samma post när det finns en unik matchning av deras hela strukturer.

Minimal.path Minimal.lean 34

Ta de återstående delarna av en kalender som stater. Efter n steg har vi den del som börjar vid plats n.

Minimal.actual Minimal.lean 44

En maskin byggd av de återstående delarna läser upp den ursprungliga kalendern dag för dag.

Minimal.reduced Minimal.lean 50

Var och en av dessa delar kan nås, och två olika delar ger olika avläsningar vid någon tidpunkt.

Minimal.compress Minimal.lean 62

Om varje tillstånd i den ursprungliga maskinen kan nås, finns det ett unikt sätt att kartlägga det på maskinen med bara distinkta fortsättningar.

Minimal.tails Minimal.lean 67

Den reducerade maskinen har högst n tillstånd exakt när två av de första n plus 1 fortsättningarna är överens.

Minimal.lower Minimal.lean 74

Varje övre gräns för de nåbara tillstånden för en maskin som producerar samma kalender måste täcka det reducerade maskinens antal tillstånd.

Minimal.exact\_memory Minimal.lean 79

Kan vi skapa kalendern med högst n tillstånd? Vi behöver bara kontrollera om den standardmaskin som byggs från de möjliga fortsättningarna passar inom det begränsningen.

Minimal.price Minimal.lean 86

För permanent återhämtning efter k på varandra följande mörka öppningar med positivt k behöver den reducerade maskinen exakt k plus 2 tillstånd.

Minimal.invisible Minimal.lean 95

Samma kalender kan komma från en ändlig serie steg eller från en heltalsklocka som besöker nya positioner för evigt.

## 89

**Vilken ledtråd till identitet kan kalendern ge oss?**

Den första positionen har redan identifierats på ett oberoende sätt. När du letar efter det andra, skilja på att testa bara ett begränsat urval från att veta i förväg att någon passar hela kalendern.

Identify.source Identify.lean 14

Om den kända matchningen för den första personen måste förbli fast, måste källan till en distinkt andra position vara en annan kvalificerad person.

Identify.one\_match Identify.lean 19

Med tre på varje sida och den första redan identifierad, är hela matchen unik exakt när bara en av de andra två kvalificerar sig.

Identify.detect Identify.lean 48

När varje väg använder färre tillstånd än observationströskeln är en kandidat som passerar urvalet likvärdig med en unik matchning som passar hela kalendern.

Identify.known\_source Identify.lean 56

Anta att vi redan vet exakt en person passar hela kalendern och de två tillsammans har för få stater för att dölja en oenighet. Då är det bara den personen som kan passera provet.

Identify.zero\_known Identify.lean 63

Om vi ännu inte har sett återhämtning men fortfarande vet exakt en person passar, en kombinerad räkna under k plus 4 stater också låter oss identifiera den personen från provet.

Recognition.fits Recognition.lean 16

Ge de två kandidaterna utgångspunkter i samma system. Vi kan nu använda den kombinerade gränsen för två vägar i tre personers exempel.

Recognition.distinguishes Recognition.lean 25

I ett par olika vägar passar exakt en person i hela kalendern, men det ändliga urvalet kan inte identifiera den personen unikt.

Recognition.sharp Recognition.lean 39

Om vi vet exakt vilken person som passar in i hela registret, beror det exakta tillståndet som garanterar identifiering genom ändliga observationer på om vi redan har sett den första återhämtningen.

Recognition.demo\_small Recognition.lean 58

I demonstrationen besöker vägen från en persons utgångspunkt högst fyra fullständiga tillstånd.

Recognition.demo\_sample Recognition.lean 68

Bara en av de andra två personerna i demonstrationen säger nej de första två dagarna och ja från dag tre till dag fem.

Recognition. demo\_identifies Recognition.lean 75

I det exemplet, med tanke på den första personen och en distinkt andra position, bestämmer det finita urvalet en unik giltig tabell med matchningar.

## 90

**Den ursprungliga operationen i föregående volym och punkt 8**

Jämförelserna nedan importerar de två första böckerna separat. Här jämför vi den envärdiga operationen i den här boken med det tidigare genererande systemet och frågar om operationen ensam kan lösa tre namn.

Calibration.number Comparison.lean 14

De två böckerna uttrycker "exakt tre personer" på olika sätt. Om man kontrollerar varje del visar det sig att uttrycken är likvärdiga.

Calibration.generation Comparison.lean 23

Reflektions- och generationsförhållandena i den tidigare boken är tillräckliga för att dess parningsoperation ska uppfylla den här bokens krav på byten och godtycklig omnämning.

Calibration.all\_choices Comparison.lean 37

Ta operationen i den här boken och välj två olika personer som utgångspunkt och motsvarighet. Vi kan slutföra ett system som uppfyller de tidigare generationens villkor.

Calibration.forget\_origin Comparison.lean 50

Med fler än en person, lägg undan den tidigare utgångspunkten och reflektionen. Villkoren för den återstående operationen är exakt våra två regler.

Calibration.built\_in Comparison.lean 60

Den tidigare tolkningen omfattar generationsvillkoren per definition. Den drift den utför uppfyller automatiskt de nya reglerna.

Calibration.eight Comparison.lean 63

Punkt 8 i den föregående boken säger att Fadern, Jesus och den helige ande är skilda och tillsammans står för alla tre personerna i fråga.

Calibration.named\_points Comparison.lean 67

Under de roller som anges i punkt 8 ger det att tillämpa den ursprungliga operationen på Fadern och Jesus den återstående personen.

Calibration.every\_eighth Comparison.lean 76

När vi har bestämt vilka två personer i den nya modellen som matchar Fadern och Jesus, är den tredje matchen och hela bordet unikt.

Calibration.no\_second Comparison.lean 82

Identifiera bara fadern och två matchningar bevarar hela operationen. Den ena stämmer överens med en viss person med Jesus, den andra inte.

## 91

**Dagliga avläsningar i punkt 17**

Jämför bara kolumnen som registrerar människans liv från dödsdagen i den tidigare modellen. Dess tolkning kräver redan att livet fortsätter efter återhämtningen.

Calibration.Days.clock Comparison.lean 100

Räkna dödsdagen som den första dagen. Lägg till ett inledande ja till den gamla posten med ja från dag tre och framåt för att få det nya mönstret.

Calibration. Days.projection Comparison.lean 115

I kolumnen överensstämmer både med punkt 17 i föregående volym och med modellen för alla 31 poster, lägger man till det inledande jaget ger det en obruten körning av ja-svar som börjar exakt på den tredje dagen.

Calibration. Days.admissible Comparison.lean 121

Vissa fasta tester kan matcha en kalenderkolumn i den tidigare modellen tillsammans med dag noll exakt när det fullständiga tillståndet för dag två aldrig upprepas.

Calibration.Days.same\_law Comparison.lean 128

Förutsatt att de två första dagarna med noll är möjliga, kan den fasta regeln ändå inte tvinga alla tillåtna prov att passa in i kalendern i punkt 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Om ett steg aldrig sammanfogar stater och vi får kalendern inklusive dag noll och punkt 17, kan ingen ändlig övre gräns täcka staterna.

Calibration. Days.hidden\_state Comparison.lean 139

Enligt samma regel och test ger två omkopplingsinställningar identiska tidigare poster. En matchar kalendern för en modell som möter alla 31 punkter. Den andra missar till och med punkt 17 i kalendern.

Calibration.Days.enough Comparison.lean 148

Med högst fyra tillstånd ger vi en modell av alla 31 objekt som matchar den här kolumnen.

Calibration. Days.insufficient Comparison.lean 152

Fyrapositionsurrullen med ljuset på dag tre och fyra kan inte passa hela kalendern för den tidigare punkten 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Utan att vara bunden till tillstånd, tillåter någon ändlig serie av observerade ja-svar två fortsättningar. En matchar kolumnen och en misslyckas att matcha.

## 92

**Jämför identitet och kalender tillsammans**

Vi jämför fortfarande bara en identitet och en kalenderkolumn. Den tidigare modellen uppfyller alla 31 punkter. Andra uppgifter som motsvarar dessa två egenskaper behöver fortfarande oberoende grunder för alla 31.

Calibration.Joint.dated Comparison.lean 182

För en viss tidigare modell som redan uppfyller punkt 17 motsvarar detta bokens kalendermönster ett ja på dag noll och en överenskommelse dag för dag från döden och framåt.

Calibration. Joint.coordinate Comparison.lean 188

När vi har fastställt de tidigare kalendervillkoren, är jämförelsen av både den första personen och de dagliga avläsningarna likvärdig med det nya projektets villkor för att matcha två positioner.

Calibration. Joint.identification Comparison.lean 195

Om den tidigare modellen uppfyller alla 31 punkter och varje väg besöker högst fyra stater, ger en unik kandidat som passerar urvalet exakt ett sätt att matcha identiteten med den kolumnen.

Calibration. Joint.actual\_example Comparison.lean 201

Bland de tidigare modeller vi faktiskt sammanställde, har en unik match med vår demonstration på den första personen och en kalenderkolumn.

Calibration. Joint.same\_record Comparison.lean 210

Ändra den dolda omkopplaren för den valda kandidaten. Allas rekord genom dag två förblir desamma.

Calibration.Joint.detected Comparison.lean 222

Med en av tre personer som redan matchas till den första, kan en annan persons omkoppling ge en unik matchning till dessa två bitar av information i den tidigare modellen.

Calibration.Joint.nobody Comparison.lean 236

Med strömbrytaren avstängd misslyckas kalendern från dödsfallet och framåt punkt 17 i föregående bok för varje person vi kunde välja.

Calibration. Joint.all\_structure Comparison.lean 241

Håll tre personers operation, den första personen, regeln, testet och de två första dagarna fasta. En skillnad på dag tre kan lämna en sida med en unik match och den andra med ingen.

Sidor · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Några få antaganden och den kristna läran](book-4-1.md#1)

[Läsguide](README.md) · [Läs tillsammans (5)](lessons.md) · [Bibelställen (66)](scripture.md) · [Bibelfrågor (265)](questions.md) · [Antaganden (144)](premises.md) · [Slutsatser (49)](claims.md)
