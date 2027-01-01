# Credo · 2 · Van die bestaan tot Christus? · 41–72

[Leesgids](README.md) · [Lees saam (5)](lessons.md) · [Bijbelse tekste (66)](scripture.md) · [Bybelse vrae (265)](questions.md) · [Wat ons aanneem (144)](premises.md) · [Wat ons kan aflei (49)](claims.md)

Afrikaans · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Taalindeks](../../LANGUAGES.md)

> Hierdie vertaling is deur 'n rekenaar gemaak en kan foute bevat. Vergelyk hierdie vertaling met die oorspronklike voordat jy daaruit onderrig. Die Engelse teks verskyn waar 'n vertaling ontbreek.

Hierdie leesedision volg die oorspronklike bladsynommers. Kontroleer die oorspronklike vir diagramme, formules en eksperimente.

Bladsye · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Hoe sê ons "ten minste soveel"?**

Maak eers seker ons kan die vereiste aantal voorwerpe tel. Kombineer dan kleiner vrae in' n tabel met antwoorde volgens getal.

Equality.fill\_depth Spectrum.lean 43

Vra in opvolging vir meer verskillende voorwerpe voeg dieselfde aantal geneste kwantifiseerders.

Equality.makes\_space Spectrum.lean 50

Wanneer ons 'n gegewe aantal verskillende voorwerpe vind, kan geen korter lys hulle almal bevat nie.

Equality.fill\_correct Spectrum.lean 64

Gegewe 'n paar duidelike voorwerpe in die hand, kan ons die vereiste aantal vars vind presies wanneer die totale kapasiteit voldoende is.

Equality.atLeast\_correct Spectrum.lean 85

Die sin wat ons geskryf het vir "ten minste hierdie baie" spreek regtig 'n onderste grens aan die telling uit.

Equality.capacity Spectrum.lean 88

'n Kamer met 'n vasgestelde aantal sitplekke kan 'n groep sit presies wanneer die mense nie meer as die sitplekke is nie.

Equality.sharp Spectrum.lean 98

Om te toets of daar ten minste nog een voorwerp is, gee dit 'n verkeerde antwoord as jy een kort hou. In die algemeen kan ons nie die limiet op die tjek verlaag nie.

Equality.word\_ok Spectrum.lean 109

Skryf 'n program s ja of nee as 'n logiese sin behou sy antwoord.

Equality.yes\_branch Spectrum.lean 112

Wanneer die voorwaarde geld, het ons net die eerste van die twee antwoorde nodig.

Equality.no\_branch Spectrum.lean 117

Wanneer die voorwaarde misluk, het ons net die tweede antwoord nodig.

## 42

**Watter vrae is buite die taal self?**

Ons gebruik net eerste-orde logika, gelykheid en veranderlikes sonder verdere betekenis. Om name, kleure of verwantskappe by te voeg, vereis nuwe studie.

Equality.profile\_correct Spectrum.lean 126

Verander die antwoorde vir elke telling in 'n reeks vrae. Gebruik die finale antwoord weer vir elke telling bo die gekiesde limiet.

Equality.profile\_depth Spectrum.lean 140

Die vrae oor tel bly binne die gekies limiet op nes.

Equality.sizes\_only Spectrum.lean 153

In 'n taal met gelykheid alleen, kan elke sin met geen oop veranderlikes vervang word deur 'n kombinasie van drempels op die telling. Dit werk in eindige en oneindige domeine.

Equality.spectra Spectrum.lean 165

Lys die waarheidswaardes vir elke grootte wat by nul begin. Woorde wat slegs gelykheid gebruik, gee presies uitdrukking aan die lyste wat uiteindelik ophou verander.

Equality.formula\_fixed Spectrum.lean 189

Aangesien daar net een plek oor is om 'n voorwerp te identifiseer en geen bykomende name of verwantskappe bestaan nie, behou die hernoeming van alles die oordeel.

Equality. formulas\_cannot\_name Spectrum.lean 193

As 'n formule van hierdie soort presies een voorwerp kies, kan daar nie twee verskillende voorwerpe gewees het om mee te begin nie.

Equality.no\_parity Spectrum.lean 197

Geen enkele sin wat slegs gelykheid gebruik nie, kan toets of die grootte ewekansig is vir elke positiewe eindige grootte.

Equality.nat\_room Spectrum.lean 205

Hoeveel plekke ons ook spesifiseer, daar is genoeg duidelike natuurlike getalle om hulle te vul.

Equality.no\_finiteness Spectrum.lean 209

Enige sin wat gelykheid alleen gebruik wat in elke eindige nie-leë domein geld, geld ook in die oneindige domein van alle natuurlike getalle.

## 43

**Hier bestaan en oral bestaan**

Noodsaaklikheid is altyd relatief tot die moontlikhede wat ons erken. As ons iets hier vind, gee dit ons nie die reg om aan te neem dat elke geval nie leeg is nie.

Possibility.unavoidable Possibility.lean 21

Wanneer elke ding alles moet hê wat dit nodig het, is 'n geval nie leeg nie, presies wanneer die gemeenskaplike bron teenwoordig is.

Possibility.necessary\_iff Possibility.lean 25

Wanneer alle afhanklikhede gerespekteer word, is die gemeenskaplike bron teenwoordig in elke geval presies wanneer elke geval nie leeg is nie.

Possibility. one\_necessary\_source Possibility.lean 30

Kombineer die drie reëls vir 'n gemeenskaplike bron met twee voorwaardes op elke wêreld. Elke wêreld is nie leeg nie en bevat alles wat sy lede nodig het. Dan is een unieke bron oral teenwoordig.

Possibility. path\_characterization Possibility.lean 42

Elke lys wat die afhanklikhede respekteer en A insluit, moet B insluit presies wanneer ons afhanklikhede van A na B kan volg.

Possibility. robust\_necessity Possibility.lean 46

Van al die nie-leë lyste wat die afhanklikhede respekteer, is die gemeenskaplike bron alleen onontbeerlik vir elke lys.

Possibility. no\_modal\_shortcut Possibility.lean 59

Selfs met iets hier en 'n unieke bron in die diagram, laat een leë lys uitsluit enigiets wat oral teenwoordig is.

Possibility.shifting Possibility.lean 69

A en B neem beurte. Iemand is altyd teenwoordig, maar niemand is altyd teenwoordig nie.

Possibility. common\_by\_omission Possibility.lean 82

Veronderstel geen lys is leeg nie, ons kan die afwesighede van enige twee lyste kombineer, en een lys is eindig. Ten minste een persoon is nooit afwesig nie.

Possibility.endless\_loss Possibility.lean 106

Hou die opheffing van die beginpunt van die lys van heelgetalle. Elke lys is nie leeg nie en ons kan dit steeds vernou. Uiteindelik elke heelgetal val uit.

Possibility. indistinguishable\_doubles Possibility.lean 114

Twee mense kan altyd saam verskyn selfs wanneer al die reëls geld. Deurlopende teenwoordigheid alleen laat die uniekheid oop.

## 44

**As mense saam teenwoordig is, waarom is hulle getal nog onseker?**

As ons die lys so ver as moontlik verklein, toon dit net dat almal wat oorgebly het, altyd teenwoordig is. Ons moet nog steeds vra of enige twee van mekaar onderskei kan word.

Presence.minimum Presence.lean 23

As ons afwesighede kan kombineer en een eindige lys het, bevat 'n lys presies die mense wat altyd teenwoordig is.

Presence.iff\_minimum Presence.lean 49

Gegewe een eindige lys, kan ons enige twee stelle afwesighede kombineer presies wanneer 'n lys bestaan wat al die mense bevat en net die mense wat altyd teenwoordig is.

Presence.unique\_pattern Presence.lean 55

Die voorwaardes op die lyste verseker dat ten minste een persoon altyd teenwoordig is. Al hierdie mense het een voorkoms.

Presence.unique\_bearer Presence.lean 61

Die feit dat' n lys vereis word wat elke paar verskillende mense van mekaar skei, gee ons die verdere waarborg dat net een persoon altyd teenwoordig is.

Presence.joint\_room Presence.lean 72

In die voorbeeld waar een persoon is opsioneel en al die ander is altyd teenwoordig, kan ons die afwesighede van twee lyste te behou op 'n keer.

Presence.necessary\_room Presence.lean 80

In hierdie voorbeeld is almal behalwe die opsionele persoon altyd teenwoordig.

Presence.mem\_enum Presence.lean 92

