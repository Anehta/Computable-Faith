# Credo · 2 · Od existencie k Kristovi? · 41–72

[Sprievodca čítaním](README.md) · [Čítajte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Biblické otázky (265)](questions.md) · [Predpoklady (144)](premises.md) · [Čo môžeme uzavrieť (49)](claims.md)

slovenčina · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Index jazykov](../../LANGUAGES.md)

> Tento text bol preložený počítačom a môže obsahovať chyby. Skôr ako vyučujete, porovnávajte tento preklad s originálom. Anglický text sa objavuje tam, kde chýba preklad.

Toto čitateľské vydanie sa riadi pôvodnými číslami strán. Skontrolujte v origináli diagramy, vzorce a pokusy.

Stránky · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Ako sa hovorí "aspoň toľko"?**

Najprv sa uistite, že dokážeme spočítať požadovaný počet objektov. Potom zlúčte menšie otázky do tabuľky s odpoveďami podľa čísel.

Equality.fill\_depth Spectrum.lean 43

Ak sa postupne pýtame na viac odlišných objektov, pridáme rovnaký počet vnorených kvantifikátorov.

Equality.makes\_space Spectrum.lean 50

Keď nájdeme určitý počet objektov, žiadny kratší zoznam ich všetkých nezoberie.

Equality.fill\_correct Spectrum.lean 64

Ak máme v rukách niekoľko objektov, môžeme nájsť požadovaný počet čerstvých presne vtedy, keď celková kapacita postačí.

Equality.atLeast\_correct Spectrum.lean 85

V vety, ktorú sme napísali pre "aspoň toto množstvo" sa skutočne vyjadruje spodná hranica počtu.

Equality.capacity Spectrum.lean 88

V miestnosti s pevným počtom miest sa môže usadiť skupina presne vtedy, keď ľudí nie je viac ako miest.

Equality.sharp Spectrum.lean 98

Ak chcete otestovať, či je ešte aspoň jeden objekt, zastavenie jedného krátkeho dá nesprávnu odpoveď. Vo všeobecnosti nemôžeme znížiť limit na šeku.

Equality.word\_ok Spectrum.lean 109

Napísanie programu áno alebo nie ako logickej vety zachováva odpoveď.

Equality.yes\_branch Spectrum.lean 112

Ak je podmienka splnená, potrebujeme len prvú z dvoch odpovedí.

Equality.no\_branch Spectrum.lean 117

Keď podmienka zlyhá, potrebujeme len druhú odpoveď.

## 42

**Ktoré otázky presahujú samotný jazyk?**

Používame len logiku prvého rádu, rovnosť a premenné bez ďalšieho významu. Pridanie mien, farieb alebo vzťahov si vyžaduje nové štúdium.

Equality.profile\_correct Spectrum.lean 126

Prečítajte si odpovede na každý počet do sekvencie otázok. Pri každom počte nad zvolený limit použijte opäť poslednú odpoveď.

Equality.profile\_depth Spectrum.lean 140

Otázky o počte zostávajú v rámci zvoleného limitu hniezdenia.

Equality.sizes\_only Spectrum.lean 153

V jazyku s rovnosťou môže byť každá veta bez otvorených premenných nahradená kombináciou prahov na počte. Funguje to v konečných a nekonečných oblastiach.

Equality.spectra Spectrum.lean 165

Uveďte pravdivé hodnoty pre každú veľkosť začínajúc od nule. Vyrovnania, ktoré používajú iba rovnosť, vyjadrujú presne tie zoznamy, ktoré sa nakoniec prestanú meniť.

Equality.formula\_fixed Spectrum.lean 189

Keď zostáva len jedno miesto na identifikáciu objektu a žiadne ďalšie mená alebo príbuzní, menovanie všetkého zachováva rozsudok.

Equality. formulas\_cannot\_name Spectrum.lean 193

Ak takýto vzorec vyberie presne jeden objekt, nemôžu existovať dva odlišné objekty.

Equality.no\_parity Spectrum.lean 197

Žiadna jediná veta, ktorá používa len rovnosť, nemôže otestovať, či je veľkosť párna pre každú kladnú konečnú veľkosť.

Equality.nat\_room Spectrum.lean 205

Hoci je veľa miest, ktoré určíme, je tam dosť odlišných prirodzených čísel, aby ich zaplnili.

Equality.no\_finiteness Spectrum.lean 209

Každá veta, ktorá používa rovnosť, ktorá platí v každej konečnej neprázdnej doméne, platí aj v nekonečnej doméne všetkých prirodzených čísel.

## 43

**Existujúce tu a všade**

Nutnosť je vždy relatívna k možnostiam, ktoré pripúšťame. Nájdenie niečoho tu nám nedáva právo predpokladať, že každý prípad je neprázdny.

Possibility.unavoidable Possibility.lean 21

Keď každá vec musí prísť so všetkým, čo potrebuje, prípad je neprázdny presne vtedy, keď je prítomný spoločný zdroj.

Possibility.necessary\_iff Possibility.lean 25

Ak sú rešpektované všetky závislosti, spoločný zdroj je prítomný v každom prípade presne vtedy, keď je každý prípad neprázdny.

Possibility. one\_necessary\_source Possibility.lean 30

Zkombinuj tri pravidlá pre spoločný zdroj s dvoma podmienkami na každom svete. Každý svet je neprázdny a obsahuje všetko, čo jeho členovia potrebujú. Potom je všade prítomný jeden jedinečný zdroj.

Possibility. path\_characterization Possibility.lean 42

Každý zoznam, ktorý rešpektuje závislosť a obsahuje A, musí obsahovať B presne vtedy, keď môžeme sledovať závislosť od A do B.

Possibility. robust\_necessity Possibility.lean 46

Medzi všetkými neprázdnymi zoznammi, ktoré rešpektujú závislosti, je spoločný zdroj nevyhnutný pre každý zoznam.

Possibility. no\_modal\_shortcut Possibility.lean 59

Dokonca aj s niečím tu a jedinečným zdrojom v diagrame, umožnenie jedného prázdneho zoznamu vylučuje prítomnosť čohokoľvek všade.

Possibility.shifting Possibility.lean 69

A a B sa striedajú. Niekto je vždy prítomný, ale nikto nie je prítomný vždy.

Possibility. common\_by\_omission Possibility.lean 82

Predpokladajme, že žiadny zoznam nie je prázdny, môžeme kombinovať absencie z ľubovoľných dvoch zoznamov a jeden zoznam je konečný. Aspoň jedna osoba nikdy nechybuje.

Possibility.endless\_loss Possibility.lean 106

Pokračujte v zdvíhaní východiskového bodu zoznamu celých čísel. Každý zoznam je neprázdny a môžeme ho zúžiť. Nakoniec každé celé číslo vypadne.

Possibility. indistinguishable\_doubles Possibility.lean 114

Dvaja ľudia sa môžu vždy objaviť spolu, aj keď platí všetky pravidlá. Len neustála prítomnosť ponecháva jedinečnosť otvorenú.

## 44

**Ak sú ľudia prítomní spoločne, prečo ich počet nie je stále istý?**

Zúženie zoznamu čo najviac ukazuje len to, že každý, kto zostal, je vždy prítomný. Stále sa musíme spýtať, či sa tieto dve veci dajú odlíšiť.

Presence.minimum Presence.lean 23

Ak môžeme kombinovať absencie a mať jeden konečný zoznam, nejaký zoznam obsahuje presne ľudí, ktorí sú vždy prítomní.

Presence.iff\_minimum Presence.lean 49

Ak máme jeden konečný zoznam, môžeme kombinovať akékoľvek dve sady absencií presne vtedy, keď existuje zoznam obsahujúci všetkých a len ľudí, ktorí sú vždy prítomní.

Presence.unique\_pattern Presence.lean 55

Podmienky uvedené v zoznamoch zabezpečujú, aby bola vždy prítomná aspoň jedna osoba. Všetci títo ľudia majú spoločný vzor vzhľadu.

Presence.unique\_bearer Presence.lean 61

Vyžadovanie zoznamu, ktorý oddeľuje každú dvojicu odlišných ľudí, nám dáva ďalšiu záruku, že vždy je prítomná len jedna osoba.

Presence.joint\_room Presence.lean 72

V príklade, kde je jedna osoba nepovinná a všetky ostatné sú vždy prítomné, môžeme zachovať absencie z dvoch zoznamov naraz.

Presence.necessary\_room Presence.lean 80

V tomto príklade je vždy prítomný každý okrem voliteľnej osoby.

Presence.mem\_enum Presence.lean 92

Konečný zoznam čísel, ktorý vytvoríme, skutočne zahŕňa každé číslo v špecifikovanom rozsahu.

Presence.any\_size Presence.lean 103