Die eindige lys van getalle wat ons genereer sluit elke getal in die gespesifiseerde reeks in.

Presence.any\_size Presence.lean 103

Enige positiewe heelgetal kan die presiese aantal mense altyd teenwoordig wees. Selfs al verskil die lys, kan daardie mense dieselfde voorkoms hê.

## 45

**Hoe vorm individuele afhanklikhede 'n pad?**

Hier volg ons die pyle van resultate terug na voorwaardes. Die beëindiging van elke pad, die hereniging van takke en die verbinding van die diagram spreek elkeen 'n ander probleem aan.

Path.one Dependence.lean 20

'n Enkele direkte afhanklikheid is reeds 'n pad van afhanklikheid.

Path.append Dependence.lean 22

As jy A kan bereik en dan van A na B kan gaan, sal die twee paaie jou na B bring.

Path.along Dependence.lean 27

'n Eienskap wat langs elke rand bewaar word, word tot aan die ander einde van enige eindige pad bewaar.

Ground.pinned Dependence.lean 56

As ons van 'n punt af teruggaan sonder enige voorvereistes, lei dit ons net na daardie punt self.

Ground.bound Dependence.lean 61

As elke agteruitsoek eindig, kan ons van enige punt na een kom sonder verdere voorvereistes.

Ground.normal Dependence.lean 72

As elke agteruitgang eindig en elke vurk weer kan aansluit, bereik ons net een uiteindelike beginpunt van 'n gegewe plek af.

Ground.transport Dependence.lean 90

As elke agteruit soek eindig en takke weer kan aansluit, lei twee punte wat verbind is wanneer ons pylrigtings ignoreer, terug na dieselfde uiteindelike beginpunt.

Ground.one\_source Dependence.lean 100

'n Nie-leë netwerk, beëindiging van elke agteruitsoek, takke wat weer kan aansluit en 'n gekoppelde diagram waarborg 'n unieke gemeenskaplike bron.

Forks.without\_contact Forks.lean 11

Hou die beëindiging en die reël vir vurke, maar laat twee geïsoleerde punte toe. Ons kan die gemeenskaplike bron verloor.

Forks.without\_join Forks.lean 28

Hou verbinding en beëindiging maar laat een ding afhang van twee nie-verwante voorwaardes. Weereens kan ons die gemeenskaplike bron verloor.

## 46

**Kan 'n bron dit vir ewig uitskakel?**

Om uiteindelik dieselfde plek te bereik, verskil van al die paaie wat tot 'n einde kom.

Ground.near\_forward Dependence.lean 106

Enige roete wat ons langs die pyle kan volg, bly oop nadat ons die aanwysings uitgewis het.

Ground.near\_backward Dependence.lean 111

Vee die aanwysings uit en ons kan ook 'n roete langs die pyle in omgekeerde volg.

Ground.conditions Dependence.lean 116

Met 'n gemeenskaplike bron is daar geen geïsoleerde dele nie. Die takke van elke vurk kan by die bron ontmoet.

Ground.exact Dependence.lean 122

In 'n nie-leë netwerk waar elke agteruit soek eindig, is 'n unieke gemeenskaplike bron gelykstaande aan verbinding met elke vurk wat weer kan aansluit.

Ground.unique\_primitive Dependence.lean 126

Sodra ons 'n gemeenskaplike bron het sonder enige voorvereistes, is daar geen tweede onafhanklike beginpunt in die diagram nie.

Ground.rank Dependence.lean 129

As 'n vlak wat deur 'n natuurlike getal gemerk is, streng afneem met elke stap terug, moet die soektog beëindig word.

Forks.without\_stop Forks.lean 51

Elke getal hang af van 'n groter getal. Die diagram is verbind en takke kan ontmoet, maar ons bereik nooit 'n beginpunt nie.

Forks. termination\_not\_required Forks.lean 76

By elke stap kan ons reguit na nul gaan of aanhou om na groter getalle te gaan. Daar is nog steeds' n unieke gemeenskaplike bron, maar party paaie eindig nooit nie.

## 47

**Wat kan ons uit die verslae leer?**

Om 'n antwoord te kan soek, is net 'n korrespondensie nodig. Dit laat dit onbepaald of iemand geleer het om dit te gebruik of die uitkoms daarvan kan beheer.

Info.readable\_iff Information.lean 35

Ons kan 'n antwoord uit 'n sein alleen soek presies wanneer die antwoord dieselfde is in enige twee situasies wat daardie sein gee.

Info.complete\_iff Information.lean 45

'n Sein beantwoord elke ja-of-nee-vraag oor die proewe as en slegs as verskillende proewe altyd verskillende seine gee.

Info.propagate Information.lean 54

Veronderstel daar is een gemeenskaplike bron, elke agteruit soek eindig en insette bepaal laer resultate. Identiese rekords by die bron gee dan identiese rekords deur die hele netwerk.

Info.source\_criterion Information.lean 63

In hierdie deterministiese netwerk kan die bron al die proewe presies onderskei wanneer die rekords van die hele netwerk saam hulle kan onderskei.

Info.first\_difference Information.lean 71

As die netwerk verander en insette bepaal afgeleë resultate, kan net die bron verander terwyl al sy direkte insette bly vas.

Info.frozen Information.lean 83

Wanneer insette bepaal afgeleë resultate en elke agteruit soek eindig, die vasstelling van die gemeenskaplike bron vasstel die hele netwerk.

Info.powers Information.lean 87

As die sein elke geval onderskei, is dit gelyk aan die feit dat dit in staat is om dit op enige moontlike waarde te stel om enige bereikbare beskrywing van 'n geval te kan realiseer.

Info.signal\_not\_control Information.lean 96

Dieselfde vertoning onderskei twee situasies. Een kontroleerder kan beide kies en 'n ander kan net een kies. As jy die verskil sien, is dit nie 'n waarborg dat jy beheer het nie.

Info.internal\_limit Information.lean 106

As elke staat net een vraag kan kodeer, sal ten minste een ja-of-nee-vraag oor die state uit die lys ontbreek.

Info.two\_laws Information.lean 118

Twee punte met 'n enkele eenrigting afhanklikheid voldoen aan al drie voorwaardes. Pad eindig, takke kan weer saamtrek en die diagram is verbind.

Info.need\_local\_law Information.lean 129

Laat 'n stroomafwaartse punt toe om vanself te verander. Die bron kan vas bly terwyl die gekombineerde rekords nog steeds twee gevalle van mekaar kan onderskei.

## 48

**Hoe kan ons twee name verbind?**

Eerstens vereis ons konsekwente leidrade. Lees elke skakel van dieselfde persoon in enige rigting en volg die skakels een vir een langs 'n ketting.

Names.rev Names.lean 25

As 'n ketting van dieselfde persoon leidrade lei van A na B, lei dit ook van B na A.

Names.trans Names.lean 30

As die bewyse A met B verbind as dieselfde persoon, en ook B met C verbind op daardie manier, verbind dit A met C.

Names.same Names.lean 32

As elke leidraad betroubaar is, kan 'n ketting van hierdie leidrade steeds een persoon identifiseer.

Names.conflict Names.lean 40

As 'n betroubare verslag sê dat name van twee verskillende groepe na verskillende mense verwys, moet die mense in daardie groepe verskillend wees.

Names.card Names.lean 48

Twee name word deur dieselfdepersoonskakels verbind presies wanneer die lys name wat van elkeen bereik kan word, identies is.

Names.faithful Names.lean 55

Sonder konflik kan ons 'n ander persoon aan elke gekoppelde groep name toewys en al die leidrade bevredig.

Names.consistent Names.lean 59

Die toekenning van alle name aan mense is moontlik presies wanneer geen paar wat uitdruklik anders genoem word, ook deur dieselfde persoon skakels verbind word nie.

Names.equality Names.lean 65

Met konsekwente leidrade en geen beperking op die aantal mense nie, moet twee name na dieselfde persoon verwys slegs as 'n ketting van leidrade van dieselfde persoon hulle verbind.

## 49

**Wanneer kan ons 'n ander persoon uitskakel?**

Kan ons twee name saamvoeg? Vergelyk 'n soortgelyke vraag in die netwerk. As almal deur een persoon moet gaan, sluit dit ander suksesvolle spanne uit?

Names.fuse Names.lean 71

Sodra ons Bs getal vervang met As, het albei dieselfde getal.

Names.changed Names.lean 73

Wanneer ons net twee groepe getalle saamvoeg, moet enige voorheen verskillende getalle wat gelyk word, uit daardie twee groepe kom.

Names.can\_merge Names.lean 82

As daar geen aanduiding is dat die twee groepe verskillende mense noem nie, pas dit steeds elke bekende toestand toe as hulle as een persoon behandel word.

Names.inequality Names.lean 92

Met konsekwente leidrade moet twee name na verskillende mense verwys as en slegs as ten minste een leidraad tussen die twee groepe sê dat die mense anders is.

Names.undecided Names.lean 98

Met geen ketting van dieselfde persoon of bewyse van verskillende mense nie, kan ons een saak met een persoon en 'n ander met twee regstel.

Names.elimination Names.lean 104

As die lys werklik almal insluit en ons al die ander kandidate uitgesluit het, kan ons die een wat oorbly, identifiseer.

Network.aligns Network.lean 10

In die toetsnetwerk is die persoon wat besluit of die span alle roetes dek, die persoon wat elke roete na 'n openbare terminale moet deurgaan.

Network.one Network.lean 24

Merk beide terminale as mense ook. Daar is nog steeds net een persoon deur wie alle paaie moet gaan.

Network.both\_teams Network.lean 36

Dat een persoon alleen al die roetes kan dek. Die ander kan ook slaag deur albei terminale te dek.

Network.weaker Network.lean 44

Selfs met net een persoon op elke roete kan albei spanne in 'n afdeling slaag. Die twee vereistes verskil in krag.

## 50

**Deur watter punte moet elke roete gaan?**

Spesifiseer watter punte ons langs 'n pad mag gebruik. As daar 'n pad deur daardie streek is, kan ons bestudeer watter punte elke roete nodig het.

Route.start Routes.lean 19

'n Streek wat 'n volledige roete toelaat, moet sy beginpunt insluit.

Route.last Routes.lean 24

'n Streek wat 'n volledige roete toelaat, moet ook sy bestemming insluit.

Route.relax Routes.lean 29

Vergroot die streek en elke voorheen oop roete bly oop.

Route.prepend Routes.lean 34

Voeg 'n stap by die voorkant en sluit die nuwe beginpunt in die streek in om 'n langer roete te maak.

Route.append Routes.lean 38

Twee paaie wat mekaar in dieselfde streek ontmoet, vorm ook 'n pad in daardie streek.

Route.plain Routes.lean 43

Verwyder die beperkings op punte langs die pad en elke voorheen oop roete bly oop.

Route.paths Routes.lean 48

As 'n pad bestaan, kan ons dit volg wanneer elke punt toegelaat word.

Route.tails Routes.lean 53

Van elke punt langs' n toegelate roete kan ons na die oorspronklike bestemming daarvan gaan.

Route.trim Routes.lean 58

Die verwydering van punte wat nie bereik kan word vanaf 'n vorige beginpunt nie, behou hierdie deel van die roete deur die huidige beginpunt.

RouteOrder.closed Routes.lean 71

As die agteruitgang een stap op 'n slag moet eindig, kan die agteruitgang ten minste een stap op 'n keer ook nie vir ewig voortduur nie.

RouteOrder.lower\_of\_ne Routes.lean 80

Om van punt A na 'n ander punt B te kom, verg ten minste een stap.

RouteOrder.no\_loop Routes.lean 85

As elke terugslag eindig, kan geen positiewe aantal stappe ons terug na dieselfde plek bring nie.

## 51

**In watter volgorde moet ons deur hierdie punte gaan?**

Volg 'n boodskap van ontvanger terug na bron. As elke roete terug van B deur C gaan, dan is C nader aan die bron as B of is B self.

RouteOrder.antisym Routes.lean 89

Stel dat elke terugsoektog hoef te stop. As ons A terug kan spoor na B en B terug na A, moet hulle dieselfde posisie hê.

RouteOrder.minimal Routes.lean 95

Wanneer elke agteruit soek eindig, het enige nie-leë stel kandidaatpunte ten minste een wat ons kan terugvoer na geen ander kandidaat nie.

RouteOrder.self Routes.lean 108

Elke roete wat by 'n punt begin, sluit daardie punt in.

RouteOrder.endpt Routes.lean 109

Alle roetes na 'n gegewe bestemming sluit daardie bestemming in.

RouteOrder.transfer Routes.lean 111

As 'n vereiste punt verskil van die beginpunt, bly dit onvermydelik na enige eerste stap.

RouteOrder.below Routes.lean 114

As ons die bron kan bereik, kan ons ook elke punt bereik wat op al die paaie daarheen lê.

RouteOrder.comesAfter Routes.lean 117

Elke pad na die bron gaan deur A. Elke pad van A na die bron gaan deur B. So die oorspronklike pad moet ook deur B gaan.

RouteOrder.if\_children Routes.lean 120

Voordat ons die bron bereik, is 'n punt onvermydelik nadat elke moontlike eerste stap gedoen is, dit is reeds onvermydelik.

RouteOrder.compare Routes.lean 127

Die punte op elke roete van 'n gegewe plek na die bron het 'n volgorde. Minstens een van enige twee lê op elke roete van die ander na die bron.

RouteOrder.nearest Routes.lean 142

Van enige nie-leë groep gedeelde onvermydelike punte kan ons die een kies wat die naaste aan die bron is. Al die ander moet daardeur gaan om by die bron uit te kom.

## 52

**Wanneer impliseer 'n paarvergadering dat een persoon deurgaans teenwoordig is?**

Tel slegs punte gemerk as mense vooraf. Roetes kan 'n masjien deel sonder om 'n enkele persoon te deel.

Bottleneck.flip Bottleneck.lean 25

As die roetes van A en B 'n onvermydelike punt deel, ruil A en B dit.

Bottleneck.backwards Bottleneck.lean 29

As die punte op twee paaie nie oorvleuel nie, laat die ruil van die paaie hulle disjoint.

Bottleneck.consolidate Bottleneck.lean 35

Veronderstel elke moontlike volgende stap terug aan hierdie kant deel 'n onvermydelike persoon met die ander kant. Ons kan een persoon vind wat alreeds deur albei kante moet gaan.

Bottleneck.advance Bottleneck.lean 48

As die partye nie 'n onvermydelike persoon in gemeen het nie, kan 'n kant wat nog nie by die bron is nie ten minste een stap terug neem en daardie eiendom behou.

Bottleneck.lift Bottleneck.lean 55

Gestel twee roetes het geen mense nie. As die punt wat ons wil byvoeg deel geen persoon met die ander roete, kan ons veilig by te voeg dat stap.

Bottleneck.base Bottleneck.lean 63

Wanneer een einde reeds die bron is en die twee kante geen onvermydelike persoon deel nie, kan ons direk twee roetes kies wat geen mense deel nie.

Bottleneck.disjoint\_routes Bottleneck.lean 70

As elke agteruitsoek eindig, het twee kante sonder enige onvermydelike persoon in gemeen volledige roetes wat geen mense het nie.

Bottleneck.pair\_iff Bottleneck.lean 92

Elke paar roetes wat van die twee ontvangers af teruggespoor is, deel 'n persoon presies wanneer daar een persoon is wat geen kant kan vermy nie.

Bottleneck.common Bottleneck.lean 113

Gegewe 'n bron en 'n ontvanger, veronderstel elke agteruit soek eindig en elke paar volledige roetes deel 'n persoon. Onder die mense op elke roete is presies een die naaste aan die bron.

Bottleneck.from\_gate Bottleneck.lean 130

As een persoon op elke roete is, sal enige twee roetes natuurlik daardie persoon ontmoet.

Bottleneck.criterion Bottleneck.lean 133

Onder ons netwerk voorwaardes, toets of elke paar roetes deel 'n persoon is gelykstaande aan die toets vir 'n unieke gemeenskaplike boodskapper naaste aan die bron.

Bottleneck.failure Bottleneck.lean 139

As daar nie 'n persoon op elke roete deur die netwerk is nie, kan ons twee roetes kies wat geen mense deel nie.

## 53

**Verskil in wat ons ontvang, terug na die sender**

Sit al die ontvangers se boodskappe saam. As insette uitsette bepaal, lei 'n verskil in die uitsette terug na 'n verskil stroomop.

Transmission.trace\_change Transmission.lean 22

In 'n netwerk waar insette bepaal afgeleë resultate, verskillende rekords by die ontvanger laat ons 'n pad van verskille al die pad terug na die bron te spoor.

Transmission. carries\_difference Transmission.lean 40

As die afgeleë rekords twee proewe onderskei, moet die rekord by elke onvermydelike pos ook onderskei.