Akékoľvek kladné celé číslo môže byť presný počet ľudí, ktorí sú vždy prítomní. Aj keď sa zoznamy líšia, títo ľudia môžu zdieľať jeden vzor vzhľadu.

## 45

**Ako tvoria cestu individuálne závislosti?**

Tu sledujeme šípky z výsledkov späť do podmienok. Koniec každej cesty, spojenie vetiev a prepojenie diagramu rieši každý iný problém.

Path.one Dependence.lean 20

Jediná priama závislosť je už cestou závislosti.

Path.append Dependence.lean 22

Ak sa dostanete do bodu A a potom z bodu A do bodu B, spojenie týchto dvoch ciest vás dostane do bodu B.

Path.along Dependence.lean 27

Vlastnosť zachovaná pozdĺž každého okraja sa zachováva až na druhý koniec akejkoľvek konečnej cesty.

Ground.pinned Dependence.lean 56

Ak od bodu bez predpokladov postupujeme späť, dostaneme sa iba k nemu samému.

Ground.bound Dependence.lean 61

Ak sa skončí každé spätné hľadanie, môžeme sa dostať z akéhokoľvek bodu do jedného bez ďalších predpokladov.

Ground.normal Dependence.lean 72

Ak sa každé spätné hľadanie skončí a každá rozvodnica sa môže znovu pripojiť, dosiahneme len jeden konečný východiskový bod z daného miesta.

Ground.transport Dependence.lean 90

Ak sa každé spätné hľadanie skončí a vetvy sa môžu znovu spojiť, dva body spojené, keď ignorujeme smer šípky, vedú späť k rovnakému konečnému východiskovému bodu.

Ground.one\_source Dependence.lean 100

Neprázdna sieť, ukončenie každého spätného vyhľadávania, vetvy, ktoré sa môžu znovu pripojiť a prepojený diagram spolu zaručujú jedinečný spoločný zdroj.

Forks.without\_contact Forks.lean 11

Udržujte ukončenie a pravidlo pre vidlice, ale dovoľte dva izolované body. Môžeme stratiť spoločný zdroj.

Forks.without\_join Forks.lean 28

Udržujte spojenie a ukončenie, ale nechajte jednu vec závisieť od dvoch nesúvisiacich podmienok. Opäť môžeme stratiť spoločný zdroj.

## 46

**Vylučuje mať zdroj navždy vystopovanie?**

Byť schopný dosiahnuť to isté miesto sa nakoniec líši od toho, že všetky cesty sa skončia.

Ground.near\_forward Dependence.lean 106

Akákoľvek cesta, ktorú by sme mohli nasledovať po šípkach zostáva otvorená, keď vymažeme smer.

Ground.near\_backward Dependence.lean 111

Vymažte smer a môžeme tiež ísť smerom ku šípkam v opačnom smere.

Ground.conditions Dependence.lean 116

Pri spoločnom zdroji neexistujú žiadne izolované časti. Vedenie každého vidlička sa môže stretnúť pri zdroji.

Ground.exact Dependence.lean 122

V neprázdnej sieti, kde sa končí každé spätné vyhľadávanie, mať jedinečný spoločný zdroj je ekvivalentné s tým, že ste prepojení s každou rozvodňou, ktorá sa môže pripojiť.

Ground.unique\_primitive Dependence.lean 126

Akonáhle máme spoločný zdroj bez predpokladov, nie je žiadny druhý nezávislý východiskový bod na diagrame.

Ground.rank Dependence.lean 129

Ak sa úroveň označená prirodzeným číslom so všetkým krokom dozadu striktne znižuje, hľadanie sa musí ukončiť.

Forks.without\_stop Forks.lean 51

Každé číslo závisí od väčšieho. Diagram je prepojený a vetvy sa môžu stretnúť, ale nikdy nedosiahneme počiatočný bod.

Forks. termination\_not\_required Forks.lean 76

Pri každom kroku môžeme ísť rovno na nulu alebo pokračovať k väčším číslam. Stále existuje jedinečný spoločný zdroj, ale niektoré cesty nikdy nekončia.

## 47

**Čo sa môžeme naučiť z týchto záznamov?**

Aby sme mohli vyhľadať odpoveď, stačí iba korešpondencia. Necháva otvorené, či sa niekto naučil používať ju alebo môže ovládať výsledok.

Info.readable\_iff Information.lean 35

Môžeme hľadať odpoveď z jediného signálu presne vtedy, keď je odpoveď rovnaká v akýchkoľvek dvoch situáciách, ktoré poskytujú tento signál.

Info.complete\_iff Information.lean 45

Signál odpovedá na každú otázku o skúškach, ktorá sa týka otázky "áno alebo nie", ak a len ak rôzne skúšky vždy poskytujú rôzne signály.

Info.propagate Information.lean 54

Predpokladajme, že existuje jeden spoločný zdroj, každý spätný vyhľadávanie končí a vstupy určujú následné výsledky. Identické záznamy na zdroji potom poskytujú identické záznamy v celej sieti.

Info.source\_criterion Information.lean 63

V tejto deterministickej sieti môže zdroj rozlíšiť všetky skúšky presne vtedy, keď ich môžu rozlíšiť záznamy celej siete.

Info.first\_difference Information.lean 71

Ak sa sieť mení a vstupy určujú následné výsledky, môže sa zmeniť iba zdroj, zatiaľ čo všetky jeho priame vstupy zostávajú pevné.

Info.frozen Information.lean 83

Keď vstupy určujú následné výsledky a každé spätné vyhľadávanie sa končí, oprava spoločného zdroja opravuje celú sieť.

Info.powers Information.lean 87

Ak signál rozlišuje každý prípad, schopnosť nastaviť ho na akúkoľvek možnú hodnotu je ekvivalentná schopnosti realizovať akýkoľvek dosiahnuteľný opis prípadu.

Info.signal\_not\_control Information.lean 96

Rovnaký obraz rozlišuje dve situácie. Jeden ovládač môže vybrať oboje a iný môže vybrať len jeden. Vidieť rozdiel nie je zárukou kontroly.

Info.internal\_limit Information.lean 106

Ak každý štát môže kódovať iba jednu otázku, aspoň jedna otázka s odpoveďou áno alebo nie o štátoch bude chýbať zo zoznamu.

Info.two\_laws Information.lean 118

Dva body s jedinou jednosmernou závislosťou spĺňajú všetky tri podmienky. Cesty sa končia, vetvy sa môžu znovu spojiť a diagram je prepojený.

Info.need\_local\_law Information.lean 129

Nechajte bod dole po prúde zmeniť sám. Zdroj môže zostať pevný, zatiaľ čo kombinované záznamy stále rozlišujú dva prípady.

## 48

**Ako môžeme spojiť dve mená?**

Najprv vyžadujte konzistentné indicie. Prečítajte si každý odkaz tej istej osoby v každom smere a nasledujte ho jeden po druhom pozdĺž reťazca.

Names.rev Names.lean 25

Ak reťazec stopu od tej istej osoby vedie z A do B, tak tiež vedie z B do A.

Names.trans Names.lean 30

Ak dôkazy spájajú A a B ako tú istú osobu a tiež spájajú B a C týmto spôsobom, spájajú A a C.

Names.same Names.lean 32

Ak je každá stopa tej istej osoby spoľahlivá, reťazec týchto stopiek identifikuje jednu osobu.

Names.conflict Names.lean 40

Ak dôveryhodný záznam hovorí, že mená dvoch rôznych skupín sa vzťahujú na rôznych ľudí, ľudia v týchto skupinách musia byť odlišní.

Names.card Names.lean 48

Dva mená sú prepojené prepojeniami tej istej osoby presne vtedy, keď sú zoznamy mien, ktoré sú dostupné z každého z nich, identické.

Names.faithful Names.lean 55

Bez konfliktu môžeme priradiť inú osobu do každej prepojenej skupiny mien a uspokojiť všetky stopy.

Names.consistent Names.lean 59

Priradenie všetkých mien ľuďom je možné presne vtedy, keď žiadny pár explicitne nazývaný odlišný nie je tiež spojený prepojeniami tej istej osoby.

Names.equality Names.lean 65

S konzistentnými vodítkami a bez obmedzenia počtu ľudí, sa dve mená musia odvolávať na tú istú osobu, iba ak ich spája reťazec vodítkov tej istej osoby.

## 49

**Kedy môžeme vylúčiť niekoho iného?**

Môžeme spojiť dve mená? Porovnaj podobnú otázku v sieti. Ak každý musí prejsť cez jednu osobu, vylučuje to ďalšie úspešné tímy?

Names.fuse Names.lean 71

Keď nahradíme číslo Bs číslom As, obaja majú rovnaké číslo.

Names.changed Names.lean 73

Keď zlúčime dve skupiny čísel, všetky predtým odlišné čísla, ktoré sa stanú rovnými, musia pochádzať z týchto dvoch skupín.