Transmission.clarity Transmission.lean 46

As die ontvangde rekords alle gevalle onderskei, onderskei die rekord by enige pos wat vir elke roete algemeen is, ook almal.

Transmission.source\_clear Transmission.lean 54

As die ontvangde rekords alle gevalle onderskei, onderskei die rekord by die bron ook almal.

Transmission.read\_together Transmission.lean 58

Onder hierdie omstandighede kan die bron en die gedeelde pos dieselfde ja-of-nee vrae oor die proewe uit hul rekords beantwoord.

Transmission.source Transmission.lean 91

Onder die volle netwerk voorwaardes is daar 'n enkele gemeenskaplike bron. Dit is in elke saak teenwoordig en die verslae daarvan onderskei alle verhore.

Transmission.channel Transmission.lean 97

Vir so 'n bron is daar presies een naaste menslike pos wat op elke roete voorkom. Dit is anders as die bron en onderskei net soveel beproewinge.

Transmission.combined Transmission.lean 104

Deur die twee argumente in een netwerk te bring, word beide die unieke gemeenskaplike bron en die gedeelde pos wat die naaste daaraan is, geïdentifiseer.

Transmission.no\_visibility Transmission.lean 111

As afgeleë rekords nie alle proewe kan onderskei nie, kan ons 'n voorbeeld gee waar die bron proewe onderskei wat die onvermydelike pos nie kan nie.

## 54

**Kombinasie van lyste van oneindig baie mense**

Begin met 'n algemene wiskundige metode. Voeg een persoon op 'n slag by en laat toe dat enige ketting van geneste lyste gekombineer kan word.

Chain.le\_self Chain.lean 26

Almal op 'n lys behoort aan daardie lys.

Chain.antisym Chain.lean 28

As albei lyste die ander bevat, noem hulle dieselfde mense.

Chain.trans Chain.lean 31

Almal op lys A is op lys B. Almal op lys B is op lys C. Almal op lys A staan dus op lys C.

Chain.member Chain.lean 34

Kombineer die mense van verskeie lyste en elke oorspronklike lys is in die gekombineerde lys vervat.

Chain.extend Chain.lean 50

Voeg 'n gekose persoon by hou almal reeds op die lys.

Chain.compareWith Chain.lean 52

Vergelyk enige stadium met 'n stadium wat voldoen aan die reël vir die toevoeging van een persoon op 'n slag. Die ander stadium pas óf daarin in óf bevat reeds die volgende stap.

Chain.tight Chain.lean 72

Elke stadium wat ons bou soos gespesifiseer voldoen aan die reël om een persoon op 'n slag by te voeg.

Chain.tower Chain.lean 102

Lys wat op die gespesifiseerde manier gekweek is, kan vergelyk word. Van enige twee moet die een die ander inhou.

Chain.top Chain.lean 108

Kies iemand nuut wanneer iemand ontbreek en laat geneste lyste gekombineer word. Ons kan uiteindelik almal insluit.

Chain.induction Chain.lean 120

Veronderstel 'n eienskap hou vir die leë lys, oorleef die toevoeging van enige persoon en oorleef die kombinasie van geneste lyste. Dan is dit vir almal se lys.

## 55

**Hoeveel beteken drie stemreëls saam?**

Meer ja-stemme kan nie seermaak nie. As jy elke stem omkeer, verander dit die uitslag. As jy die rye en kolomme eerste tel, gee dit dieselfde antwoord op elke vierkantige tafel.

Selection.endpoints Selection.lean 31

As meer ja-stemme nie kan seermaak nie en omkeer van alle stemme die uitslag omkeer, verloor eenparige verwerping en wen eenparige goedkeuring.

Selection.exclusive Selection.lean 36

Volgens hierdie twee reëls kan twee spanne sonder gedeelde lede nie die voorstel op hul eie doen nie.

Selection.no\_split Selection.lean 40

Wanneer al drie stemreëls geld, verloor twee spanne wat afsonderlik verloor ook saam.

Selection.chain\_limit Selection.lean 68

Neem 'n ketting van geneste verloor spanne van enige lengte. Die drie reëls waarborg dat selfs die gekombineerde span verloor.

Selection.single Selection.lean 86

Selfs met 'n oneindige aantal kiesers verseker die drie reëls dat iemand die voorstel met 'n enkele stem kan ondersteun.

Selection.individual Selection.lean 95

Gestel meer ja-stemme kan nie seermaak nie en om elke stem te keer, verander die uitslag. As een persoon alleen kan wen, moet die voorstel sonder daardie persoon verloor.

Selection.identity Selection.lean 106

As die uitslag van elke stem altyd ooreenstem met beide A se stem en B se stem, moet A en B dieselfde persoon wees.

Selection.exactly\_one Selection.lean 109

Saam gee die drie reëls 'n unieke beslissende stemgereg. Die resultaat stem altyd ooreen met daardie persoon se antwoord.

Selection.point\_laws Selection.lean 114

Om een besluitnemer vooraf te kies en daardie persoon se antwoord as die uitslag te neem, voldoen werklik aan al drie reëls.

Selection.as\_point Selection.lean 117

As 'n reël ooreenstem met een persoon se stem in elke stemming, is dit dieselfde funksie as om daardie stem direk te lees.

Selection.characterization Selection.lean 122

Die drie stemvoorwaardes saam is gelykstaande aan presies een kieser wie se stem altyd die uitslag bepaal.

Selection.no\_anonymous Selection.lean 132

Met twee verskillende mense kan ons nie al drie voorwaardes nakom en ook daarop aandring dat die uitruil van enige twee stemme nooit die uitslag verander nie.

## 56

**Wat kan verander as ons een reël laat vaar?**

Kontroleer die drie voorwaardes op klein voorbeelde. Vra dan afsonderlik of hulle almal saam kan help en elke persoon individueel kan help.

Choices.more\_mono Choices.lean 19

Wanneer 'n meerderheid van drie reeds stem, kan nog een stem vir ja nie 'n verlies veroorsaak nie.

Choices.more\_dual Choices.lean 25

As al drie stemme omgekeer word, sal die meerderheidsresultaat ook omgekeer word.

Choices.table\_result Choices.lean 33

Op dieselfde driepersoons- vierkanttafel wen die een wat die eerste ry-meerderhede kry en die een wat die eerste kolom-meerderhede kry, verloor.

Choices.without\_exchange Choices.lean 36

Die meerderheidsbesluit tussen drie voldoen aan die eerste twee reëls. Sonder die ry en kolom reël, hoef een persoon nie die uitslag te besluit nie.

Choices.without\_dual Choices.lean 46

Laat een ja-stem genoeg wees. Meer ja-stemme kan nie skade doen nie en rye en kolomme stem saam, maar om al die stemme te keer, kan die uitslag onveranderd hou. Geen enkele kieser hoef dit te besluit nie.

Choices.without\_mono Choices.lean 62

Neem altyd die teenoorgestelde van 'n spesifieke stem. Dit respekteer omkering en die volgorde van tel, maar meer ja-stemme kan seermaak. Die reël kopieer niemand se stem nie.

Choices.common Choices.lean 82

Gestel sukses vir almal saam volg die drie reëls en geen individuele begunstigde het twee losstaande suksesvolle spanne nie. Dieselfde persoon besluit dan oor die sukses van elke begunstigde.

Choices. joint\_can\_hide\_backups Choices.lean 99

Selfs wanneer almal se sukses saam van een persoon afhang, kan 'n spesifieke begunstigde ander helpers hê. Merk "almal saam" en "elke persoon" afsonderlik.

## 57

**Wie ontmoet ons op elke pad?**

'n Span slaag wanneer elke volledige roete ten minste een lid van die span ontmoet.

Cuts.increasing Cuts.lean 23

Wanneer 'n span al die oordragroetes dek, hou die byvoeging van mense elke roete gedek.

Cuts.presence Cuts.lean 28

Gegewe 'n ontvanger en 'n bereikbare bron, kan iemand elke roete alleen dek presies wanneer daardie persoon op elke roete is.

Cuts.all\_or\_none Cuts.lean 40

As 'n span misluk, moet die oorblywende mense slaag. Hierdie toestand is gelykstaande aan die vereiste dat elke paar roetes 'n persoon moet deel.

Cuts.sole Cuts.lean 61

Almal behalwe 'n gegewe persoon misluk selfs saam presies wanneer daar 'n roete is wat geen ander boodskapper ontmoet nie.

Cuts.exact\_person Cuts.lean 76