Names.can\_merge Names.lean 82

Ak žiadna stopa nehovorí, že tieto dve skupiny pomenovali odlišných ľudí, zaobchádzanie s nimi ako s jednou osobou stále zodpovedá každej známej podmienke.

Names.inequality Names.lean 92

Pri konzistentných vodítkach musia dva mená odkazovať na rôzne osoby, ak a len ak aspoň jedna stopa medzi dvoma skupinami hovorí, že ľudia sú odlišní.

Names.undecided Names.lean 98

Bez toho, aby sme našli reťazec, ani dôkaz o rôznych ľuďoch, môžeme zariadiť jeden prípad s jednou osobou a druhý s dvoma.

Names.elimination Names.lean 104

Ak je na zozname naozaj každý a vylúčili sme všetkých ostatných kandidátov, môžeme identifikovať toho, ktorý zostal.

Network.aligns Network.lean 10

V testovacej sieti je osoba, ktorá rozhoduje, či tím pokryje všetky trasy, tou istou osobou, cez ktorú musí prejsť každá trasa do verejného terminálu.

Network.one Network.lean 24

Označte aj oba terminály ako ľudí. Stále existuje len jedna osoba, cez ktorú musia prejsť všetky cesty.

Network.both\_teams Network.lean 36

Že jedna osoba môže pokryť všetky trasy. Ostatné môžu tiež uspieť, ak budú pokryť oba terminály.

Network.weaker Network.lean 44

Aj keď je na každej trase iba jeden človek, obe tímy v divízii môžu uspieť. Tieto dve požiadavky sa líšia silou.

## 50

**Ktoré body musí každá cesta prechádzať?**

Uveďte, ktoré body môžeme použiť pozdĺž cesty. Ak existuje cesta cez túto oblasť, môžeme študovať, ktoré body každá trasa potrebuje.

Route.start Routes.lean 19

Oblasť, ktorá umožňuje kompletnú trasu, musí zahŕňať jej východiskový bod.

Route.last Routes.lean 24

Oblasť, ktorá umožňuje kompletnú trasu, musí zahŕňať aj miesto určenia.

Route.relax Routes.lean 29

Rozšírte oblasť a každá predtým otvorená trasa zostane otvorená.

Route.prepend Routes.lean 34

Pridajte jeden krok vpredu a zahrnite nový východiskový bod v regióne, aby ste mali dlhšiu trasu.

Route.append Routes.lean 38

Dve cesty, ktoré sa stretávajú v tej istej oblasti, tiež tvoria cestu v tejto oblasti.

Route.plain Routes.lean 43

Zrušte obmedzenia na miestach pozdĺž cesty a každá predtým otvorená trasa zostane otvorená.

Route.paths Routes.lean 48

Ak existuje cesta, môžeme ju nasledovať, keď je povolený každý bod.

Route.tails Routes.lean 53

Z každého bodu na povolenom trati môžeme pokračovať do pôvodného cieľa.

Route.trim Routes.lean 58

Odstránenie bodov, ktoré nie sú dostupné z predchádzajúceho východiskového miesta, zachováva túto časť trasy cez súčasný východiskový bod.

RouteOrder.closed Routes.lean 71

Ak musí byť sledovanie jedného kroku späť ukončené, sledovanie aspoň jedného kroku späť nemôže pokračovať navždy.

RouteOrder.lower\_of\_ne Routes.lean 80

Dostať sa z bodu A do iného bodu B vyžaduje aspoň jeden krok.

RouteOrder.no\_loop Routes.lean 85

Ak sa každé spätné hľadanie skončí, žiadny kladný počet krokov nás nemôže vrátiť na to isté miesto.

## 51

**V akom poradí musíme prejsť týmito bodmi?**

Sleduj správu od príjemcu späť k zdroju. Ak každá cesta späť z B prechádza cez C, potom je C bližšie k zdroju ako B alebo je B sám.

RouteOrder.antisym Routes.lean 89

Predpokladajme, že všetky spätné vyhľadávanie musí prestať. Ak môžeme sledovať A späť do B a B späť do A, musia byť na rovnakej pozícii.

RouteOrder.minimal Routes.lean 95

Keď sa každé spätné vyhľadávanie skončí, každá neprázdna skupina kandidátov má aspoň jeden, z ktorého sa môžeme vystopovať späť k žiadnemu inému kandidátovi.

RouteOrder.self Routes.lean 108

Každá trasa začínajúca v určitom bode zahŕňa tento bod.

RouteOrder.endpt Routes.lean 109

Všetky trasy do určitej destinácie zahŕňajú túto destináciu.

RouteOrder.transfer Routes.lean 111

Ak sa požadovaný bod líši od východiskového bodu, zostáva nevyhnutný po každom prvom kroku.

RouteOrder.below Routes.lean 114

Ak môžeme dosiahnuť zdroj, môžeme tiež dosiahnuť každý bod, ktorý leží na všetkých cestách k nemu.

RouteOrder.comesAfter Routes.lean 117

Každá cesta k zdroju prechádza cez A. Každá cesta od A k zdroju prechádza B. Takže pôvodná cesta musí prechádzať aj cez B.

RouteOrder.if\_children Routes.lean 120

Predtým, než sa dostaneme k zdroju, ak je bod nevyhnutný po každom možnom prvom kroku, je to už nevyhnutné.

RouteOrder.compare Routes.lean 127

Body na každej trase od daného miesta k zdroju majú poriadok. Aspoň jedna z dvoch leží na každej ceste od druhej k zdroju.

RouteOrder.nearest Routes.lean 142

Z akejkoľvek neprázdnej skupiny zdieľaných nevyhnutných bodov si môžeme vybrať ten, ktorý je najbližšie k zdroju. Všetky ostatné musia prejsť cez to, aby sa dostali k zdroju.

## 52

**Kedy sa na stretnutiach v pároch musí zúčastňovať iba jedna osoba?**

Počítam len body označené ako ľudia vopred. Trasy môžu zdieľať stroj bez toho, aby zdieľali jedinú osobu.

Bottleneck.flip Bottleneck.lean 25

Ak trasy z A a B zdieľajú nevyhnutný bod, vymenenie A a B zachováva túto skutočnosť.

Bottleneck.backwards Bottleneck.lean 29

Ak sa značky na dvoch cestách neprekrývajú, vymenenie ciest ich robí nesúvislými.

Bottleneck.consolidate Bottleneck.lean 35

Predpokladajme, že každý ďalší možný krok späť na tejto strane zdieľa nevyhnutnú osobu s druhou stranou. Môžeme nájsť jednu osobu, ktorú obe strany už musia prejsť.

Bottleneck.advance Bottleneck.lean 48

Ak strany nemajú žiadnu nevyhnutnú osobu spoločnú, strana, ktorá stále chýba zdroj, môže urobiť aspoň jeden krok späť a nechať si tento majetok.

Bottleneck.lift Bottleneck.lean 55

Predpokladajme, že dve trasy zdieľajú žiadne ľudí. Ak sa bod, ktorý chceme pridať, nezdieľa s inou trasou, môžeme bezpečne pridať tento krok.

Bottleneck.base Bottleneck.lean 63

Keď je jeden koniec už zdrojom a obe strany zdieľajú žiadnu nevyhnutnú osobu, môžeme si priamo vybrať dve cesty, ktoré zdieľajú žiadnych ľudí.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Ak sa každé spätné hľadanie skončí, dve strany bez nevyhnutnej osoby spoločnej majú kompletné trasy, ktoré nemajú žiadne spoločné osoby.

Bottleneck.pair\_iff Bottleneck.lean 92

Každá dvojica ciest, ktoré sa vystopovali od oboch príjemcov, zdieľajú osobu presne vtedy, keď je tu jedna osoba, ktorej sa ani jedna strana nemôže vyhnúť.

Bottleneck.common Bottleneck.lean 113

Ak máme zdroj a príjemcu, predpokladajme, že každé spätné vyhľadávanie končí a každá dvojica kompletných ciest má rovnakú osobu. Medzi ľuďmi na každej trase, presne jeden je najbližšie k zdroju.

Bottleneck.from\_gate Bottleneck.lean 130

Ak je na každej trase jedna osoba, akékoľvek dve trasy sa samozrejme stretnú s touto osobou.

Bottleneck.criterion Bottleneck.lean 133

Za podmienok našej siete je testovanie, či každá dvojica trás zdieľa osobu, ekvivalentné testovaniu jedinečného spoločného poslíčka najbližšieho k zdroju.

Bottleneck.failure Bottleneck.lean 139

Ak nie je žiadna osoba na každej trase cez sieť, môžeme si vybrať dve trasy, ktoré zdieľajú žiadnych ľudí.

## 53

**Sledovanie rozdielov v tom, čo dostávame späť k odosielateľovi**

Zhromažďuj všetky správy od príjemcov. Ak vstupy určujú výstupy, rozdiel v výstupoch vedie späť k rozdielu v prúde.

Transmission.trace\_change Transmission.lean 22

V sieti, kde vstupy určujú následné výsledky, rôzne záznamy v príjemcovi nám umožňujú sledovať cestu rozdielov až k zdroju.

Transmission. carries\_difference Transmission.lean 40

Ak záznamy v nadväznosti na výrobok rozlišujú dve skúšky, záznamy na každom nevyhnutnom mieste musia rozlišovať aj tieto skúšky.

Transmission.clarity Transmission.lean 46

Ak sa v prijatých záznamoch rozlišujú všetky prípady, záznam na každej stanici, ktorý je spoločný pre každú trasu, ich tiež rozlišuje.

Transmission.source\_clear Transmission.lean 54

Ak sa v prijatých záznamoch rozlišujú všetky prípady, v zázname na zdroji sa rozlišujú aj všetky prípady.

Transmission.read\_together Transmission.lean 58

Za týchto podmienok zdroj a zdieľaný príspevok môžu odpovedať na rovnaké otázky o skúškach z ich záznamov.

Transmission.source Transmission.lean 91

V podmienkach plnej siete existuje jediný spoločný zdroj. Je prítomný v každom prípade a jeho záznamy rozlišujú všetky procesy.

Transmission.channel Transmission.lean 97

Pre takýto zdroj je presne jeden najbližší ľudský stánok spoločný pre každú trasu. Zaoberá iné miesto ako zdroj a rozlišuje rovnako veľa skúšok.

Transmission.combined Transmission.lean 104

Zlučovanie týchto dvoch argumentov do jednej siete identifikuje jedinečný spoločný zdroj a najbližší spoločný odkaz.

Transmission.no\_visibility Transmission.lean 111

Ak záznamy z odbytovej časti nedokážu rozlíšiť všetky skúšky, môžeme uviesť príklad, kde zdroj rozlišuje skúšky, ktoré neodvratný príspevok nemôže.

## 54

**Kombinácia zoznamov od nekonečne veľa ľudí**

Začnite všeobecnou matematickou metódou. Pridajte jednu osobu naraz a dovoľte kombinovať ľubovoľný reťazec vnorených zoznamov.

Chain.le\_self Chain.lean 26

Každý na zozname patrí k tomuto zoznamu.

Chain.antisym Chain.lean 28

Ak každý z dvoch zoznamov obsahuje druhého, uvádzajú rovnakých ľudí.

Chain.trans Chain.lean 31

Každý na zozname A je na zozname B. Každý na zozname B je na zozname C. Takže každý na zozname A je aj na zozname C.

Chain.member Chain.lean 34

Zkombinujte ľudí z niekoľkých zoznamov a každý pôvodný zoznam je obsiahnutý v kombinovanom zozname.

Chain.extend Chain.lean 50

Pridanie vybraného človeka udrží všetkých už na zozname.

Chain.compareWith Chain.lean 52

Porovnaj akúkoľvek fázu s fázou, ktorá spĺňa pravidlo pre pridanie jednej osoby naraz. Druhá fáza buď zapadá do neho, alebo už obsahuje ďalší krok.

Chain.tight Chain.lean 72

Každá etapa, ktorú postavíme, spĺňa pravidlo, že sa do nej môže pridať len jedna osoba.

Chain.tower Chain.lean 102

Zoznamov vypestovaných špecifikovaným spôsobom je možné porovnať. Z dvoch, jeden musí obsahovať druhý.

Chain.top Chain.lean 108

Vyberte si niekoho nového, keď niekto chýba a umožnite kombinovať vnorené zoznamy. Môžeme konečne zahrnúť každého.

Chain.induction Chain.lean 120

Predpokladajme, že vlastnosť platí pre prázdny zoznam, prežíva pridanie akejkoľvek osoby a prežíva kombináciu vnústrovených zoznamov. Potom to platí pre zoznam všetkých.

## 55

**Koľko znamenajú tri hlasovacie pravidlá dohromady?**

Viac hlasov za nemôže ublížiť. Zmenenie každého hlasu zmení výsledok. Počítanie riadkov a stĺpcov ako prvých dáva rovnakú odpoveď na každej štvorcovom stole.

Selection.endpoints Selection.lean 31

Ak viac hlasov za nemôže ublížiť a zvrátenie všetkých hlasov zvráti výsledok, jednohlasné odmietnutie prehrá a jednohlasné schválenie vyhráva.

Selection.exclusive Selection.lean 36

Podľa týchto dvoch pravidiel dva tímy bez spoločných členov nemôžu každý návrh vypracovať samostatne.

Selection.no\_split Selection.lean 40

Keď platia všetky tri hlasovacie pravidlá, dva tímy, ktoré prehrávajú samostatne, prehrávajú aj spoločne.

Selection.chain\_limit Selection.lean 68

Vezmite si reťazec zhrnutých prehrávajúcich tímov akejkoľvek dĺžky. Tri pravidlá zaručujú, že aj kombinovaný tím prehrá.

Selection.single Selection.lean 86

Aj pri nekonečnom počte voličov tieto tri pravidlá zabezpečujú, že niekto môže návrh prijať jedným hlasom.

Selection.individual Selection.lean 95

Predpokladajme, že viac hlasov za ne nemôže ublížiť a zvrátenie každého hlasu zvráti výsledok. Ak môže jedna osoba vyhrať sama, návrh musí prehrať bez tejto osoby.

Selection.identity Selection.lean 106

Ak výsledok každého hlasovania vždy zodpovedá hlasu A a hlasu B, A a B musia byť tou istou osobou.

Selection.exactly\_one Selection.lean 109

Tieto tri pravidlá spolu vytvárajú jedinečného rozhodujúceho voliča. Výsledok vždy súhlasí s odpoveďou tejto osoby.

Selection.point\_laws Selection.lean 114

Vyberanie jedného rozhodujúceho voliča vopred a prijatie jeho odpovede ako výsledku skutočne spĺňa všetky tri pravidlá.

Selection.as\_point Selection.lean 117

Ak sa pravidlo zhodne s hlasom jednej osoby v každom hlasovacom liste, je to rovnaká funkcia ako priame čítanie tohto hlasu.

Selection.characterization Selection.lean 122

Tieto tri podmienky hlasovania sú v súhrne ekvivalentné tomu, že je presne jeden volič, ktorého hlas vždy určuje výsledok.

Selection.no\_anonymous Selection.lean 132

S dvoma odlišnými ľuďmi nemôžeme dodržať všetky tri podmienky a zároveň trvať na tom, že výmenou akýchkoľvek dvoch hlasov sa nikdy nezmení výsledok.

## 56

**Čo sa môže zmeniť, ak zrušíme jedno pravidlo?**

Skontrolujte tri podmienky na malých príkladoch. Potom sa ho opýtajte, či by ste mohli pomôcť všetkým spoločne a každému jednotlivcovi.

Choices.more\_mono Choices.lean 19

Keď už väčšinou troch hlasov súhlasí, jeden ďalší hlas nie je dôvodom na stratu.

Choices.more\_dual Choices.lean 25

Zmeníme všetky tri hlasy a výsledok väčšiny sa tiež zmení.

Choices.table\_result Choices.lean 33

Na rovnakom štvorcovom stole pre troch ľudí, kto získa väčšinu v rade ako prvý, vyhrá a kto získa väčšinu v stĺpci ako prvý, prehrá.

Choices.without\_exchange Choices.lean 36

Hlasovanie väčšinou medzi tromi spĺňa prvé dve pravidlá. Bez pravidla riadkov a stĺpcov nemusí jedna osoba rozhodovať o výsledku.

Choices.without\_dual Choices.lean 46

Nech jeden hlas áno stačí. Viac hlasov za áno nemôže ublížiť a rady a stĺpce súhlasia, ale zvrátenie všetkých hlasov môže udržať výsledok nezmenený. Žiadny volič to nemusí rozhodnúť.

Choices.without\_mono Choices.lean 62

Vždy berte opak konkrétneho hlasovania. To rešpektuje zvrátenie a poradie počítania, ale viac hlasov áno môže ublížiť. Pravidlo nekopíruje hlas nikoho.

Choices.common Choices.lean 82

Predpokladajme, že úspech pre všetkých spoločne dodržiava tri pravidlá a žiadny jednotlivý príjemca nemá dva neoddeliteľné úspešné tímy. O úspechu každého príjemcu potom rozhoduje jedna a tá istá osoba.

Choices. joint\_can\_hide\_backups Choices.lean 99

Aj keď úspech všetkých závisí od jednej osoby, konkrétny príjemca môže mať ďalších pomocníkov. Prečítajte si "všetci spolu" a "každá osoba" samostatne.

## 57

**Koho stretávame na každej ceste?**