'n Span se sukses hang net af van of 'n spesifieke persoon presies aansluit wanneer elke roete daardie persoon ontmoet en ten minste een roete slegs daardie persoon ontmoet.

Cuts.dual\_point Cuts.lean 89

In 'n netwerk met 'n wortel waar agteruitgang altyd eindig, presies een kant van elke afdeling slaag as en slegs as iemand op elke roete is en die enigste persoon op ten minste een roete is.

Cuts.coincide Cuts.lean 103

Vir hierdie reëls oor die dek van roetes, as presies een kant in elke afdeling slaag, is al drie stemvoorwaardes reeds geldig.

Cuts.no\_second Cuts.lean 111

As presies een kant in elke afdeling slaag, kan twee verskillende mense nie elkeen alle roetes alleen dek nie.

## 58

**In staat en gewillig om te help**

Daar is twee maniere om 'n voucher te gebruik. Spesifiseer eers wat gedoen kan word en wat dit kos. Vergelyk dan die keuses onder verskillende maniere van telling.

Gift.singles Gift.lean 23

As name geen verskil maak aan die telling nie, moet enige twee uitkomste wat net een persoon bevoordeel, gelyke tellings hê.

Gift.strict\_iff Gift.lean 31

Gestel alle enkelvoud ontvangers tel ewe en om nog een persoon te help verbeter altyd die resultaat. 'n Alternatief is beter as om net een persoon te help wanneer dit ten minste twee mense help.

Gift.capacity Gift.lean 57

Volgens die stemregulasies, as elke persoon nie 'n onafhanklike rugsteundiens het nie, kan presies een deelnemer sukses vir almal alleen bring en is dit nodig deur elke suksesvolle span.

Gift.outcome Gift.lean 74

As die sleutel deelnemer almal alleen kan bevoordeel en kies om hul eie deel op te gee, is dit presies die ander mense wat bevoordeel word.

Gift.offered Gift.lean 78

Onder hierdie aannames oor vermoë en telling is daar 'n unieke sleutelpersoon wat hulle voordeel aan ander kan oordra. Die resultaat word net verbeter wanneer ten minste twee ander daarby baat vind.

Gift.still\_more Gift.lean 90

As 'n spesifieke persoon ekstra punte kry, kan die reël steeds gehandhaaf word dat alle huidige ontvangers behou word en nog een bygevoeg word, wat die resultaat verbeter.

Gift.reversal Gift.lean 101

Vir dieselfde twee gebruike van die voucher, kan ekstra gewig aan jouself gee om die voorkeur te keer terwyl elke ekstra ontvanger steeds waardeer word.

Roster.sample Roster.lean 10

Met genoeg verskillende voorwerpe op 'n lys, kan ons elke van 'n gegewe aantal etikette aan 'n ander voorwerp pas.

Roster.expand Roster.lean 25

As ons elke persoon in A met 'n ander persoon in B kan ooreenstem, dan het B plek vir ten minste soveel mense as A.

Roster.capacity\_of Roster.lean 29

As almal in 'n eindige stel afsonderlike sitplekke pas, is daar 'n presiese telling. Ons kan net soveel mense noem.

Roster.finite\_score Roster.lean 41

Vir enige eindige bevolking is daar 'n manier om te score wat name en belonings ignoreer om nog een persoon te help terwyl alle vorige ontvangers behou word.

Roster.test\_case Roster.lean 81

Gee drie mense dieselfde opsies om 'n voucher te gebruik. Twee maniere om 'n bykomende ontvanger te waardeer, kan steeds verskil oor die weggee van die voucher.

## 59

**Die tydsberekening van 'n boodskap en die lewensduur van die sender**

Twee proewe het identiese vroeë insette en verskillende latere antwoorde. Op die onvermydelike pos moet die persoon persoonlik praat terwyl hy lewe.

History.view\_iff History.lean 54

Twee rekords stem ooreen tot op 'n tyd wanneer hulle op elke oomblik op of voor daardie tyd ooreenstem.

History.causal History.lean 62

As insette tot elke keer bepaal resultate tot daardie tyd, die hele insette geskiedenis bepaal die hele resultaat.

History.lost\_signal History.lean 68

Op 'n pos wat gereserveer is vir 'n lewende persoon wat persoonlik praat, word geen boodskap uitgegee op 'n oomblik wanneer daardie persoon dood is nie.

History.silent History.lean 74

Gestel die vroeëre verslae stem ooreen, die persoon bly dood gedurende die latere interval en niemand kan 'n boodskap in sy plek stuur nie. Die rekords by die pos stem steeds ooreen in albei verhoor.

History.living\_window History.lean 85

As vroeëre insette ooreenstem, maar nuwe antwoorde verskil, en die verskil moet deur 'n pos gaan waar slegs 'n lewende persoon persoonlik kan praat, was daardie persoon ten minste een oomblik tussenin lewendig.

History.actual\_again History.lean 94

Verbind 'n bevestigde dood met 'n latere oomblik wanneer dieselfde persoon nog lewe. Dit gee die volgorde van lewe weer na die dood.

History.same\_bearer History.lean 101

Gestel die onvermydelike persoon het regtig gesterf. 'n Nuwe antwoord wat aan die vereistes vir persoonlike toespraak voldoen, dui daarop dat die persoon binne die gegewe tydperk weer lewend was.

History.next\_slot History.lean 110

As die tydsreeks tot net die volgende interval verklein, vind die betrokke aktiwiteit in daardie interval plaas.

History.fresh\_origin History.lean 117

In 'n netwerk waar stroomafwaartse punte nie sonder oorsaak kan verander of die toekoms kan sien nie, moet 'n verskil in nuwe antwoorde 'n nuwe verskil by die bron weerspieël.

## 60

**Toets van vooraf opgeneemde en lewendige antwoorde**

'n Terminaal verbind tot net een aflospos. As die bedrading verander word, kan die uitset onveranderd bly, en rekord alleen kan ons lei tot die onontkombare identifisering van die verkeerde persoon.

Relay.src Relay.lean 34

Met die bedrading in die relais eksperiment, elke punt lei terug na dieselfde bron wat afhanklik is van geen ander punt.

Relay.graph Relay.lean 43

Hierdie bedrading voldoen aan die drie voorwaardes. Deur die eindes agteruit te volg, kan takke weer bymekaarkom en die hele diagram is verbind.

Relay.gate Relay.lean 52

Die boodskapper verbind tot die terminale lê op elke volledige roete.

Relay.short Relay.lean 63

Vir elke terminale kan ons 'n volledige roete met net drie punte gee, die terminale, die persoon wat daarmee verbind is en die bron.

Relay.unique\_gate Relay.lean 69

Volg daardie kortste roete. Geen boodskapper anders as die een wat aan die terminale gekoppel is, kan op elke roete wees nie.

Relay.first Relay.lean 77

Hierdie boodskapper is die gemeenskaplike boodskapper die naaste aan die bron.

Relay.signal Relay.lean 91

Stuur 'n sein op die gekies tyd en die sein rekord onderskei die twee inset waardes.

Relay.echo Relay.lean 96

As ontvangs nie kan voorafgaan stuur en twee stuur logs ooreenkom tot 'n gegewe tyd, kan vertraagde aflewering nie 'n vroeëre verskil skep.

Relay.causalPast Relay.lean 106

Wanneer 'n boodskap gestuur word by of voor ontvangs, hierdie relais eksperiment gebruik geen insette voordat dit bestaan.

Relay.laws Relay.lean 117

As die stuur voorafgaan ontvangs of hulle gebeur saam, die relais eksperiment voldoen aan al die netwerk voorwaardes hier gelys.

## 61

**Hoe beïnvloed die tydsverskil ons oordeel?**

Gebruik interval 0 vir lewe voor die dood en interval 1 vir die dood. Vergelyk verduidelikings van 'n boodskap wat slegs in interval 2 ontvang is.

Relay.original Relay.lean 128

Die bron in die eksperiment is in elke geval teenwoordig en sy rekord onderskei alle gevalle.

Relay.channel Relay.lean 131

Die onvermydelike pos beslaan 'n ander punt as die bron en gee genoeg inligting om elke geval te onderskei.

Relay.chosen\_iff Relay.lean 135

'n Persoon is die eerste onvermydelike tussenganger wat ons soek as en slegs as die verbinding eintlik deur daardie persoon gaan.

Relay.timing Relay.lean 141

In hierdie eksperiment vereis 'n nuwe antwoord om na die oorspronklike afsny en ontvangs deur die nuwe sperdatum te stuur. Hierdie voorwaardes is ook voldoende.

Relay.involved Relay.lean 170

Elke menslike pos gee sy uitset op dieselfde tyd. Om te eis dat net die lewendes praat, is dus gelyk aan om te eis dat al hierdie mense lewend is wanneer hulle stuur.

Cases.died Cases.lean 26

Op albei kalenders was die persoon wat ons gekies het, vroeër lewend en op die eerste dag dood.

Cases.recovered Cases.lean 30

Op hierdie kalenders bepaal die oorgang na 'n latere terugkeer na die lewe presies of die uitverkore persoon weer lewe.

Cases.still Cases.lean 39

Op die kalender sonder enige terugkeer na die lewe bly daardie persoon van dag een af dood.

Cases.old Cases.lean 57

'n Rekord wat vooraf opgeneem is, laat die persoon toe om later weer te lewe of om vir ewig dood te bly. Albei gevalle pas by die eksperiment.

Cases.newTrial Cases.lean 62

Die alternatief waarin die persoon weer lewe en op daardie stadium 'n nuwe antwoord gee, voldoen ook aan al die voorwaardes.

Cases.late\_but\_old Cases.lean 67

Geen vertraging in die lewering van die vorige opname maak dit 'n nuwe antwoord in die sin van identiese vorige rekords gevolg deur verskillende antwoorde.

## 62

**Hoe werk 'n voorafgekiesde skrif?**

Stuur 'n nommer aan die begin. 'n Outomatiese stelsel gebruik dit om 'n antwoord te kies. Hierdie konstruksie laat enige soek tabel en laat sy werklike lewensvatbaarheid oop.

Archive.coding Archive.lean 38

As ons 'n gemeenskaplike formaatmerk op elke openbare rekord plaas, kan ons steeds sê watter oorspronklike inhoud dieselfde was.

Archive.key\_read Archive.lean 42

Gee elke toets sy eie getal. As jy dit een keer lees, kan jy die beproewinge onderskei.

Archive.read Archive.lean 47

As die openbare rekords van die begin af afsonderlik was, hou die toepassing van dieselfde publikasieformaat hulle afsonderlik.

Archive.key\_iff Archive.lean 51

In hierdie konstruksie kan twee verskillende proewe identiese geskiedenis by die bron of die sleutelpos hê net voordat die nommer gestuur word.

Archive.causal\_iff Archive.lean 67

Ons kan alle rekords betyds publiseer sonder om toekomstige inligting vroegtydig te gebruik presies wanneer verskillende proewe identiese uitsette het voordat die getal aankom.

Archive.laws Archive.lean 89

Wanneer die proewe duidelike rekords het en geen verskil maak voordat die getal aangekom het nie, voldoen ons stelsel aan elke vereiste vir die netwerk.

Archive.role Archive.lean 99

Die voorafbepaalde stelsel het nog steeds 'n geldige gemeenskaplike bron en 'n onvermydelike pos wat al die onderskeidende inligting oordra.

Archive.active Archive.lean 105

Solank almal nog lewe wanneer die nommer oorhandig word, respekteer latere outomatiese publikasie die reël dat mense net in persoon praat terwyl hulle nog lewe.

Archive.fresh\_iff Archive.lean 112

Met die korrekte tydsvolgorde verskyn 'n nuwe verskil presies wanneer die nommer na die oorspronklike afsnypunt uitgaan en die openbare rekords verskil volgens die nuwe sperdatum.

## 63

**Hoe lank het ons 'n openbare rekord nodig?**

Sonder 'n onafhanklike beperking op wanneer die skrif gekies is, kan ons elke openbare boodskap presies dieselfde hou en steeds teenoorgestelde uitkomste vir die lewe gee.

Archive.recordable Archive.lean 147

Gestel elke verhoor het 'n duidelike openbare rekord. As ons nommers aan die begin toeken, kan ons daardie presiese rekords lewer of die persoon later weer lewe kry of nie.

Archive.no\_public\_test Archive.lean 155

Laat die skrif vooraf gekies word en selfs 'n openbare rekord van enige lengte kan in twee teenoorgestelde lewenskalenders pas. Beide slaag die netwerktoetse.

Archive.compatible\_live Archive.lean 163

Party verslae wat eers later verskil, kan ook kom van' n persoon wat weer lewend geword het en dadelik antwoorde gee. Dit voldoen aan die voorwaardes vir 'n werklik nuwe antwoord.

Archive.remove\_duplicates Archive.lean 171

Behandel identiese openbare rekords as 'n enkele uitset. Elke oorspronklike verhoor kan steeds sy volledige rekord herstel.

Archive.nobody Archive.lean 184

In een verhaal van twee mense sterf een en bly dood terwyl die ander bly lewe. Niemand lewe weer na die dood nie.

Archive.stronger\_target Archive.lean 194

As ons vooraf reëlings toelaat, kan selfs' n rekord wat' n spesifieke persoonlike roete volg, nie enige sterker aanspraak waarborg wat vereis dat iemand weer ná die dood moet lewe nie.

Archive.existence\_only Archive.lean 202

As 'n eis vereis dat ten minste een persoon weer na die dood lewe, kan die blote bestaan van iets dit nie oor elke nie-leë domein en elke kalender van die lewe vestig nie.

Archive.both\_signs Archive.lean 209

In dieselfde nie-leë domein kan ons reël dat iemand weer lewe ná die dood of dat niemand dit doen nie.

Archive.all\_logs Archive.lean 217

As ons vooraf keuse van 'n skrif en onbeperkte soek tabelle toelaat, elke stel openbare rekords toelaat omgekeerde uitkomste vir die lewe. Dit sluit herhaalde rekords in.

## 64

**Wat kan dieselfde boodskap uitsluit?**

Die regstelling van die openbare rekord verskil van die regstelling van die volledige rekords op elke punt. Selfs laasgenoemde kan later in die lewe onstabiel laat.

Cases.fresh Cases.lean 70

Die voorbeeld van 'n antwoord ter plaatse voldoen aan die vereiste van identiese vorige rekords en verskillende nuwe antwoorde op dag twee.

Cases.same\_visible\_history Cases.lean 73

'n Vroeër opname en 'n antwoord ter plaatse kan dieselfde bedrading gebruik en identiese rekords op elke openbare terminale te alle tye gee.

Cases.output\_is\_sensitive Cases.lean 79

Selfs antwoorde wat twee verskillende insette akkuraat weerspieël, is moontlik vooraf opgeteken.

Cases.both Cases.lean 86

Fix die name, die roetes en alle boodskappe in die netwerk. Ons het nog steeds een kalender waar die persoon weer lewe en een waar die persoon nooit weer lewe nie.

Cases.even\_identified Cases.lean 94

Selfs al vervul dieselfde persoon die rolle van bron en boodskapper, laat die vroeëre opname nog steeds albei uitkomste vir die lewe toe.

Cases.strong\_independence Cases.lean 100

Al hierdie strukturele toestande tesame met 'n bevestigde dood waarborg nie 'n latere terugkeer na die lewe of voortgesette afwesigheid van die lewe nie.

Cases.stronger Cases.lean 108

As' n sterker aanspraak vereis dat die uitverkore persoon weer na die dood lewe, kan die toestande wat deur hierdie eksperimente gedeel word, ook nie daardie sterker aanspraak waarborg nie.

Cases.from\_existence Cases.lean 113

In hierdie model kan die blote feit van 'n nie-leë domein beslis nie eise stel wat selfs die sterker eksperimentele toestande nie kan vestig nie.

Cases.next\_life Cases.lean 120

Gestel net hierdie persoon kan persoonlik by die pos praat, die persoon is op dag een dood en 'n werklik nuwe antwoord verskyn op dag twee. Die persoon is op dag twee nog lewendig.

## 65

**Op watter dag word die persoon eers weer lewend gemaak?**

Toets 'n outomatiese antwoord, een persoon vul twee rolle en dieselfde rekords onder verskillende bedrading afsonderlik. Die datum het nog bewyse vir beide grense nodig.

Cases.realized Cases.lean 128

Ons kan 'n konkrete wiskundige voorbeeld van die voorwaardelike argument hierbo skryf. Die aanname is in ooreenstemming met mekaar.

Cases.machine Cases.lean 131

As 'n masjien toegelaat word om te antwoord nadat die persoon gesterf het, en selfs 'n werklik nuwe antwoord later gegee word, gee dit geen waarborg dat die persoon weer lewend was nie.

Cases.no\_identification Cases.lean 139