Tím je úspešný, keď každá kompletná trasa spĺňa aspoň jedného člena tímu.

Cuts.increasing Cuts.lean 23

Keď tím pokryje všetky cesty prenosu, pridaním ľudí sa pokryjú všetky cesty.

Cuts.presence Cuts.lean 28

Ak máme príjemcu a dostupný zdroj, niekto môže prejsť každú trasu sám, presne vtedy, keď je na každej trati.

Cuts.all\_or\_none Cuts.lean 40

Ak jeden tím zlyhá, zvyšok musí uspieť. Tento stav je ekvivalentný s požiadavkou, aby každá dvojica ciest zdieľala osobu.

Cuts.sole Cuts.lean 61

Každý okrem určitej osoby zlyhá dokopy, presne vtedy, keď je tam cesta, ktorá sa nespojí s žiadnym iným poslom.

Cuts.exact\_person Cuts.lean 76

Úspech tímu závisí len od toho, či sa konkrétna osoba pripojí presne vtedy, keď sa každá trasa stretne s touto osobou a aspoň jedna trasa stretne iba s touto osobou.

Cuts.dual\_point Cuts.lean 89

V sieti s koreňom, kde sledovanie späť vždy končí, presne jedna strana každej divízie uspieva, ak a len ak je niekto na každej trase a je jedinou osobou na aspoň jednej trase.

Cuts.coincide Cuts.lean 103

Pre tieto pravidlá o pokrytí trás, ak presne jedna strana uspie v každom divízii, všetky tri hlasovacie podmienky už platí.

Cuts.no\_second Cuts.lean 111

Ak presne jedna strana uspieva v každej divízii, dvaja odlišní ľudia nemôžu každý pokrývať všetky trasy sám.

## 58

**Byť schopný a ochotný pomôcť**

Kúpna karta sa môže použiť dvoma spôsobmi. Najprv určite, čo sa dá urobiť a koľko to bude stáť. Potom porovnajte voľby podľa rôznych spôsobov hodnotenia.

Gift.singles Gift.lean 23

Ak mená nemajú vplyv na skóre, akékoľvek dva výsledky, ktoré majú prospech len jednej osobe, by mali mať rovnaké skóre.

Gift.strict\_iff Gift.lean 31

Predpokladajme, že všetci jednotlivci, ktorí dostali pomoc, sa počítajú rovnako a pomoc jednej osobe navyše vždy zlepší výsledok. Alternatíva je prísne lepšie ako pomôcť len jednej osobe, keď to pomôže aspoň dvom.

Gift.capacity Gift.lean 57

Podľa hlasovacích pravidiel, ak každý človek nemá nezávislý záložný tím, presne jeden účastník môže priniesť úspech každému a je potrebný každému úspešnému tímu.

Gift.outcome Gift.lean 74

Ak kľúčový účastník môže byť prospešný pre všetkých a rozhodne sa vzdať sa svojho podielu, práve ostatní ľudia budú mať prospech.

Gift.offered Gift.lean 78

Pod týmito predpokladmi o schopnosti a skóre je jedinečná kľúčová osoba, ktorá môže preniesť ich prínos na iných. Výsledok sa zlepšuje, ak z neho majú prospech aspoň dvaja ďalší.

Gift.still\_more Gift.lean 90

Dávať konkrétnej osobe extra body môže stále zachovať pravidlo, že ponechanie všetkých súčasných príjemcov a pridanie jedného ďalšieho zlepšuje výsledok.

Gift.reversal Gift.lean 101

Pri tých istých dvoch použitiach poukazu môže zvýšená váha, ktorá sa dáva iba sebe, zvrátiť preferenciu a zároveň si vážiť každého ďalšieho príjemcu.

Roster.sample Roster.lean 10

S dostatočným množstvom objektov na zozname môžeme priradiť každý z daného počtu štítkov k inému objektu.

Roster.expand Roster.lean 25

Ak môžeme prirovnať každú osobu v A k inej osobe v B, potom B má miesto pre aspoň toľko ľudí ako A.

Roster.capacity\_of Roster.lean 29

Ak sa každý zmestí do konečnej sady samostatných miest, je to presný počet. Môžeme vymenovať toľko ľudí a nič viac.

Roster.finite\_score Roster.lean 41

Pre akúkoľvek konečnú populáciu existuje spôsob ocenenia, ktorý ignoruje mená a odmeny, ktoré pomáhajú ďalšej osobe, zatiaľ čo si zachovávajú všetkých predchádzajúcich príjemcov.

Roster.test\_case Roster.lean 81

Dajte trom ľuďom rovnaké možnosti na využitie poukazu. Dva spôsoby ocenenia ďalšieho príjemcu sa stále môžu nezhodnúť na vzdávaní sa poukazu.

## 59

**Časovanie správy a životnosť jej odosielateľa**

Dve skúšky majú rovnaké skoršie vstupy a odlišné neskoršie odpovede. Na nevyhnutnom mieste musí osoba hovoriť osobne, kým je nažive.

History.view\_iff History.lean 54

Dva záznamy sa zhodujú do času, keď sa zhodujú v každom okamihu v tomto čase alebo pred ním.

History.causal History.lean 62

Ak vstupy do každého času určujú výsledky do tohto času, celá história vstupov určuje celý výsledok.

History.lost\_signal History.lean 68

Na mieste vyhradenom pre živú osobu, ktorá hovorí osobne, sa žiadna správa nevychádza v okamihu, keď je táto osoba mŕtva.

History.silent History.lean 74

Predpokladajme, že skoršie záznamy súhlasia, osoba zostane mŕtva počas celého neskoršieho intervalu a nikto nemôže poslať správu na jej miesto. Záznamy na pošte stále súhlasia v oboch prípadoch.

History.living\_window History.lean 85

Ak sa predchádzajúce vstupy zhodujú, ale nové odpovede sa líšia, a rozdiel musí prejsť cez príspevok, kde môže hovoriť osobne len živá osoba, táto osoba bola živá aspoň jeden moment medzi tým.

History.actual\_again History.lean 94

Spojte potvrdenú smrť s neskorším okamihom, keď je tá istá osoba nažive. Toto nám dáva postupnosť života po smrti.

History.same\_bearer History.lean 101

Za podmienok plnej siete, predpokladajme, že tá istá nevyhnutná osoba naozaj zomrela. Nová odpoveď, ktorá spĺňa podmienky pre osobnú reč, naznačuje, že osoba bola v danom intervale opäť nažive.

History.next\_slot History.lean 110

Ak sa časový rozsah zmenší na nasledujúci interval, príslušná činnosť sa uskutoční v tomto intervale.

History.fresh\_origin History.lean 117

V sieti, kde sa následné body nemôžu zmeniť bez príčiny alebo vidieť budúcnosť, rozdiel v nových odpovediach musí odrážať nový rozdiel na zdroji.

## 60

**Testovanie prednastavených a živých odpovedí**

Terminál sa spája iba s jedným relé. Zmena káblov môže zanechať výstup nezmenený, takže samotné záznamy nás môžu viesť k identifikácii nesprávnej osoby ako nevyhnutnej.

Relay.src Relay.lean 34

Pri káblovom experimente s relé každý bod vedie späť k rovnakému zdroju, ktorý nezávisí od iného bodu.

Relay.graph Relay.lean 43

Toto vedenie spĺňa tri podmienky. Keď sa odtiaľto odtiaľto odvíjajú konce, vetvy sa môžu znovu spojiť a celý diagram je prepojený.

Relay.gate Relay.lean 52

Posol pripojený k terminálu sa nachádza na každej kompletnej trase.

Relay.short Relay.lean 63

Pre každý terminál môžeme dať kompletnú trasu len s tromi bodmi, terminál, osoba pripojená k nemu a zdroj.

Relay.unique\_gate Relay.lean 69

Choď najkratšou cestou. Žiadny iný posol, ako ten, ktorý je pripojený k terminálu, nemôže byť na každej trase.

Relay.first Relay.lean 77

Tento posol je bežný posol najbližší k zdroju.

Relay.signal Relay.lean 91

Posiela signál v zvolenom čase a záznam signálu rozlišuje dve vstupné hodnoty.

Relay.echo Relay.lean 96

Ak príjem nemôže predchádzať odosielaniu a dva záznamy o odosielaní sa dohodnú do určitého času, oneskorená dodávka nemôže vytvoriť skorší rozdiel.

Relay.causalPast Relay.lean 106

Keď je správa odoslaná pri jej prijatí alebo pred jej prijatím, tento relayový experiment nepoužíva žiadny vstup, kým neexistuje.

Relay.laws Relay.lean 117

Ak odosielanie predchádza prijatie alebo sa vyskytujú súčasne, experiment relay spĺňa všetky podmienky siete uvedené tu.

## 61

**Ako ovplyvňuje náš úsudok rozdiel v čase?**