Hou die volledige eksperiment, die dood en die latere nuwe antwoord. Een persoon kan beide die bron en die pos invul, of twee mense kan hulle afsonderlik invul.

Cases. same\_records\_different\_gate Cases.lean 148

Hou die boodskappe op elke punt en verander net die bedrading. 'n Ander persoon kan die een word deur wie elke roete moet gaan.

Calendar.unique\_time Calendar.lean 19

Na een dood kan twee verskillende datums nie albei die eerste dag van sy opstanding wees nie.

Calendar.interval Calendar.lean 22

Om 'n eerste terugkeer op 'n gegewe dag te bepaal, sluit lewe in die tussenliggende tydperk uit en bevestig lewe teen daardie dag. Saam is dit ook genoeg.

Calendar.third\_iff Calendar.lean 34

Tel die dag van die dood as dag een. As die persoon op dag drie die eerste keer terugkeer, beteken dit presies dat hy op dag twee nog dood is en op dag drie nog lewe.

Calendar.date Calendar.lean 48

As die persoon elke vorige dag in die interval dood is en 'n nuwe antwoord wat die persoon vereis, op die sperdatum geverifieer word, kan ons die eerste dag terug na die lewe identifiseer.

Calendar.inclusive Calendar.lean 56

Kombineer dood, voortgesette afwesigheid van lewe op dag twee, 'n nuwe antwoord op dag drie en die reël wat 'n persoonlike antwoord in een netwerk vereis. Ons kry 'n eerste terugkeer op dag drie en 'n tyd van lewe na die dood.

## 66

**Hoe presies is 'n nuwe antwoord die dag?**

Hou die antwoorde vas en verander net die kalender van die lewe. Vind die inskrywings wat moet sê lewend en diegene wat leeg mag bly.

Calendar.dies Calendar.lean 73

Ongeag watter datum ons vir hierdie kalender kies, dag een is dood.

Calendar.when Calendar.lean 76

Op 'n kalender waar die lewe hervat en voortgaan vanaf 'n gegewe dag, is dit werklik die eerste dag van die lewe.

Calendar.test\_at Calendar.lean 84

As die persoon terugkeer teen die tyd van stuur en stuur teen die tyd van ontvangs, kan dood, persoonlike spraak en oordrag almal aan die voorwaardes in hierdie soort eksperiment voldoen.

Calendar.any\_time Calendar.lean 91

Hou die nuwe antwoord en alle stuur data vas. Die eerste herlewing kan op enige dag na dag een tot en met die dag van die antwoord plaasvind.

Calendar.fixed\_data Calendar.lean 98

Dieselfde antwoord op dag drie pas beide 'n terugkeer op dag twee en 'n eerste terugkeer op dag drie.

Calendar.actual\_third Calendar.lean 106

Een konkrete voorbeeld is die dood op dag een, geen lewe op dag twee, 'n nuwe antwoord op dag drie en 'n eerste terugkeer daardie dag. Hierdie toestande kan saam hou.

Coverage.sound Coverage.lean 26

'n Persoon kan slegs praat terwyl hy lewe vereis presies dat elke oomblik van persoonlike spraak onder die oomblikke van die lewe getel word.

Coverage.range Coverage.lean 31

Gegewe die tye wat bekend is dat daar lewe is en die omvang van moontlike lewe, lê die toegelate kalenders presies tussen daardie grense en sluit elke dag van persoonlike spraak in.

Coverage.extremes Coverage.lean 38

Wanneer die voorwaardes 'n oplossing het, gee beide die kleinste en die grootste moontlike stel dae lewende geldige kalenders.

Coverage.complete Coverage.lean 47

Ongeag hoeveel datums ons noem, om te kyk of die vereiste state op elke toegelate kalender hou, hoef ons net die twee uiterste kalenders te kyk.

## 67

**Hoe ver kan ons die rekord van bedrywighede uitbrei?**

Vergelyk dit met om elke interval te vra en om baie keer of selfs oneindig baie keer te vra.

Coverage.forced Coverage.lean 57

Aangesien daar geen ander wette oor die lewe is nie, is 'n dag gewaarborg om 'n dag van die lewe te wees presies wanneer die bestaande rekord of bevestigde persoonlike toespraak dit vereis.

Coverage.excluded Coverage.lean 61

Wanneer die beperkings saam pas, moet die persoon op 'n gegewe dag dood wees presies wanneer die toegelate lewensduur dit uitsluit.

Coverage.after\_iff Coverage.lean 65

Om te verseker dat iemand ten minste een keer ná 'n bepaalde dag lewe, moet 'n rekord of persoonlike toespraak ten minste een latere dag dwing om 'n dag van lewe te wees.

Coverage.finite\_limit Coverage.lean 74

As onafhanklike waarborge en persoonlike boodskappe op 'n eindige datum stop, kan ons altyd 'n latere dag sonder lewe byvoeg. Die voortgesette lewe vir ewig bly onbewys.

Sequence.earlier Sequence.lean 15

Wanneer die vroeëre verslae van twee proewe deurgaans ooreenstem, kan ons die grens vroeër skuif en die latere verskil in antwoorde bly steeds bestaan.

Sequence.forever Sequence.lean 21

Die dood, die voortgesette afwesigheid van lewe die volgende dag, 'n vereiste persoonlike rol en werklik nuwe antwoorde elke dag van dag drie af is genoeg om voortgesette lewe dag vir dag van dag drie af te vestig.

Sequence.past Sequence.lean 46

'n Stelsel wat net een sein op 'n gegewe tydstip in elke proef stuur, kan heeltemal op inligting wat reeds op elke oomblik beskikbaar is, werk.

Sequence.laws Sequence.lean 53

As al die toetse verskillende sein tye het, voldoen hierdie een-sein reëling aan die netwerk voorwaardes.

Sequence.base Sequence.lean 67

Selfs met een sein per proef, kan ons 'n gemeenskaplike bron en 'n onvermydelike pos hê wat al die inligting oordra.

## 68

**' n Voortdurende stroom van antwoorde en ' n voortgesette lewe**

Elke dag van dag drie af toets gee die sterkste waarborg oor tyd. Om die persoon te identifiseer, het ons nog twee oorvleuelende rekords van toestemming nodig.

Sequence.voice Sequence.lean 74

Hierdie proewe voldoen aan die persoonlike spraakreël as en slegs as elke spreker lewendig is op elke oomblik wanneer daardie persoon kan praat.

Sequence.ask Sequence.lean 84

Vergelyk 'n proef met 'n vroeëre sein met een met 'n latere sein. Ons kan 'n nuwe verskil opspoor wanneer die vorige sein uitgaan.

Sequence.repeated Sequence.lean 100

Reël die proewe sodat 'n sein elke dag moontlik is vanaf dag drie. Ons kan dan elke dag nuwe antwoorde toets.

Sequence.achieved Sequence.lean 106

Ons gee 'n konkrete voorbeeld van die vergadering van al die netwerk voorwaardes met die dood op dag een, geen lewe op dag twee en 'n toets vir nuwe antwoorde elke dag vanaf dag drie.

Sequence.intermittence Sequence.lean 120

Selfs oneindig baie geldige nuwe antwoorde op dae drie, vyf, sewe en so aan laat plek vir 'n dag sonder lewe tussenin.

Identification.utterance Identification.lean 20

Wanneer die proewe verskil deur net een interval en identiese vorige rekords plek maak vir verskillende nuwe antwoorde, die onvermydelike pos eintlik iets in daardie interval in ten minste een verhoor stuur.

Identification. earlier\_source Identification.lean 38

In hierdie deterministiese netwerk, is die verifiëring dat vroeëre rekords ooreenstem met die hele netwerk, gelykstaande aan die verifiëring van net die vroeëre rekords by die gemeenskaplike bron.

Identification.listed Identification.lean 46

As net gelys mense boodskappe kan stuur, moet die persoon by die onvermydelike pos in die interval van die nuwe antwoord op die lys wees.

Identification.identify Identification.lean 54

Twee intervalle gee nuwe antwoorde. As dieselfde persoon dieselfde posisie deurgaans beklee en net een kandidaat op albei lyste van geskikte persone is, kan ons daardie persoon identifiseer.

## 69

**Hoe kan twee toetse B identifiseer?**

Na die algemene argument vir die identifisering van 'n persoon, kyk drie vaste kandidate een vir een. 'n Lys vertel ons wie in aanmerking kom. Ons moet nog vasstel wie opgetree het.

Identification.named\_date Identification.lean 63