Použite interval 0 pre život pred smrťou a interval 1 pre smrť. Porovnaj vysvetlenia správy prijaté iba v intervale 2.

Relay.original Relay.lean 128

Zdroj v experimente je prítomný v každom prípade a jeho záznam rozlišuje všetky prípady.

Relay.channel Relay.lean 131

Nepohybný post sa nachádza v inom bode ako zdroj a prenáša dostatok informácií na rozlíšenie každého prípadu.

Relay.chosen\_iff Relay.lean 135

Osoba je prvým nevyhnutným sprostredkovateľom, ktorého hľadáme, ak a len ak spojenie skutočne prechádza touto osobou.

Relay.timing Relay.lean 141

V tomto experimente vyžaduje nová odpoveď odoslanie po pôvodnom odrážajúcom sa termíne a prijatie do nového termínu. Tieto podmienky tiež postačujú.

Relay.involved Relay.lean 170

Každý ľudský príspevok dáva svoj výstup v rovnakom čase. Požiadať, aby hovorili len tí, ktorí žijú, je teda to isté ako požadovať, aby všetci títo ľudia boli nažive, keď posielajú.

Cases.died Cases.lean 26

V oboch kalendároch bola osoba, ktorú sme vybrali, živá skôr a mŕtva v prvý deň.

Cases.recovered Cases.lean 30

V týchto kalendároch sa prechod na neskorší návrat k životu presne určuje, či vyvolená osoba znovu žije.

Cases.still Cases.lean 39

V kalendári bez návratu k životu, je táto osoba mŕtva od prvého dňa.

Cases.old Cases.lean 57

Záznam, ktorý bol urobený vopred, umožňuje osobe neskôr znovu žiť alebo zostať navždy mŕtvou. Oba prípady sa hodili do experimentu.

Cases.newTrial Cases.lean 62

Alternatíva, v ktorej osoba znovu žije a v tom čase dáva novú odpoveď, tiež spĺňa všetky podmienky.

Cases.late\_but\_old Cases.lean 67

Žiadne oneskorenie pri doručení skoršieho záznamu z neho robí novú odpoveď v zmysle rovnakých skorších záznamov, po ktorých nasledujú odlišné odpovede.

## 62

**Ako funguje vopred vybraný skript?**

Pošlite číslo na začiatku. Automatický systém ju používa na výber odpovede. Táto konštrukcia umožňuje akúkoľvek tabuľku vyhľadávania a ponecháva jej uskutočniteľnosť v reálnom svete otvorenú.

Archive.coding Archive.lean 38

Dajte spoločný formátový značka na každý verejný záznam a stále môžeme povedať, ktorý pôvodný obsah bol rovnaký.

Archive.key\_read Archive.lean 42

Každému skúšobnému prípadu dajte svoje číslo. Prečítanie toho raz rozlišuje skúšky.

Archive.read Archive.lean 47

Ak verejné záznamy boli od začiatku odlišné, uplatnenie rovnakého formátu ich zachováva odlišné.

Archive.key\_iff Archive.lean 51

V tejto konštrukcii môžu mať dve rôzne skúšky identické histórie na zdroji alebo na kľúčovom mieste iba pred odoslaním čísla.

Archive.causal\_iff Archive.lean 67

Môžeme zverejniť všetky záznamy včas bez toho, aby sme použili budúce informácie skôr, presne vtedy, keď rôzne štúdie majú identické výsledky, skôr ako príde číslo.

Archive.laws Archive.lean 89

Keď majú skúšky odlišné záznamy a žiadne sa líšia pred príchodom čísla, náš systém spĺňa všetky požiadavky siete.

Archive.role Archive.lean 99

Predurčený systém má stále platný spoločný zdroj a nevyhnutný odkaz, ktorý odovzdáva všetky rozlišujúce informácie.

Archive.active Archive.lean 105

Pokiaľ je každý živý, keď je číslo odovzdané, neskôr sa automaticky zverejnia informácie, ktoré rešpektujú pravidlo, že ľudia hovoria osobne len vtedy, keď sú nažive.

Archive.fresh\_iff Archive.lean 112

Pri správnom časovom poradí sa nový rozdiel objaví presne vtedy, keď sa číslo vyjde po pôvodnom odrážaní a verejné záznamy sa líšia podľa novej lehoty.

## 63

**Ako dlho potrebujeme verejný záznam?**

Bez nezávislého limitu na to, kedy bol scenáre zvolený, môžeme udržať každé verejné posolstvo presne rovnaké a stále dávať opačné výsledky pre život.

Archive.recordable Archive.lean 147

Predpokladajme, že každý súd má svoj vlastný verejný záznam. Ak im na začiatku priradíme čísla, môžeme ich doručiť bez ohľadu na to, či sa osoba neskôr vráti k životu.

Archive.no\_public\_test Archive.lean 155

Nechajte si vopred vybrať text a dokonca aj verejný záznam akejkoľvek dĺžky sa môže zmestiť do dvoch protiľahlých kalendárov života. Obaja prešli sieťovou kontrolou.

Archive.compatible\_live Archive.lean 163

Niektoré záznamy, ktoré sa rozchádzajú až neskôr, môžu pochádzať aj od osoby, ktorá sa vrátila k životu a ihneď odpovedá. Tieto spĺňajú podmienky pre skutočne novú odpoveď.

Archive.remove\_duplicates Archive.lean 171

Identické verejné záznamy sa považujú za jeden výstup. Každá pôvodná skúška môže stále získať svoj kompletný záznam.

Archive.nobody Archive.lean 184

V jednom príbehu o dvoch ľuďoch, jeden zomrie a zostane mŕtvy, zatiaľ čo druhý zostane nažive. Po smrti nikto nežije.

Archive.stronger\_target Archive.lean 194

Ak dovolíme, aby sa to dohodlo vopred, ani záznam, ktorý nasleduje určitú osobnú cestu, nemôže zaručiť žiadne silnejšie tvrdenie, ktoré vyžaduje, aby niekto po smrti znovu žil.

Archive.existence\_only Archive.lean 202

Ak nárok vyžaduje, aby aspoň jedna osoba žila po smrti, samotná existencia niečoho nemôže to potvrdiť v každej neprázdnej oblasti a v každom kalendári života.

Archive.both\_signs Archive.lean 209

V tej istej neprázdnej sfére môžeme zariadiť, aby niekto po smrti znovu žil, alebo aby to nikto neurobil.

Archive.all\_logs Archive.lean 217

Ak dovolíme vopred si vybrať skript a neobmedzené tabuľky vyhľadávania, každá sada verejných záznamov umožňuje opačné výsledky pre život. To zahŕňa opakované záznamy.

## 64

**Čo môže rovnaké posolstvo vylúčiť?**

Upravenie verejných záznamov sa líši od upravenia úplných záznamov v každom bode. Aj to druhé môže zanechať nespokojnosť v neskoršom živote.

Cases.fresh Cases.lean 70

Príklad odpovede na mieste spĺňa požiadavku na rovnaké predchádzajúce záznamy a rôzne nové odpovede na druhý deň.

Cases.same\_visible\_history Cases.lean 73

Predchádzajúce nahrávanie a odpoveď na mieste môžu používať rovnaké káble a poskytovať identické záznamy na každom verejnom termináli v každom čase.

Cases.output\_is\_sensitive Cases.lean 79

Dokonca aj odpovede, ktoré presne odrážajú dva rôzne vstupné údaje, môžu byť vopred zaznamenané.

Cases.both Cases.lean 86

Napíšte mená, trasy a všetky správy v sieti. Stále máme jeden kalendár, kde osoba znovu žije a druhý, kde osoba nikdy nežije.

Cases.even\_identified Cases.lean 94

Aj keď rovnaká osoba plní úlohu zdroja a posolky, predchádzajúci záznam stále umožňuje oba výsledky pre život.

Cases.strong\_independence Cases.lean 100

Všetky tieto štrukturálne podmienky spolu s potvrdenou smrťou nezaručujú ani neskorší návrat k životu, ani nepretržitú neprítomnosť života.

Cases.stronger Cases.lean 108

Ak silnejšie tvrdenie vyžaduje, aby vybraná osoba znovu žila po smrti, podmienky, ktoré tieto experimenty zdieľajú, nemôžu zaručiť ani toto silnejšie tvrdenie.

Cases.from\_existence Cases.lean 113

V tomto modeli samotná skutočnosť, že doména nie je prázdna, určite nemôže potvrdiť tvrdenia, ktoré nedokážu potvrdiť ani silnejšie experimentálne podmienky.

Cases.next\_life Cases.lean 120

Predpokladajme, že iba táto osoba môže hovoriť osobne na pošte, osoba je mŕtva v prvý deň a skutočne nová odpoveď sa objaví na druhý deň. Osoba je nažive druhý deň.

## 65

**V ktorý deň je človek prvý raz nažive?**

Skúmajte automatickú odpoveď, jedna osoba plní dve úlohy a rovnaké záznamy sú pod rôznymi káblami samostatne. Dátum stále potrebuje dôkazy o oboch hraniciach.

Cases.realized Cases.lean 128

Môžeme napísať konkrétny matematický príklad podmieneného argumentu vyššie. Jeho predpoklady sa k sebe hodí.

Cases.machine Cases.lean 131

Nechať stroj odpovedať po smrti osoby a dokonca aj skutočne novú odpoveď neskôr nedáva žiadnu záruku, že osoba bola opäť nažive.

Cases.no\_identification Cases.lean 139

Nechajte si celý experiment, smrť a neskoršiu odpoveď. Jedna osoba môže vyplniť zdroj aj príspevok, alebo dvaja ľudia ich môžu vyplniť samostatne.

Cases. same\_records\_different\_gate Cases.lean 148

Zachovajte posolstvá v každom bode a menite len napájacie vedenia. Iná osoba sa môže stať tým, cez ktorého musí prejsť každá cesta.

Calendar.unique\_time Calendar.lean 19

Po jednej smrti, dva rôzne dátumy nemôžu byť obaja prvým dňom návratu k životu.

Calendar.interval Calendar.lean 22

Ak chcete zistiť, či sa prvý krát vrátila na daný deň, vylúčte život v medziobdobí a potvrďte život v ten deň. Spolu to tiež postačí.

Calendar.third\_iff Calendar.lean 34

Deň smrti sa počíta ako prvý deň. Prvý návrat na tretí deň presne znamená, že osoba je stále mŕtva na druhý deň a na tretí deň je nažive.

Calendar.date Calendar.lean 48

Ak je osoba mŕtva každý deň v tomto intervale a nová odpoveď, ktorá vyžaduje overenie tejto osoby, je potvrdená v termíne, môžeme identifikovať prvý deň späť do života.

Calendar.inclusive Calendar.lean 56

Zlúčte smrť, nepretržitú neprítomnosť života na druhý deň, novú odpoveď na tretí deň a pravidlo vyžadujúce osobnú odpoveď v jednej sieti. Prvý návrat máme na tretí deň a čas života po smrti.

## 66

**Ako presne čerstvá odpoveď pripíše deň?**

Nechaj odpovede pevné a mení len kalendár života. Nájdite položky, ktoré musia byť označené ako "živé" a tie, ktoré môžu zostať prázdne.

Calendar.dies Calendar.lean 73

Bez ohľadu na to, ktorý dátum návratu si vyberieme pre tento kalendár, deň 1 spĺňa definíciu mŕtvych.

Calendar.when Calendar.lean 76

Na kalendári, kde sa život obnovuje a pokračuje od daného dňa, je to naozaj prvý deň späť do života.

Calendar.test\_at Calendar.lean 84

Ak sa osoba vráti v čase odosielania a odosieláva v čase prijatia, smrť, osobná reč a prenos môžu spĺňať podmienky tohto typu experimentu.

Calendar.any\_time Calendar.lean 91

Udržujte novú odpoveď a všetky odosielacie údaje v pevnom stave. Prvý návrat k životu môže nastať každý deň po prvom dni až do dňa odpovede vrátane.

Calendar.fixed\_data Calendar.lean 98

Rovnaká odpoveď tretieho dňa sa hodí ako k návratu druhého dňa, tak aj k prvému návratu tretieho dňa.

Calendar.actual\_third Calendar.lean 106

Jeden konkrétny príklad je smrť v prvý deň, žiadny život v druhý deň, nová odpoveď v tretí deň a prvý návrat v ten deň. Tieto podmienky môžu byť zachované.

Coverage.sound Coverage.lean 26

"Človek môže hovoriť len za života" vyžaduje, aby sa každá chvíľa osobnej reči počítala medzi chvíle života.

Coverage.range Coverage.lean 31

Vzhľadom na čas, o ktorom je známe, že je živý a rozsah možného života, povolené kalendáre ležia presne medzi týmito hranicami a zahŕňajú každý deň osobnej reči.

Coverage.extremes Coverage.lean 38

Vždy, keď majú podmienky riešenie, najmenšie aj najväčšie možné množiny dní žijúcich dávajú platné kalendáre.

Coverage.complete Coverage.lean 47

Bez ohľadu na to, koľko dátumov vymenujeme, aby sme zistili, či požadované štáty dodržiavajú každý povolený kalendár, musíme skontrolovať len dva extrémne kalendáre.

## 67

**Ako ďaleko môžeme rozšíriť záznam o činnosti?**

Porovnaj otázku o každom intervale s otázkou mnohokrát alebo dokonca nekonečne veľa krát.

Coverage.forced Coverage.lean 57

Bez iných zákonov o živote je deň zaručený ako deň života presne vtedy, keď to vyžaduje existujúci záznam alebo potvrdená osobná reč.

Coverage.excluded Coverage.lean 61

Keď sa obmedzenia zhodujú, osoba musí byť mŕtva v daný deň presne vtedy, keď ju povolený rozsah života vylučuje.

Coverage.after\_iff Coverage.lean 65

Aby bol život zaručený aspoň raz po danom dni, musí záznam alebo osobná reč prinútiť aspoň jeden ďalší deň, aby bol dňom života.

Coverage.finite\_limit Coverage.lean 74

Ak sa nezávislé záruky a osobné správy zastavia na konečnom dátume, vždy môžeme pridať neskorší deň bez života. Život navždy zostáva nedokázateľný.

Sequence.earlier Sequence.lean 15

Keď sa predchádzajúce záznamy dvoch súdnych procesov zhodujú, môžeme posunúť hranicu skôr a neskorší rozdiel v odpovediach zostáva.

Sequence.forever Sequence.lean 21

Smrť, pokračujúca neprítomnosť života na druhý deň, požadovaná osobná úloha a skutočne nové odpovede každý deň od tretieho dňa na to stačia na to, aby sa ustanovil pokračujúci život deň po dni od tretieho dňa.

Sequence.past Sequence.lean 46

Systém, ktorý vysiela iba jeden signál v danom čase v každom skúšaní, môže fungovať výlučne na základe informácií, ktoré sú v danom okamihu k dispozícii.

Sequence.laws Sequence.lean 53

Ak všetky skúšky majú odlišné časové intervaly signálu, toto usporiadanie jedného signálu spĺňa podmienky siete.

Sequence.base Sequence.lean 67

Aj keď je jeden signál na jeden pokus, môžeme mať spoločný zdroj a nevyhnutný stĺp, ktorý odovzdáva všetky informácie.

## 68

**Neustály prúd odpovedí a nepretržitý život**

Testovanie každý deň od tretieho dňa poskytuje najsilnejšiu záruku o čase. Na identifikáciu osoby potrebujeme ešte dva prekrývajúce sa záznamy o povolení.

Sequence.voice Sequence.lean 74

Tieto skúšky spĺňajú pravidlo osobnej reči, ak a len ak každý rečník je nažive v každom okamihu, keď by táto osoba mohla hovoriť.

Sequence.ask Sequence.lean 84

Porovnaj skúšku s skorším signálom s skúškou s neskorším signálom. Môžeme odhaliť nový rozdiel, keď sa vylúči predchádzajúci signál.

Sequence.repeated Sequence.lean 100

Upraviť skúšky tak, aby bol signál možný každý deň od tretieho dňa. Potom môžeme testovať nové odpovede deň čo deň.

Sequence.achieved Sequence.lean 106

Dávame konkrétny príklad, ktorý spĺňa všetky podmienky siete so smrťou v prvý deň, žiadnym životom v druhý deň a testom nových odpovedí každý deň od tretieho dňa.

Sequence.intermittence Sequence.lean 120

Dokonca nekonečne veľa platných nových odpovedí v dňoch 3, 5, 7 a tak ďalej zanecháva priestor na deň bez života medzi tým.

Identification.utterance Identification.lean 20

Keď sa skúšky líšia len o jedno obdobie a identické predchádzajúce záznamy sa zmenia na rôzne nové odpovede, nevyhnutná pošta skutočne pošle niečo v tomto období aspoň v jednom skúške.

Identification. earlier\_source Identification.lean 38

V tejto deterministickej sieti je kontrola, či sa predchádzajúce záznamy zhodujú v celej sieti, ekvivalentná kontrole iba predchádzajúcich záznamov na spoločnom zdroji.

Identification.listed Identification.lean 46

Ak môžu posielať správy len osoby uvedené v zozname, osoba na nevyhnutnom mieste v čase novej odpovede musí byť na zozname.

Identification.identify Identification.lean 54

Dve intervaly poskytujú nové odpovede. Ak je na tom istom mieste stále tá istá osoba a na oboch zoznamoch je len jeden kandidát, môžeme ho identifikovať.

## 69