Gebruik die netwerk en die twee antwoorde om die gemeenskaplike posisie en die persoon wat dit beklee, te identifiseer. Voeg bevestigde dood, geen lewe op dag twee by en die persoonlike spraak reël om 'n eerste terugkeer op dag drie te bepaal.

Identification. named\_series Identification.lean 81

Verlang ook 'n toets vir nuwe antwoorde in elke interval vanaf dag drie. Dan volg die voortgesette lewe vir dieselfde persoon wat deur die twee lyste geïdentifiseer word.

Lists.overlap Lists.lean 38

Slegs B kan op die lyste van in aanmerking komende mense in albei tussenposes wees.

Lists.not\_single Lists.lean 41

Elke lys het twee verskillende persone wat in aanmerking kom. Geen lys alleen identifiseer 'n enkele kandidaat nie.

Lists.past Lists.lean 46

Die driepersoone-eksperiment gebruik nooit inligting wat eers later kom nie.

Lists.laws Lists.lean 56

Hierdie spesifieke bedrading diagram vir drie mense voldoen aan elke voorwaarde vir oordrag.

Lists.pin Lists.lean 69

In hierdie toestel, wanneer 'n menslike pos 'n sein stuur, identifiseer die bedrading B se pos en die tyd wat aan daardie toets toegeken is.

Lists.access Lists.lean 79

Elke persoonlike uitset van die toestel voldoen aan die kwalifiseringsvereistes op die oomblik dat dit plaasvind.

Lists.personal Lists.lean 84

Met B in beheer, word elke menslike uitset van die toestel gedoen terwyl die persoon wat verantwoordelik is, lewe.

Lists.before Lists.lean 89

In die voorbeeld was B vroeër lewendig, dood op dag een en nog steeds dood op dag twee.

## 70

**Om die beurt te neem as 'n teenvoorbeeld tot die vroeëre definisie van tyd**

Kyk eers na die voorbeeld van die drie persone en vergelyk dan die lewenskalender met die vorige boek. Die vergelyking impliseer die vorige interpretasies afsonderlik.

Lists.repeated Lists.lean 92

In elke interval vanaf die derde dag en daarna kan ons twee proewe vind met identiese geskiedenis tot op daardie stadium en verskillende antwoorde daarna.

Lists.realized Lists.lean 110

In die voorbeeld wat ons gebou het, vind ons 'n unieke eerste onvermydelike pos en identifiseer B as die houer daarvan. Ons stel vas dat B eers op dag drie weer lewendig word en op dag vier lewend bly.

Lists.continued Lists.lean 116

Dieselfde driepersoone-eksperiment voldoen ook aan die voorwaardes om die toets elke dag voort te sit. Dit bevestig dat die lewe vanaf die derde dag voortgesit word.

Lists.relay Lists.lean 124

Laat A en C om die beurt wees. 'n Lewende, gemagtigde persoon stuur steeds elke boodskap, terwyl B dood kan bly.

Comparison.exact17 Comparison.lean 28

Volgens die lees wat in die vorige boek aangeneem is, is item 17 gelykstaande aan' n eerste terugkeer na die lewe volgens die menslike natuur op dag drie.

Comparison.transport17 Comparison.lean 36

As ons die persoon en die dag van die dood uitdruklik ooreenstem, impliseer item 17 in die vorige boek en die eerste terugkeer op dag drie in die nuwe kalender mekaar.

Comparison.pattern17 Comparison.lean 41

Die vorige boek vereis reeds lewe om voort te gaan. As item 17 vas is, bepaal dit die toestand van elke dag na die dood.

Comparison.projection Comparison.lean 56

Vergelyk net die kalender van die lewe met die dag van die dood. Enige kalender wat item 17 pas, kan ook 'n voorbeeld uit die vorige boek pas waar al 31 items pas. Hierdie resultaat is slegs van toepassing op daardie kolom.

Comparison.instantiates Comparison.lean 68

Die voorbeeld met voortgesette lewe vanaf dag drie stem ooreen met die tydkolom van 'n model in die vorige boek wat aan al 31 items voldoen.

## 71

**Vergelyking met item 17 van die vorige volume**

Kyk net na die kalender van die lewe vanaf die dag van die dood. Ons moet nog steeds die vorige boek se ander voorwaardes afsonderlik verskaf.

Comparison.never Comparison.lean 73

Die kalender sonder enige terugkeer na die lewe kan nie item 17 in die vorige boek pas nie.

Comparison.old\_independent Comparison.lean 77

Dieselfde opgeneemde boodskap en persoon kan in twee kalenders pas. Een pas by die tyd kolom van die volledige vorige voorbeeld. Die ander een het nie eens item 17 nie.

Comparison. fresh\_independent Comparison.lean 87

Selfs wanneer 'n nuwe antwoord en 'n werklike terugkeer na lewe na die dood gevestig word, kan die eerste datum verskil. Een kalender voldoen aan die vroeëre tydsvoorwaardes en 'n ander nie.

Comparison.alternative Comparison.lean 102

Sodra ons die persoon en tyd ooreenstem, bevestig die afwesigheid van lewe op dag twee en 'n nuwe persoonlike antwoord op dag drie. Die volgende is punt 17 in die vorige lees.

Comparison.nonvacuous Comparison.lean 111

'n Geldige stel data voldoen regtig aan die ekstra vereistes saam. Die gevolgtrekking geld sonder enige teenstrydigheid tussen die voorwaardes.

Comparison.complete\_time Comparison.lean 121

Met nuwe antwoorde elke dag en die ander vereistes in plek, kan die kalender 'n volledige vroeëre model pas. Die vorige voorbeeld voorsien nog die ander kolomme.

Comparison.gaps\_matter Comparison.lean 132

Selfs met 'n eerste terugkeer op dag drie, die kalender met leemtes tussen alternatiewe dae van antwoorde nie die vorige vereiste van kontinuïteit. Dit kan nie die volledige lees van item 17 pas nie.

Comparison.read\_day Comparison.lean 143

Kies enige begin datum en persoon. As die kalenders ooreenstem, kan ons die bewering oor die eerste terugkeer na hulle toe verifieer.

## 72

**Terug na die aanname dat iets bestaan**

In enige nie-leë domein kan ons twee teenoorgestelde kalenders van die lewe invul as die ander wiskundige voorwaardes die kalender vrylaat.

Comparison.named\_route Comparison.lean 150

Ons laat dit oop watter rol die beslissende rol is. Uit die netwerk, die twee lyste van kwalifikasies en die nuwe reaksie, kan ons aflei wie die taak aanneem en dat die eerste herstel op die derde dag plaasvind. Om hierdie persoon met die persoon in die vorige deel te identifiseer, verg 'n aparte argument.

Comparison.three\_people Comparison.lean 161

Die voorbeeld met drie mense gee 'n kalender wat ooreenstem met item 17 in die vorige volume. Die datums is reg. Ons moet nog vasstel of die persoon in die eksperiment die historiese Jesus is.

Comparison.no\_name\_rescues Comparison.lean 171

In 'n voorbeeld waar niemand weer lewe ná die dood nie, kan selfs die vrye keuse van name en datums daarna nie vir ons 'n ooreenkoms met item 17 gee nie.

Comparison.necessary\_part Comparison.lean 186

As die kalender van 'n persoon se lewe en dood by 'n volledige model uit die vorige deel pas, pas dit ook by item 17 van daardie model.

Comparison.arbitrary\_name Comparison.lean 197

Kies enige kandidaat. Ons kan twee kalenders deur dag twee laat ooreenstem. Daarna pas een die tydkolom van die volledige vorige voorbeeld en die ander misluk item 17 vir almal.

Comparison.free\_background Comparison.lean 216

Enige bykomende agtergrond met 'n nie-leë voorbeeld wat die kalender van die lewe vrylaat, laat steeds die twee teenoorgestelde voltooiings toe.

Comparison. from\_bare\_existence Comparison.lean 224

'n Nie-leë domein alleen waarborg nie dat iemand sterf en terugkeer soos item 17 vereis nie, en sluit ook nie 'n kalender uit wat by die volledige vorige voorbeeld pas nie.

Bladsye · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Die innerlike struktuur van die bestaan](book-3-1.md#1)

[Leesgids](README.md) · [Lees saam (5)](lessons.md) · [Bijbelse tekste (66)](scripture.md) · [Bybelse vrae (265)](questions.md) · [Wat ons aanneem (144)](premises.md) · [Wat ons kan aflei (49)](claims.md)