**Ako môžu dva testy identifikovať B?**

Po všeobecnom argumente na identifikáciu osoby sa preverijú tri stálych kandidátov jeden po druhom. Zoznam nám hovorí, kto je oprávnený. Stále musíme zistiť, kto to urobil.

Identification.named\_date Identification.lean 63

Použite sieť a dve odpovede na identifikáciu spoločného miesta a osoby, ktorá ho zastáva. Pridajte potvrdenú smrť, žiadny život na druhý deň a pravidlo osobnej reči, aby ste sa vrátili prvý deň na tretí deň.

Identification. named\_series Identification.lean 81

Tiež vyžadujú test na nové odpovede v každom intervale od tretieho dňa. Potom pokračuje život tej istej osobe, ktorá je identifikovaná v oboch zoznamoch.

Lists.overlap Lists.lean 38

Len B môže byť na zoznamoch oprávnených osôb v oboch intervaloch.

Lists.not\_single Lists.lean 41

Každý zoznam má dvaja odlišní ľudia, ktorí sú oprávnení. Ani jeden zo zoznamov sám osebe neidentifikuje jediného kandidáta.

Lists.past Lists.lean 46

Experiment s tromi ľuďmi nikdy nepoužíva informácie, ktoré prichádzajú až neskôr.

Lists.laws Lists.lean 56

Tento konkrétny káblový diagram pre troch ľudí spĺňa všetky podmienky pre prenos.

Lists.pin Lists.lean 69

V tomto zariadení, kedykoľvek ľudský stĺp vysiela signál, káble identifikujú stĺp B a čas priradený k tomuto testu.

Lists.access Lists.lean 79

Každý osobný výstup z zariadenia spĺňa požiadavky oprávnenosti v čase, keď sa vyskytne.

Lists.personal Lists.lean 84

S B na starosti po celú dobu, každý ľudský výstup z zariadenia sa vyskytuje, kým je osoba zodpovedná za to nažive.

Lists.before Lists.lean 89

V príklade B bol živý skôr, mŕtvy prvý deň a stále mŕtvy druhý deň.

## 70

**Zmenené vymedzenie času ako protipodklad predošlej definície času**

Najprv si pozri príklad troch osôb a potom porovnaj kalendár života s predchádzajúcou knihou. Porovnanie zahŕňa predchádzajúce výklady samostatne.

Lists.repeated Lists.lean 92

V každom intervale od tretieho dňa môžeme nájsť dva pokusy s identickými históriami až do tohto bodu a odlišnými odpoveďami potom.

Lists.realized Lists.lean 110

V našom príklade, nájdeme prvú unikátnu, nevyhnutnú položku a identifikujeme B ako jej držiteľa. Ustanovíme, že B sa prvýkrát ožije tretí deň a zostane nažive štvrtý deň.

Lists.continued Lists.lean 116

Rovnaký experiment s tromi osobami spĺňa aj podmienky na pokračovanie testu každý deň. Tým sa ustanovuje pokračovanie života od tretieho dňa.

Lists.relay Lists.lean 124

Nech sa A a C striedajú. Žijúca, oprávnená osoba stále posiela každú správu, zatiaľ čo B môže zostať mŕtvy po celý čas.

Comparison.exact17 Comparison.lean 28

Podľa výkladu prijatého v predchádzajúcej knihe, bod 17 je ekvivalentný s prvým návratom k životu podľa ľudskej povahy na tretí deň.

Comparison.transport17 Comparison.lean 36

Keď sa zhodneme s osobou a dňom smrti, bod 17 v predchádzajúcej knihe a prvý návrat v treťom dni v novom kalendári sa navzájom naznačujú.

Comparison.pattern17 Comparison.lean 41

Predchádzajúca kniha už vyžaduje život, aby pokračoval. Ak sa splní bod 17, tak sa určí stav každého dňa po smrti.

Comparison.projection Comparison.lean 56

Porovnaj kalendár života s dňom smrti. Každý kalendár, ktorý sa hodí k položke 17, môže tiež zodpovedať príkladu z predchádzajúcej knihy, kde sa hodí všetkých 31 položiek. Tento výsledok sa týka len tohto stĺpca.

Comparison.instantiates Comparison.lean 68

Príklad s pokračujúcim životom od tretieho dňa sa zhoduje s časovým stĺpcom modelu v predchádzajúcej knihe, ktorý spĺňa všetky 31 položiek.

## 71

**Porovnanie s položkou 17 predchádzajúceho zväzku**

Skontrolujte len kalendár života od dňa smrti. Ďalšie podmienky z predchádzajúcej knihy musíme dodávať samostatne.

Comparison.never Comparison.lean 73

Kalendár bez návratu k životu sa nemôže zmestiť do položky 17 v predchádzajúcej knihe.

Comparison.old\_independent Comparison.lean 77

Tá istá zaznamenaná správa a osoba sa zmestí do dvoch kalendárov. Jeden z nich zodpovedá časovému stĺpcu v predchádzajúcom príklade. Druhý zlyhá aj v bode 17.

Comparison. fresh\_independent Comparison.lean 87

Dokonca aj keď je potvrdená nová odpoveď a skutočný návrat k životu po smrti, prvý dátum sa môže líšiť. Jeden kalendár spĺňa predchádzajúce podmienky a druhý ich neplní.

Comparison.alternative Comparison.lean 102

Keď zhodneme osobu a čas, potvrdzujeme neprítomnosť života druhý deň a novú osobnú odpoveď tretí deň. Potom nasleduje bod 17 v predchádzajúcom čítaní.

Comparison.nonvacuous Comparison.lean 111

Platný súbor údajov skutočne spĺňa tieto dodatočné požiadavky. Záver platí bez akéhokoľvek rozporu medzi podmienkami.

Comparison.complete\_time Comparison.lean 121

S každodennými novými odpoveďami a ďalšími požiadavkami sa kalendár môže prispôsobiť kompletnému staršiemu modelu. V predchádzajúcom príklade sa dodávajú ďalšie stĺpce.

Comparison.gaps\_matter Comparison.lean 132

Aj pri prvom návrate v treťom dni kalendár s medzerami medzi striedanými dňami odpovedí nespĺňa predchádzajúcu požiadavku kontinuity. Nemôže sa zmestovať do úplného čítania bodu 17.

Comparison.read\_day Comparison.lean 143

Vyberte si ľubovoľný dátum a osobu. S skutočnou zhodu medzi kalendármi, môžeme overiť tvrdenie o prvej návrat cez nich.

## 72

**Späť k predpokladu, že niečo existuje**

V každej neprázdnej oblasti môžeme vyplniť dva opačné kalendáre života, ak ostatné matematické podmienky ponechajú kalendár voľný.

Comparison.named\_route Comparison.lean 150

Nechávame otvorené, ktorá úloha je rozhodujúca. Z siete, dvoch zoznamov kvalifikácií a novej odpovede vieme, kto sa na túto úlohu prihlási a že prvé zotavenie nastane tretí deň. Identifikácia tejto osoby s osobou z predchádzajúceho zväzku vyžaduje samostatný argument.

Comparison.three\_people Comparison.lean 161

V príklade s tromi ľuďmi je uvedený kalendár v súlade s bodom 17 v predchádzajúcom zväzku. Dátum sa zhodujú. Ešte musíme zistiť, či je osoba v experimente historickým Ježišom.

Comparison.no\_name\_rescues Comparison.lean 171

V príklade, kde po smrti nikto nežije, ani voľný výber mien a dátumov nám nemôže dať zhodu s bodom 17.

Comparison.necessary\_part Comparison.lean 186

Ak kalendár života a smrti danej osoby zodpovedá úplnému vzoru z predchádzajúceho zväzku, zodpovedá aj položke 17 tohto vzoru.

Comparison.arbitrary\_name Comparison.lean 197

Vyberte si hociktorého kandidáta. Môžeme dať dva kalendáre dohromady do druhého dňa. Po tomto sa jeden z nich zhoduje s časovým stĺpcom úplného predchádzajúceho príkladu a druhý nevyhovuje položke 17 pre všetkých.

Comparison.free\_background Comparison.lean 216

Akékoľvek ďalšie pozadie s neprázdnym príkladom, ktoré ponecháva kalendár života voľný, stále umožňuje tieto dve opačné dokončenia.

Comparison. from\_bare\_existence Comparison.lean 224

Samotná neprázdna doména nezaručuje, že niekto zomrie a vráti sa, ako to vyžaduje bod 17, ani nevylučuje kalendár, ktorý sa v plnej miere hodí k predchádzajúcemu príkladu.

Stránky · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Vnútorná štruktúra existencie](book-3-1.md#1)

[Sprievodca čítaním](README.md) · [Čítajte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Biblické otázky (265)](questions.md) · [Predpoklady (144)](premises.md) · [Čo môžeme uzavrieť (49)](claims.md)
