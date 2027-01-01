# Credo · 2 · Od existence k Kristu? · 41–72

[Průvodce čtením](README.md) · [Čtěte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Bible otázky (265)](questions.md) · [Co předpokládáme (144)](premises.md) · [Co můžeme uzavřít (49)](claims.md)

čeština · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Jazykový index](../../LANGUAGES.md)

> Tento text byl přeložen počítačem a může obsahovat chyby. Před tím, než budeš učit, porovnej tento překlad s originálem. Anglický text je uveden tam, kde chybí překlad.

Toto čtenářské vydání se řídí původními čísly stran. Zkontrolujte si v originále schémata, vzorce a pokusy.

Stránky · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Jak se řekne "alespoň tolik"?**

Nejdřív se ujistěte, že dokážeme spočítat požadovaný počet objektů. Pak dohromady složit menší otázky do tabulky s odpověďmi podle čísel.

Equality.fill\_depth Spectrum.lean 43

Požadování po sobě jdoucích odlišných objektů přidává stejný počet vnořených kvantifikátorů.

Equality.makes\_space Spectrum.lean 50

Jakmile najdeme určitý počet odlišných objektů, žádný kratší seznam je nemůže všechny obsahovat.

Equality.fill\_correct Spectrum.lean 64

S určitými objekty v ruce můžeme najít požadovaný počet čerstvých přesně tehdy, když celková kapacita stačí.

Equality.atLeast\_correct Spectrum.lean 85

Věta, kterou jsme napsali pro "přinejmenším toto mnoho" opravdu vyjadřuje nižší hranici počtu.

Equality.capacity Spectrum.lean 88

Místnost s pevně stanoveným počtem míst může pojmout skupinu přesně tehdy, když lidé nejsou početnější než místa.

Equality.sharp Spectrum.lean 98

Chcete-li otestovat, zda je ještě alespoň jeden objekt, zastavení jednoho krátkého dává špatnou odpověď. Obecně nemůžeme snížit limit na šeku.

Equality.word\_ok Spectrum.lean 109

Psaní programu ano nebo ne jako logické věty zachovává jeho odpověď.

Equality.yes\_branch Spectrum.lean 112

Pokud tato podmínka platí, potřebujeme pouze první z obou odpovědí.

Equality.no\_branch Spectrum.lean 117

Když podmínka selže, potřebujeme jen druhou odpověď.

## 42

**Které otázky jsou mimo samotný jazyk?**

Používáme pouze logiku prvního řádu, rovnost a proměnné bez dalšího významu. Přidání jmen, barev nebo vztahů vyžaduje nové studium.

Equality.profile\_correct Spectrum.lean 126

Změňte odpovědi na každý počet na řadu otázek. Pro každý počet nad zvolenou hranicí použijte znovu poslední odpověď.

Equality.profile\_depth Spectrum.lean 140

Otázky o počtech zůstávají v rámci zvoleného limitu hnízdění.

Equality.sizes\_only Spectrum.lean 153

V jazyce s rovností může být každá věta bez otevřených proměnných nahrazena kombinací prahů na počítání. To funguje v konečném i nekonečném doméně.

Equality.spectra Spectrum.lean 165

Uveďte pravdivé hodnoty pro každou velikost počínaje nulou. Věty, které používají pouze rovnost, vyjadřují přesně ty seznamy, které se nakonec přestanou měnit.

Equality.formula\_fixed Spectrum.lean 189

Když zbývá jen jedno místo k identifikaci předmětu a žádné další jména nebo příbuzné, přejmenování všeho zachovává soud.

Equality. formulas\_cannot\_name Spectrum.lean 193

Pokud takový vzorec vybere přesně jeden objekt, nemohly existovat dvě odlišné objekty.

Equality.no\_parity Spectrum.lean 197

Žádná věta, která používá pouze rovnost, nemůže otestovat, zda je velikost párná pro každou pozitivní konečnou velikost.

Equality.nat\_room Spectrum.lean 205

Ať už je jich kolik, je tam dostatek odlišných přirozených čísel, aby je vyplnili.

Equality.no\_finiteness Spectrum.lean 209

Jakákoli věta, která používá rovnost samotnou, která platí v každé konečné neprázdné doméně, platí také v nekonečné doméně všech přirozených čísel.

## 43

**Existující tady a existující všude**

Nutnost je vždy relativní k možnostem, které připouštíme. Když tady něco najdeme, tak to neznamená, že všechny kufry jsou neprázdné.

Possibility.unavoidable Possibility.lean 21

Když každá věc musí mít všechno, co potřebuje, je případ neprázdný, když je přítomný společný zdroj.

Possibility.necessary\_iff Possibility.lean 25

Když jsou respektovány všechny závislosti, společný zdroj je přítomen v každém případě přesně tehdy, když je každý případ neprázdný.

Possibility. one\_necessary\_source Possibility.lean 30

Spojte tři pravidla pro společný zdroj s dvěma podmínkami na každém světě. Každý svět je neprázdný a obsahuje vše, co jeho členové potřebují. Pak je všude jeden jedinečný zdroj.

Possibility. path\_characterization Possibility.lean 42

Každý seznam, který respektuje závislosti a zahrnuje A, musí zahrnovat B přesně v okamžiku, kdy můžeme sledovat závislosti od A do B.

Possibility. robust\_necessity Possibility.lean 46

Ze všech neprázdných seznamů, které respektují závislosti, je pro každý seznam nezbytný pouze společný zdroj.

Possibility. no\_modal\_shortcut Possibility.lean 59

I když je tady něco a v diagramu jedinečný zdroj, dovolení jednoho prázdného seznamu vylučuje, že by něco bylo všude.

Possibility.shifting Possibility.lean 69

A a B se střídají. Někdo je vždy přítomen, ale nikdo není přítomen pokaždé.

Possibility. common\_by\_omission Possibility.lean 82

Předpokládejme, že žádný seznam není prázdný, můžeme kombinovat absence z libovolných dvou seznamů a jeden seznam je konečný. Nejméně jeden člověk nikdy nechybí.

Possibility.endless\_loss Possibility.lean 106

Pokračujte v zvyšování výchozího bodu seznamu celých čísel. Každý seznam je neprázdný a můžeme ho stále zúžit. Nakonec každé celé číslo vypadne.

Possibility. indistinguishable\_doubles Possibility.lean 114

Dva lidé se mohou vždy objevit spolu, i když platí všechna pravidla. Jen neustálá přítomnost nechává jedinečnost otevřenou.

## 44

**Pokud jsou lidé přítomni společně, proč je jejich počet stále nejistý?**

Zúžování seznamu co nejvíce ukazuje jen to, že každý, kdo zůstal, je vždy přítomen. Stále musíme zjistit, zda lze dvě osoby odlišit.

Presence.minimum Presence.lean 23

Pokud můžeme kombinovat absence a mít jeden konečný seznam, nějaký seznam obsahuje přesně ty lidi, kteří jsou vždy přítomni.

Presence.iff\_minimum Presence.lean 49

S jedním konečným seznamem můžeme kombinovat jakékoliv dvě sady nepřítomností přesně tehdy, když existuje seznam obsahující všechny a pouze lidi, kteří jsou vždy přítomni.

Presence.unique\_pattern Presence.lean 55

Podmínky uvedené na seznamu zajišťují, aby byla vždy přítomna alespoň jedna osoba. Všichni tito lidé mají společný vzorec vzhledů.

Presence.unique\_bearer Presence.lean 61

Požadování seznamu, který odděluje každou dvojici odlišných lidí, nám dává další záruku, že vždy je přítomen pouze jeden člověk.

Presence.joint\_room Presence.lean 72

V příkladu, kde je jedna osoba volitelná a všechny ostatní jsou vždy přítomny, můžeme zachovat absence z dvou seznamů najednou.

Presence.necessary\_room Presence.lean 80

V tomto příkladu jsou všichni kromě volitelné osoby vždy přítomni.

Presence.mem\_enum Presence.lean 92

Konečný seznam čísel, který generujeme, obsahuje opravdu každé číslo v daném rozsahu.

Presence.any\_size Presence.lean 103

Jakékoliv kladné celé číslo může být přesným počtem lidí, kteří jsou vždy přítomni. I když se tyto seznamy liší, tito lidé mohou mít společný vzor vzhledů.

## 45

**Jak se tvoří cesta individuálních závislostí?**

Tady sledujeme šipky od výsledků zpět k podmínkám. Konec každé cesty, spojení větví a propojení diagramu řeší každý jiný problém.

Path.one Dependence.lean 20

Jediná přímá závislost je již cestou závislosti.

Path.append Dependence.lean 22

Pokud se dostanete do bodu A a pak z bodu A do bodu B, spojení těchto dvou cest vás dostane do bodu B.

Path.along Dependence.lean 27

Vlastnost zachovaná podél každého okraje je zachována celou cestu na druhý konec jakékoli konečné cesty.

Ground.pinned Dependence.lean 56

Vracení se z bodu bez předpokladů nás dovede pouze k samotnému tomuto bodu.

Ground.bound Dependence.lean 61

Pokud každý zpětný hledání končí, můžeme dostat z jakéhokoli bodu na jeden bez dalších předpokladů.

Ground.normal Dependence.lean 72

Pokud každé zpětné hledání skončí a každá vidlička se může znovu spojit, dosáhneme jen jednoho konečného výchozího bodu z daného místa.

Ground.transport Dependence.lean 90

Pokud každé zpětné hledání končí a větve se mohou znovu spojit, dva body spojené, když ignorujeme směry šípů, vedou zpět k stejnému konečnému výchozímu bodu.

Ground.one\_source Dependence.lean 100

Neprázdná síť, ukončení každého zpětného hledání, větve, které se mohou znovu spojit a propojený diagram spolu zaručují jedinečný společný zdroj.

Forks.without\_contact Forks.lean 11

Udržujte ukončení a pravidlo pro vidličky, ale nechte dva izolované body. Můžeme ztratit společný zdroj.

Forks.without\_join Forks.lean 28

Udržujte spojení a ukončení, ale nechte jednu věc záviset na dvou nesouvisejících podmínkách. Opět můžeme ztratit společný zdroj.

## 46

**Znamená to, že mít zdroj vylučuje navždy stopu?**

Dokázat se dostat na stejné místo je něco jiného než mít všechny cesty na konci.

Ground.near\_forward Dependence.lean 106

Jakákoliv cesta, kterou bychom mohli následovat po šípcích, zůstane otevřená, až vymažeme směr.

Ground.near\_backward Dependence.lean 111

Vymažte pokyny a můžeme také následovat trasu podél šípů zpětně.

Ground.conditions Dependence.lean 116

S společným zdrojem nejsou žádné izolované části. Větve každé vidličky se mohou setkat u zdroje.

Ground.exact Dependence.lean 122

V neprázdné síti, kde každé zpětné hledání končí, je mít jedinečný společný zdroj ekvivalentní spojení s každou vidličkou, která se může znovu připojit.

Ground.unique\_primitive Dependence.lean 126

Jakmile máme společný zdroj bez předpokladů, není v diagramu žádný druhý nezávislý výchozí bod.

Ground.rank Dependence.lean 129

Pokud se úroveň označená přirozeným číslem s každým krokem dozadu přísně snižuje, musí se hledání ukončit.

Forks.without\_stop Forks.lean 51

Každé číslo závisí na větším. Diagram je propojen a větve se mohou setkat, ale nikdy nedosáhneme výchozího bodu.

Forks. termination\_not\_required Forks.lean 76

V každém kroku můžeme jít rovnou na nulu nebo pokračovat do větších čísel. Stále existuje jedinečný společný zdroj, ale některé cesty nikdy nekončí.

## 47

**Co se můžeme naučit z těchto záznamů?**

Abychom mohli hledat odpověď, stačí korespondence. Nechává otevřené, zda se někdo naučil používat nebo může ovládat výsledek.

Info.readable\_iff Information.lean 35

Můžeme hledat odpověď z jediného signálu přesně tehdy, když je odpověď stejná v kterýchkoli dvou situacích, které tento signál poskytují.

Info.complete\_iff Information.lean 45

Signál odpovídá na každou otázku o zkouškách, zda ano nebo ne, pokud a pouze pokud odlišné zkoušky vždy dávají odlišné signály.

Info.propagate Information.lean 54

Předpokládejme, že existuje jeden společný zdroj, každý zpětný vyhledávání končí a vstupy určují následné výsledky. Identické záznamy u zdroje pak poskytují identické záznamy v celé síti.

Info.source\_criterion Information.lean 63

V této deterministické síti může zdroj rozlišit všechny zkoušky přesně tehdy, když je mohou rozlišit záznamy celé sítě.

Info.first\_difference Information.lean 71

Pokud se síť změní a vstupy určují následné výsledky, může se změnit pouze zdroj, zatímco všechny jeho přímé vstupy zůstávají pevné.

Info.frozen Information.lean 83

Když vstupy určují následné výsledky a každé zpětné hledání končí, oprava společného zdroje opravuje celou síť.

Info.powers Information.lean 87

Pokud signál rozlišuje každý případ, je schopnost nastavit ho na jakoukoli možnou hodnotu rovnocenná schopnosti realizovat jakýkoli dosažitelný popis případu.

Info.signal\_not\_control Information.lean 96

Stejný obraz rozlišuje dvě situace. Jeden ovladač může zvolit oba a druhý může zvolit pouze jeden. Vidět rozdíl není zárukou kontroly.

Info.internal\_limit Information.lean 106

Pokud každý stát může kódovat pouze jednu otázku, bude na seznamu chybět alespoň jedna otázka s odpovědí ano nebo ne.

Info.two\_laws Information.lean 118

Dva body s jedinou jednosměrnou závislostí splňují všechny tři podmínky. Cesty končí, větve se mohou znovu spojit a diagram je spojen.

Info.need\_local\_law Information.lean 129

Nechte bod dole po proudu, aby se změnil sám. Zdroj může zůstat pevný, zatímco kombinované záznamy stále oddělují dva případy.

## 48

**Jak můžeme spojit dvě jména?**

Nejdřív potřebujeme důsledné stopy. Přečtěte si každý odkaz téže osoby v jakémkoli směru a následujte ho jeden po druhém po řetězci.

Names.rev Names.lean 25

Pokud řetězec vodítek od stejné osoby vede od A do B, vede také od B do A.

Names.trans Names.lean 30

Pokud důkazy spojují A a B jako jednu osobu a také spojují B a C tímto způsobem, spojují A a C.

Names.same Names.lean 32

Pokud je každá stopa, která ukazuje stejnou osobu, spolehlivá, řetězec těchto stopek stále identifikuje jednu osobu.

Names.conflict Names.lean 40

Jestliže spolehlivé záznamy uvádějí, že jména dvou různých skupin se vztahují k různým lidem, musí být lidé v těchto skupinách odlišní.

Names.card Names.lean 48

Dvě jména jsou propojeny odkazy stejné osoby přesně tehdy, když jsou seznamy jmen, které lze z každého dosáhnout, totožné.

Names.faithful Names.lean 55

Bez konfliktu můžeme každou související skupině jmen přiřadit jinou osobu a uspokojit všechny stopy.

Names.consistent Names.lean 59

Přidělení všech jmen lidem je možné přesně tehdy, když žádný pár explicitně nazývaný odlišný není také spojen spojením stejné osoby.

Names.equality Names.lean 65

S konzistentními vodítky a bez omezení počtu lidí, dvě jména se musí vztahovat na stejnou osobu, pouze pokud je spojuje řetězec vodítek téže osoby.

## 49

**Kdy můžeme vyloučit jinou osobu?**

Můžeme spojit dvě jména? Porovnejte podobnou otázku v síti. Když musí každý projít přes jednoho člověka, vylučuje to další úspěšné týmy?

Names.fuse Names.lean 71

Jakmile nahradíme číslo Bs číslem As, oba mají stejné číslo.

Names.changed Names.lean 73

Když sloučíme dvě skupiny čísel, jakékoli dříve odlišné čísla, která se stanou rovnými, musí pocházet z těchto dvou skupin.

Names.can\_merge Names.lean 82

Pokud žádný náznak neříká, že dvě skupiny jmenují různé lidi, zacházení s nimi jako s jednou osobou stále odpovídá každému známému stavu.

Names.inequality Names.lean 92

Při konzistentních vodítkách musí dvě jména odkazovat na různé lidi, pokud a pouze pokud alespoň jedna stopa mezi oběma skupinami říká, že lidé jsou odlišní.

Names.undecided Names.lean 98

Bez řetězu stejné osoby ani důkazů různých lidí, můžeme zařídit jeden případ s jednou osobou a jiný s dvěma.

Names.elimination Names.lean 104

Pokud je na seznamu opravdu každý a vyloučili jsme všechny ostatní kandidáty, můžeme identifikovat toho, kdo zůstává.

Network.aligns Network.lean 10

V testovací síti je osoba, která rozhoduje, zda tým pokrývá všechny trasy, tou samou osobou, kterou musí projít každá trasa do veřejného terminálu.

Network.one Network.lean 24

Označte oba terminály jako lidi. Stále existuje jen jedna osoba, skrz kterou musí všechny cesty projít.

Network.both\_teams Network.lean 36

Že jedna osoba může zvládnout všechny cesty. Ostatní mohou uspět, když budou mít pokrytí obou terminálů.

Network.weaker Network.lean 44

I když je na každé trase jen jeden člověk, oba týmy v divizi mohou uspět. Tyto dvě požadavky se liší v síle.

## 50

**Které body musí každá cesta projít?**

Uveďte, které body můžeme použít na cestě. Pokud existuje cesta přes tuto oblast, můžeme studovat, které body každá trasa potřebuje.

Route.start Routes.lean 19

Oblast umožňující kompletní trasu musí zahrnovat její výchozí bod.

Route.last Routes.lean 24

Oblast umožňující kompletní trasu musí zahrnovat také její cíl.

Route.relax Routes.lean 29

Rozšiřte oblast a každá dříve otevřená trasa zůstane otevřená.

Route.prepend Routes.lean 34

Přidejte jeden krok dopředu a zahrněte nový výchozí bod v regionu, abyste měli delší trasu.

Route.append Routes.lean 38

Dvě cesty, které se v jedné oblasti setkávají, tvoří také cestu v této oblasti.

Route.plain Routes.lean 43

Zrušte omezení na místech podél cesty a každá dříve otevřená trasa zůstane otevřená.

Route.paths Routes.lean 48

Pokud existuje cesta, můžeme ji následovat, když je povolen každý bod.

Route.tails Routes.lean 53

Z každého bodu na povolené trase můžeme pokračovat do původního cíle.

Route.trim Routes.lean 58

Odstranění bodů, na které není možné se dostat z dřívějšího výchozího místa, zachovává tuto část trasy přes současný výchozí bod.

RouteOrder.closed Routes.lean 71

Pokud musí být stopování zpět, jeden krok za druhým, ukončeno, tak stopování zpět, alespoň jeden krok za druhým nemůže pokračovat věčně.

RouteOrder.lower\_of\_ne Routes.lean 80

Dostávat se z bodu A do jiného bodu B vyžaduje alespoň jeden krok.

RouteOrder.no\_loop Routes.lean 85

Pokud každé hledání zpětně končí, žádný kladný počet kroků nás nemůže dostat zpět na stejné místo.

## 51

**Jakým pořadím musíme projít těmito body?**

Vystopovat zprávu od příjemce zpět k zdroji. Pokud každá cesta z B zpět prochází přes C, pak je C blíže k zdroji než B nebo je B sám.

RouteOrder.antisym Routes.lean 89

Předpokládejme, že všechny zpětné pátrání musí přestat. Pokud můžeme sledovat A zpět do B a B zpět do A, musí být ve stejné pozici.

RouteOrder.minimal Routes.lean 95

Když každé zpětné hledání skončí, každá neprázdná sada kandidátních bodů má alespoň jeden, od kterého můžeme sledovat zpět do žádného jiného kandidáta.

RouteOrder.self Routes.lean 108

Každá trasa začínající v určitém bodě zahrnuje tento bod.

RouteOrder.endpt Routes.lean 109

Všechny trasy do určité destinace zahrnují tuto destinaci.

RouteOrder.transfer Routes.lean 111

Pokud se požadovaný bod liší od výchozího bodu, zůstává nevyhnutelný i po prvním kroku.

RouteOrder.below Routes.lean 114

Pokud můžeme dosáhnout zdroje, můžeme také dosáhnout každého bodu, který leží na všech cestách k němu.

RouteOrder.comesAfter Routes.lean 117

Každá cesta ke zdroji vede přes A. Každá cesta od A ke zdroji vede přes B. Takže původní cesta musí také procházet B.

RouteOrder.if\_children Routes.lean 120

Než se dostaneme k zdroji, pokud je bod nevyhnutelný po každém prvním možném kroku, je již nevyhnutelný.

RouteOrder.compare Routes.lean 127

Body na každé cestě od daného místa k zdroji mají řád. Alespoň jedna z nich leží na každé cestě od druhé k zdroji.

RouteOrder.nearest Routes.lean 142

Z jakékoliv neprázdné skupiny sdílených nevyhnutelných bodů můžeme vybrat ten, který je nejblíže zdroji. Všichni ostatní musí projít skrz něj, aby se dostali ke zdroji.

## 52

**Kdy se na schůzce dvou lidí musí účastnit pouze jedna osoba?**

Počítám jen body označené jako lidé předem. Trasy mohou sdílet stroj bez sdílení jediné osoby.

Bottleneck.flip Bottleneck.lean 25

Pokud trasy z A a B mají společný nevyhnutelný bod, výměna A a B zachovává tuto skutečnost.

Bottleneck.backwards Bottleneck.lean 29

Pokud se značky na dvou cestách neskládají, výměna cest je ponechává nesouvisející.

Bottleneck.consolidate Bottleneck.lean 35

Předpokládejme, že každý další možný krok zpět na této straně sdílí s tou druhou stranou nevyhnutelnou osobu. Můžeme najít jednu osobu, kterou obě strany musí projít.

Bottleneck.advance Bottleneck.lean 48

Pokud strany nemají žádnou nevyhnutelnou osobu společnou, strana, která stále chybí zdroj, může udělat alespoň jeden krok zpět a udržet si tento majetek.

Bottleneck.lift Bottleneck.lean 55

Předpokládejme, že dvě cesty nesdílejí žádné lidi. Pokud se bod, který chceme přidat, sdílí s jinou cestou, můžeme bezpečně přidat tento krok.

Bottleneck.base Bottleneck.lean 63

Když je jeden konec už zdrojem a obě strany nesdílejí žádnou nevyhnutelnou osobu, můžeme přímo vybrat dvě cesty, které nesdílejí žádné lidi.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Když každé hledání zpětně skončí, dvě strany bez společného člověka budou mít kompletní trasy, které nebudou mít žádné lidi.

Bottleneck.pair\_iff Bottleneck.lean 92

Každá dvojice tras, které se odhalují od obou příjemců, sdílí osobu přesně tehdy, když je tu jedna osoba, které se ani jedna strana nemůže vyhnout.

Bottleneck.common Bottleneck.lean 113

Když je zdroj a příjemce, předpokládejme, že každé zpětné hledání končí a každá dvojice kompletních tras sdílí osobu. Mezi lidmi na každé trase, je přesně jeden, který je nejblíže zdroji.

Bottleneck.from\_gate Bottleneck.lean 130

Pokud je na každé trase jedna osoba, tak se s ní samozřejmě potkají jakékoliv dvě cesty.

Bottleneck.criterion Bottleneck.lean 133

Za podmínek naší sítě je testování, zda každá dvojice tras sdílí osobu, ekvivalentní testování pro jedinečný společný posel nejblíže ke zdroji.

Bottleneck.failure Bottleneck.lean 139

Pokud na každé trati v síti není nikdo, můžeme si vybrat dvě trasy, které sdílejí žádné lidi.

## 53

**Využívání rozdílů v tom, co dostáváme zpět od odesílatele**

Shromážděte všechny zprávy od příjemců. Pokud vstupy určují výstupy, rozdíl v výstupy vede zpět k rozdílu výše.

Transmission.trace\_change Transmission.lean 22

V síti, kde vstupy určují následné výsledky, různé záznamy u příjemce nám umožňují sledovat cestu rozdílů až k zdroji.

Transmission. carries\_difference Transmission.lean 40

Pokud záznamy v dalším řetězci rozlišují dvě zkoušky, musí je rozlišovat i záznamy na každém nevyhnutelném stanovišti.

Transmission.clarity Transmission.lean 46

Pokud přijaté záznamy rozlišují všechny případy, záznamy na každé stanici společné pro každou trasu je rovněž rozlišují všechny.

Transmission.source\_clear Transmission.lean 54

Pokud přijaté záznamy rozlišují všechny případy, záznamy u zdroje je také rozlišují.

Transmission.read\_together Transmission.lean 58

Za těchto podmínek zdroj a sdílený post mohou odpovědět na stejné ano-ne takové otázky o zkouškách z jejich záznamů.

Transmission.source Transmission.lean 91

Za podmínek plné sítě existuje jediný společný zdroj. Je přítomen v každém případu a jeho záznamy rozlišují všechny procesy.

Transmission.channel Transmission.lean 97

Pro takový zdroj je přesně jeden nejbližší lidský stanoviště společný s každou cestou. Zaujímá jiné místo než zdroj a rozlišuje stejně mnoho zkoušek.

Transmission.combined Transmission.lean 104

Připojení obou argumentů do jedné sítě identifikuje jak jedinečný společný zdroj, tak nejbližší sdílený příspěvek.

Transmission.no\_visibility Transmission.lean 111

Pokud se nedá rozlišit všechny zkoušky, můžeme uvést příklad, kde zdroj rozlišuje zkoušky, které se nedá vyhnout.

## 54

**Kombinace seznamů od nekonečně mnoha lidí**

Začněte s obecnou matematickou metodou. Přidejte jednu osobu najednou a nechte kombinovat jakýkoli řetězec hnízděných seznamů.

Chain.le\_self Chain.lean 26

Každý na seznamu patří k tomu seznamu.

Chain.antisym Chain.lean 28

Pokud každý ze dvou seznamů obsahuje ten druhý, uvádějí stejné lidi.

Chain.trans Chain.lean 31

Všichni na seznamu A jsou na seznamu B. Všichni na seznamu B jsou na seznamu C. Takže všichni na seznamu A jsou na seznam C.

Chain.member Chain.lean 34

Spojte lidi z několika seznamů a každý původní seznam je obsažen v kombinovaném seznamu.

Chain.extend Chain.lean 50

Přidání vybrané osoby udržuje všechny, kteří už jsou na seznamu.

Chain.compareWith Chain.lean 52

Porovnejte jakoukoli fázi s fází, která splňuje pravidlo pro přidání jedné osoby najednou. Druhá fáze buďto zapadá dovnitř, nebo už obsahuje další krok.

Chain.tight Chain.lean 72

Každá etapa, kterou postavíme, splňuje pravidlo pro přidání jednoho člověka najednou.

Chain.tower Chain.lean 102

Listy pěstované stanoveným způsobem lze porovnat. Z jakýchkoliv dvou, jeden musí obsahovat druhý.

Chain.top Chain.lean 108

Vyberte si někoho nového, když někdo chybí a umožněte kombinovat vnořené seznamy. Můžeme nakonec zahrnout všechny.

Chain.induction Chain.lean 120

Předpokládejme, že vlastnost platí pro prázdný seznam, přežívá při přidávání jakékoli osoby a přežívá při kombinaci vnořených seznamů. Poté platí to pro seznam všech lidí.

## 55

**Kolik znamenají tři hlasovací pravidla dohromady?**

Více hlasů pro nemůže ublížit. Změna každého hlasu změní výsledek. Počítání řádků a sloupců jako prvních dává stejnou odpověď na každé čtvercové tabulce.

Selection.endpoints Selection.lean 31

Pokud více hlasů pro nemůže ublížit a zvrátit všechny hlasy zvrátí výsledek, jednomyslné odmítnutí prohraje a jednomyslné schválení vyhraje.

Selection.exclusive Selection.lean 36

Podle těchto dvou pravidel nemůže každý z týmů, které nemají společného člena, návrh vypracovat sám.

Selection.no\_split Selection.lean 40

Když platí všechna tři pravidla hlasování, dva týmy, které prohrávají samostatně, prohrávají také společně.

Selection.chain\_limit Selection.lean 68

Vezměte řetězec ztracených týmů jakékoliv délky. Tři pravidla zaručují, že i kombinovaný tým prohraje.

Selection.single Selection.lean 86

I s nekonečným počtem voličů, tato tři pravidla zajišťují, že někdo může návrh s jediným hlasem.

Selection.individual Selection.lean 95

Předpokládejme, že více hlasů pro "ano" nemůže ublížit a zvrátit každý hlas zvrátí výsledek. Pokud může jedna osoba vyhrát sama, návrh musí prohrát bez této osoby.

Selection.identity Selection.lean 106

Pokud výsledek každého hlasování vždy odpovídá hlasu A a hlasu B, musí být A a B tou samou osobou.

Selection.exactly\_one Selection.lean 109

Společně tato pravidla dávají jedinečné rozhodující hlasujícímu. Výsledek vždy odpovídá odpovědi té osoby.

Selection.point\_laws Selection.lean 114

Výběr jednoho rozhodujícího voliče předem a přijímání odpovědi této osoby jako výsledku opravdu splňuje všechna tři pravidla.

Selection.as\_point Selection.lean 117

Pokud se pravidlo shoduje s hlasem jedné osoby v každém hlasování, je to stejná funkce jako přímé čtení hlasu.

Selection.characterization Selection.lean 122

Tyto tři podmínky hlasování dohromady jsou rovnocenné tomu, že má přesně jeden volič, jehož hlas vždy určuje výsledek.

Selection.no\_anonymous Selection.lean 132

S dvěma odlišnými lidmi nemůžeme dodržet všechny tři podmínky a zároveň trvat na tom, že výměna jakýchkoli dvou hlasů nikdy nezmění výsledek.

## 56

**Co se může změnit, když zrušíme jedno pravidlo?**

Zkontrolujte tři podmínky na malých příkladech. Pak se zeptejte, zda by se jim dalo pomoci všem společně a každému jednotlivě.

Choices.more\_mono Choices.lean 19

Když už většina tří hlasů souhlasí, další hlas "ano" nemůže způsobit ztrátu.

Choices.more\_dual Choices.lean 25

Změňte všechna tři hlasování a výsledek většiny se také změní.

Choices.table\_result Choices.lean 33

Na stejném tříčlenném čtvercovém stole vyhrává ten, kdo má většinu v řadě jako první, a ten, kdo má většina v sloupci jako první, prohraje.

Choices.without\_exchange Choices.lean 36

Většinové hlasování mezi třemi splňuje první dvě pravidla. Bez pravidla řádku a sloupce, jedna osoba nemusí rozhodovat o výsledku.

Choices.without\_dual Choices.lean 46

Ať stačí jeden hlas pro. Více hlasů pro nemůže ublížit a řady a sloupce souhlasí, ale obrácení všech hlasů může udržet výsledek nezměněný. O tom nemusí rozhodovat žádný volič.

Choices.without\_mono Choices.lean 62

Vždycky se rozhodněte pro opak konkrétního hlasování. To respektuje zvrat a pořadí sčítání, ale další hlasy pro mohou ublížit. Pravidlo nekopíruje hlasy.

Choices.common Choices.lean 82

Předpokládejme, že úspěch pro všechny společně dodržuje tato tři pravidla a žádný jednotlivý příjemce nemá dva oddělené úspěšné týmy. O úspěchu každého příjemce pak rozhoduje jedna a ta samá osoba.

Choices. joint\_can\_hide\_backups Choices.lean 99

I když úspěch všech závisí na jedné osobě, může mít konkrétní příjemce pomocníky. Zkontrolujte "všichni společně" a "každá osoba" zvlášť.

## 57

**S kým se setkáváme na každé cestě?**

Tým uspěje, když každá kompletní trasa splní alespoň jednoho člena týmu.

Cuts.increasing Cuts.lean 23

Jakmile tým pokryje všechny cesty přenosu, přidání lidí udržuje všechny cesty pokryté.

Cuts.presence Cuts.lean 28

Když je příjemce a dostupný zdroj, může někdo pokrýt každou trasu sám přesně, když je na každé trati.

Cuts.all\_or\_none Cuts.lean 40

Pokud tým selže, zbývající lidé musí uspět. Tento stav je ekvivalentní požadavku, aby každá dvojice tras sdílela osobu.

Cuts.sole Cuts.lean 61

Všichni kromě jedné osoby selhávají dokonce i spolu, přesně když je tam cesta, která nesetká žádný jiný posel.

Cuts.exact\_person Cuts.lean 76

Úspěch týmu závisí pouze na tom, zda se určitá osoba připojí přesně tehdy, když se každá trasa setkává s touto osobou a alespoň jedna trasa se setkává pouze s touto osobou.

Cuts.dual\_point Cuts.lean 89

V síti s kořenem, kde sledování zpětně vždy končí, přesně jedna strana každé divize uspěje, pokud a pouze pokud je někdo na každé trase a je jedinou osobou na alespoň jedné trase.

Cuts.coincide Cuts.lean 103

Pokud jedna strana vyhraje v každém dílu, všechny tři podmínky hlasování platí.

Cuts.no\_second Cuts.lean 111

Pokud přesně jedna strana uspěje v každé divizi, dva odlišní lidé nemohou každý pokrýt všechny trasy sám.

## 58

**Být schopen pomoci a být ochoten pomoci**

Kupon lze použít dvěma způsoby. Nejprve se ujasněte, co lze udělat a kolik to bude stát. Pak porovnejte volby podle různých způsobů hodnocení.

Gift.singles Gift.lean 23

Pokud jména nemají v pořadí žádný vliv, dvě výsledky, které prospějí jen jedné osobě, by měly mít stejné skóre.

Gift.strict\_iff Gift.lean 31

Předpokládejme, že všichni jednotlivci, kteří dostali dárek, se počítají stejně a pomoc jedné další osobě vždy zlepší výsledek. Alternativa přísně překoná pomoc jen jedné osobě, když pomůže alespoň dvěma.

Gift.capacity Gift.lean 57

Podle hlasovacích pravidel, pokud každý člověk nemá nezávislý záložní tým, přesně jeden účastník může přinést úspěch všem samotným a je potřebný každým úspěšným týmem.

Gift.outcome Gift.lean 74

Pokud klíčový účastník může prospět všem a rozhodne se vzdát svého podílu, tak to budou právě ostatní lidé.

Gift.offered Gift.lean 78

Pod těmito předpoklady o schopnostech a hodnocení je jedinečná klíčová osoba, která může přenést jejich prospěch na ostatní. Výsledek se zlepšuje, když z toho mají prospěch alespoň dva další.

Gift.still\_more Gift.lean 90

Dát určité osobě extra body může stále zachovat pravidlo, že ponechání všech současných příjemců a přidání jednoho dalšího zlepšuje výsledek.

Gift.reversal Gift.lean 101

U téhož dvou použití poukazu může přidání větší váhy pouze sobě obrátit preferenci a zároveň ocenit každého dalšího příjemce.

Roster.sample Roster.lean 10

S dostatečným množstvím odlišných objektů na seznamu můžeme každý z daného počtu štítků přirovnat k jinému objektu.

Roster.expand Roster.lean 25

Pokud můžeme každýho z osob v A spojit s jinou osobou v B, pak B má místo pro alespoň tolik lidí jako A.

Roster.capacity\_of Roster.lean 29

Pokud se každý vejde do konečné sady oddělených míst, je to přesný počet. Můžeme uvést tolik lidí, ale ne víc.

Roster.finite\_score Roster.lean 41

Pro každou konečnou populaci existuje způsob hodnocení, který ignoruje jména a odměny za pomoc jedné další osobě a zároveň si ponechává všechny předchozí příjemce.

Roster.test\_case Roster.lean 81

Dejte třem lidem stejné možnosti pro uplatnění poukazu. Dva způsoby oceňování dalšího příjemce se stále mohou neshodnout ohledně vzdání se poukazu.

## 59

**Časování zprávy a životnost jejího odesílatele**

Dvě studie mají stejné dřívější vstupy a odlišné pozdější odpovědi. Na nevyhnutelném místě musí osoba mluvit osobně, dokud je naživu.

History.view\_iff History.lean 54

Dva záznamy se shodují až do doby, kdy se shodují v každém okamžiku v nebo před touto dobou.

History.causal History.lean 62

Pokud vstupy do každého času určují výsledky do tohoto času, celá historie vstupů určuje celý výsledek.

History.lost\_signal History.lean 68

Na místě vyhrazeném pro živou osobu, která mluví osobně, žádná zpráva nevyjde v okamžiku, kdy je tato osoba mrtvá.

History.silent History.lean 74

Předpokládejme, že dřívější záznamy souhlasí, osoba zůstane mrtvá po celou dobu pozdějšího intervalu a nikdo nemůže poslat zprávu na její místo. Záznamy na poště se stále shodují v obou případech.

History.living\_window History.lean 85

Pokud se dřívější odpovědi shodují, ale nové se liší, a rozdíl musí projít poštěm, kde může mluvit osobně pouze živá osoba, tato osoba byla naživu alespoň jeden okamžik mezi tím.

History.actual\_again History.lean 94

Spojte potvrzenou smrt s pozdějším okamžikem, kdy ta samá osoba je naživu. To ukazuje postupnost života po smrti.

History.same\_bearer History.lean 101

Za podmínek plné sítě, předpokládejme, že ta samá nevyhnutelná osoba opravdu zemřela. Nová odpověď, která splňuje podmínky pro osobní řeč, naznačuje, že osoba byla v daném intervalu znovu naživu.

History.next\_slot History.lean 110

Pokud se časový rozsah zmenší na další interval, daná činnost se uskuteční v tomto intervalu.

History.fresh\_origin History.lean 117

V síti, kde se následné body nemohou změnit bez příčiny nebo vidět budoucnost, musí rozdíl v nových odpovědi odrážet nový rozdíl u zdroje.

## 60

**Testování předehraných a živých odpovědí**

Terminál je spojen pouze s jedním přenosovým stolem. Změna kabeláže může zanechat výstup nezměněný, takže záznamy samotné nás mohou vést k identifikaci nesprávné osoby jako nevyhnutelné.

Relay.src Relay.lean 34

Při experimentu s relé vedou všechny body zpět k stejnému zdroji, který není závislý na žádném jiném bodě.

Relay.graph Relay.lean 43

Toto zapojení splňuje tři podmínky. Když se odrazí zpět, větve se mohou znovu spojit a celý diagram je propojen.

Relay.gate Relay.lean 52

Zpráva spojená s terminálem leží na každé kompletní trase.

Relay.short Relay.lean 63

Pro každý terminál můžeme dát kompletní trasu jen ze tří bodů, terminál, osoba, která je k němu připojená a zdroj.

Relay.unique\_gate Relay.lean 69

Jděte tou nejkratší cestou. Žádný jiný posel, než ten, který je připojen k terminálu, nemůže být na každé trase.

Relay.first Relay.lean 77

Tento posel je společný posel nejblíže k zdroji.

Relay.signal Relay.lean 91

Vysílá signál ve zvoleném čase a záznam signálu rozlišuje dvě vstupní hodnoty.

Relay.echo Relay.lean 96

Pokud příjem nemůže předcházet odeslání a dva záznamy o odeslání se dohodnou do určité doby, pozdější doručení nemůže vytvořit dřívější rozdíl.

Relay.causalPast Relay.lean 106

Když je zpráva odeslána při příjmu nebo před jeho příjmem, tento relajový experiment nepoužívá žádný vstup, než existuje.

Relay.laws Relay.lean 117

Pokud vysílání předchází přijetí nebo se vysílají současně, experiment s přenosovými relé splňuje všechny zde uvedené podmínky sítě.

## 61

**Jaký vliv má na náš úsudek časový rozdíl?**

Pro život před smrtí použijte interval 0 a pro smrt interval 1. Porovnejte vysvětlení zprávy, která byla přijata pouze v intervalu 2.

Relay.original Relay.lean 128

Zdroj v experimentu je přítomen v každém případě a jeho záznam rozlišuje všechny případy.

Relay.channel Relay.lean 131

Nevyhnutelná zpráva zaujímá jiný bod od zdroje a předává dostatek informací, aby každý případ rozlišil.

Relay.chosen\_iff Relay.lean 135

Člověk je první nevyhnutelný prostředník, kterého hledáme, pokud a pouze pokud spojení skutečně prochází touto osobou.

Relay.timing Relay.lean 141

V tomto experimentu vyžaduje nová odpověď zaslání po původním omezení a přijetí do nové lhůty. Tyto podmínky jsou také dostačující.

Relay.involved Relay.lean 170

Každý lidský příspěvek dává svůj výstup ve stejnou dobu. Požadovat, aby mluvili jen ti živí, je tedy stejné jako požadovat, aby všichni tito lidé byli naživu, když posílají.

Cases.died Cases.lean 26

V obou kalendářích byla osoba, kterou jsme vybrali, živá dřív a mrtvá první den.

Cases.recovered Cases.lean 30

V těchto kalendářích je přepínač pro pozdější návrat k životu přesně určuje, zda vybraná osoba žije znovu.

Cases.still Cases.lean 39

Podle kalendáře, který nemá návrat k životu, zůstává ta osoba od prvního dne mrtvá.

Cases.old Cases.lean 57

Záznam, který je zaznamenán předem, umožňuje člověku žít později nebo zůstat navždy mrtvý. Oba případy se hodí k experimentu.

Cases.newTrial Cases.lean 62

Alternativa, ve které osoba znovu žije a dává novou odpověď v té době, také splňuje všechny podmínky.

Cases.late\_but\_old Cases.lean 67

Žádné zpoždění při doručení dřívějšího záznamu z něj činí novou odpověď ve smyslu totožných dřívějších záznamů, po nichž následují odlišné odpovědi.

## 62

**Jak funguje scénář, který byl vybrán předem?**

Pošlete číslo na začátku. Automatický systém ji používá k výběru odpovědi. Tato konstrukce umožňuje jakoukoli vyhledávací tabulku a ponechává otevřenou její proveditelnost v reálném světě.

Archive.coding Archive.lean 38

Na každý veřejný záznam dáme společný značku formátu a pořád můžeme říct, který původní obsah byl stejný.

Archive.key\_read Archive.lean 42

Každému testu dejte vlastní číslo. Když si to jednou přečtete, poznáte rozdíl mezi zkouškami.

Archive.read Archive.lean 47

Pokud byly veřejné záznamy od začátku odlišné, používání stejného formátu zveřejnění je udržuje odlišné.

Archive.key\_iff Archive.lean 51

V této konstrukci mohou mít dvě různé zkoušky stejné historie u zdroje nebo klíčového příkazu pouze před odesláním čísla.

Archive.causal\_iff Archive.lean 67

Můžeme zveřejnit všechny záznamy včas, aniž bychom používali budoucí informace předem, přesně když různé studie mají identické výsledky, než přijde číslo.

Archive.laws Archive.lean 89

Když mají zkoušky odlišné záznamy a žádný se liší před příchodem čísla, náš systém splňuje všechny požadavky na síť.

Archive.role Archive.lean 99

Předem stanovený systém má stále platný společný zdroj a nevyhnutelný post, který předává všechny odlišné informace.

Archive.active Archive.lean 105

Pokud je každý živ, když je číslo předáno, pak automatické vydání dodržuje pravidlo, že lidé mluví osobně jen za života.

Archive.fresh\_iff Archive.lean 112

Při správném časovém pořadí se nový rozdíl objeví přesně tehdy, když číslo vyjde po původním omezení a veřejné záznamy se liší podle nové lhůty.

## 63

**Jak dlouho potřebujeme veřejné záznamy?**

Bez nezávislého omezení, kdy byl scénář vybrán, můžeme udržet každé veřejné poselství přesně stejné a stále dávat opačné výsledky pro život.

Archive.recordable Archive.lean 147

Předpokládejme, že každý soud má svůj vlastní veřejný záznam. Pokud přidělíme čísla na začátku, můžeme doručit ty přesné záznamy, ať už se osoba později vrátí k životu nebo ne.

Archive.no\_public\_test Archive.lean 155

Nechte scénář vybrat předem a dokonce i veřejný záznam jakékoliv délky se může hodit do dvou protilehlých kalendářů života. Oba projdou kontrolou sítě.

Archive.compatible\_live Archive.lean 163

Některé záznamy, které se rozcházejí až později, mohou pocházet také od osoby, která se vrátila k životu a odpovídá na místě. Tyto podmínky splňují podmínky pro skutečně novou odpověď.

Archive.remove\_duplicates Archive.lean 171

Identické veřejné záznamy považovat za jediný výstup. Každá původní zkouška může stále získat svůj kompletní záznam.

Archive.nobody Archive.lean 184

V jednom příběhu o dvou lidech, jeden zemře a zůstane mrtvý, zatímco druhý zůstane naživu. Nikdo po smrti znovu nežije.

Archive.stronger\_target Archive.lean 194

Pokud dovolíme, aby se předem dohodly, ani záznam, který by následoval určitou osobní cestu, nemůže zaručit žádný silnější tvrzení, které by vyžadovalo, aby někdo po smrti znovu žil.

Archive.existence\_only Archive.lean 202

Pokud nárok vyžaduje, aby alespoň jedna osoba žila znovu po smrti, pouhá existence něčeho nemůže být prokázána v každé neprázdné oblasti a každém kalendáři života.

Archive.both\_signs Archive.lean 209

V té samé neprázdné oblasti můžeme zařídit, aby někdo po smrti znovu žil, nebo aby to nikdo neudělal.

Archive.all\_logs Archive.lean 217

Pokud dovolíme předem zvolit scénář a neomezené vyhledávací tabulky, každá sada veřejných záznamů umožňuje opačné výsledky pro život. To zahrnuje opakované záznamy.

## 64

**Co může ta samá zpráva vyloučit?**

Zpracování veřejných záznamů se liší od zpracování úplných záznamů v každém bodě. I tato druhá může způsobit, že v pozdějším životě bude nejasný.

Cases.fresh Cases.lean 70

Příklad odpovědi na místě splňuje požadavek na totožné dřívější záznamy a různé nové odpovědi ve druhém dni.

Cases.same\_visible\_history Cases.lean 73

Předchozí záznam a odpověď na místě mohou používat stejné vedení a poskytovat identické záznamy na každém veřejném terminálu po celou dobu.

Cases.output\_is\_sensitive Cases.lean 79

Dokonce i odpovědi, které přesně odrážejí dva různé vstupní údaje, mohou být předem zaznamenány.

Cases.both Cases.lean 86

Zkontrolujte jména, trasy a všechny zprávy v síti. Pořád máme jeden kalendář, kde se člověk znovu probudí a druhý, kde se nikdy neobjeví.

Cases.even\_identified Cases.lean 94

I když stejná osoba plní role zdroje a posla, dřívější záznam stále umožňuje oba výsledky pro život.

Cases.strong\_independence Cases.lean 100

Všechny tyto strukturální podmínky spolu s potvrzenou smrtí nezaručují ani pozdější návrat k životu, ani pokračující absenci života.

Cases.stronger Cases.lean 108

Pokud silnější tvrzení vyžaduje, aby vybraná osoba žila znovu po smrti, podmínky, které sdílejí tyto experimenty, nemohou zaručit ani toto silnější tvrzení.

Cases.from\_existence Cases.lean 113

V tomto modelu nemůže pouhá skutečnost neprázdné domény zcela jistě prokázat tvrzení, která ani silnější experimentální podmínky nedokáží prokázat.

Cases.next\_life Cases.lean 120

Předpokládejme, že pouze tato osoba může mluvit osobně na poště, osoba je mrtvá první den a skutečně nová odpověď se objeví druhý den. Ta osoba je naživu druhý den.

## 65

**V který den je člověk poprvé naživu?**

Zkouška automatické odpovědi, při níž jedna osoba plní dvě role a ty samé záznamy jsou podávány samostatně v různých provedeních. Datum stále potřebuje důkazy pro oba limity.

Cases.realized Cases.lean 128

Můžeme napsat konkrétní matematický příklad výše uvedeného podmíněného argumentu. Jeho předpoklady se k sobě hodí.

Cases.machine Cases.lean 131

Necháme stroj odpovídat po smrti člověka a i skutečně nová odpověď později nedává žádnou záruku, že by ten člověk byl znovu naživu.

Cases.no\_identification Cases.lean 139

Nechte si celý experiment, smrt a pozdější odpověď. Jedna osoba může vyplnit zdroj i příspěvek, nebo dva lidé mohou vyplnit odděleně.

Cases. same\_records\_different\_gate Cases.lean 148

Nech si zprávy na každém místě a měň jen kabeláž. Jiná osoba se může stát tím, kterým musí projít každá cesta.

Calendar.unique\_time Calendar.lean 19

Po jedné smrti, dvě různá data nemohou být oba prvním dnem zpět do života.

Calendar.interval Calendar.lean 22

Abyste zjistili první návrat v daný den, vyloučte život v mezitím a potvrďte život do tohoto dne. Společně to stačí.

Calendar.third\_iff Calendar.lean 34

Den smrti počítej jako den první. První návrat třetího dne znamená, že osoba je stále mrtvá druhý den a naživu třetí den.

Calendar.date Calendar.lean 48

Pokud je osoba mrtvá každý den v intervalu a nová odpověď vyžadující ověření této osoby je potvrzena v termínu, můžeme určit první den zpět do života.

Calendar.inclusive Calendar.lean 56

Kombinujte smrt, pokračující absenci života ve druhém dni, novou odpověď ve třetím dni a pravidlo vyžadující osobní odpověď v jedné síti. První návrat je třetí den a čas života po smrti.

## 66

**Jak přesně se nová odpověď na den hodí?**

Nechte odpovědi pevné a měňte jen kalendář života. Najděte položky, které musí být "živý" a ty, které mohou zůstat prázdné.

Calendar.dies Calendar.lean 73

Ať už si pro tento kalendář vybereme datum návratu po prvním dni, den první odpovídá definici smrti.

Calendar.when Calendar.lean 76

Na kalendáři, kde život začíná a pokračuje od daného dne, je to opravdu první den zpět do života.

Calendar.test\_at Calendar.lean 84

Pokud se osoba vrátí v době odeslání a odesílá v době přijetí, smrt, osobní řeč a přenos mohou splňovat podmínky tohoto typu experimentu.

Calendar.any\_time Calendar.lean 91

Udržujte novou odpověď a všechna data při odesílání. První návrat k životu může nastat každý den po prvním dni až do dne odpovědi včetně.

Calendar.fixed\_data Calendar.lean 98

Stejná odpověď ve třetí den odpovídá jak návratu ve druhém dni, tak i prvnímu návratu ve třetí den.

Calendar.actual\_third Calendar.lean 106

Jeden konkrétní příklad je smrt prvního dne, žádný život druhého dne, nová odpověď třetího dne a první návrat toho dne. Tyhle podmínky mohou držet spolu.

Coverage.sound Coverage.lean 26

"Člověk může mluvit jen za života" vyžaduje, aby se každá chvíle osobního projevu započítávala mezi okamžiky života.

Coverage.range Coverage.lean 31

Vzhledem k časům, o kterých je známo, že žijí a rozmezí možného života, povolené kalendáře leží přesně mezi těmito hranicemi a zahrnují každý den osobního projevu.

Coverage.extremes Coverage.lean 38

Kdykoli mají podmínky řešení, nejmenší a největší možné sady dnů živých dávají platné kalendáře.

Coverage.complete Coverage.lean 47

Ať už jmenujeme kolikkoli termínů, abychom zjistili, zda požadované státy dodržují každý povolený kalendář, musíme zkontrolovat jen dva extrémní kalendáře.

## 67

**Jak daleko můžeme rozšířit záznam o činnosti?**

Porovnejte otázku o každém intervalu s otázkou mnohokrát nebo dokonce nekonečně mnohokrát.

Coverage.forced Coverage.lean 57

Bez jiných zákonů o životě je den zaručen jako den života přesně tehdy, když to vyžaduje existující záznam nebo potvrzená osobní řeč.

Coverage.excluded Coverage.lean 61

Když se tyto podmínky shodují, musí být osoba mrtvá v daný den přesně v době, kdy je povolený rozsah života vylučuje.

Coverage.after\_iff Coverage.lean 65

Aby byl život zaručen alespoň jednou po daném dni, musí záznam nebo osobní řeč přinutit alespoň jeden pozdější den, aby byl dnem života.

Coverage.finite\_limit Coverage.lean 74

Pokud nezávislé záruky a osobní zprávy končí na konečné datum, můžeme vždy přidat pozdější den bez života. Život navěky zůstává nedokázán.

Sequence.earlier Sequence.lean 15

Když se dřívější záznamy dvou soudů shodují, můžeme posunout hranici dřív a pozdější rozdíl v odpovědi stále zůstane.

Sequence.forever Sequence.lean 21

Smrt, pokračující absence života další den, požadovaná osobní role a skutečně nové odpovědi každý den od třetího dne na dál stačí k tomu, aby se od třetího dne každý den pokračoval život.

Sequence.past Sequence.lean 46

Systém, který v daném okamžiku v každém pokusu vysílá pouze jeden signál, může fungovat výhradně na základě informací, které jsou v daném okamžik již k dispozici.

Sequence.laws Sequence.lean 53

Pokud všechny zkoušky mají odlišné doby vysílání signálu, toto uspořádání jednoho signálu splňuje podmínky sítě.

Sequence.base Sequence.lean 67

I s jedním signálem na zkoušku můžeme mít společný zdroj a nevyhnutelnou stanici, která předává všechny informace.

## 68

**Neustálý proud odpovědí a neustálý život.**

Testování každý den od třetího dne dává nejsilnější záruku o čase. Abychom identifikovali osobu, potřebujeme ještě dva související záznamy o povolení.

Sequence.voice Sequence.lean 74

Tyto zkoušky splňují pravidlo osobní řeči, pokud a pouze pokud každý mluvčí je naživu v každém okamžiku, kdy by mohla mluvit.

Sequence.ask Sequence.lean 84

Porovnejte zkoušku s dřívějším signálem s zkouškou s pozdějším signálem. Můžeme detekovat nový rozdíl, když se vytratí dřívější signál.

Sequence.repeated Sequence.lean 100

Zkoušky uspořádejte tak, aby byl signál možný každý den od třetího dne. Pak můžeme denně testovat nové odpovědi.

Sequence.achieved Sequence.lean 106

Dáváme konkrétní příklad, který splňuje všechny podmínky sítě, a to smrt prvního dne, žádný život druhého dne a testování nových odpovědí každý den od třetího dne.

Sequence.intermittence Sequence.lean 120

Dokonce i nekonečně mnoho platných nových odpovědí na třetí, pátý, sedmý den a tak dále nechává prostor pro den bez života mezi nimi.

Identification.utterance Identification.lean 20

Když se zkoušky liší jen o jedno intervalo a identické dřívější záznamy ustoupí různým novým odpovědí, nevyhnutelná pošta ve skutečnosti pošle něco v tomto intervalu alespoň v jednom pokusu.

Identification. earlier\_source Identification.lean 38

V této deterministické síti je kontrola, zda se dřívější záznamy shodují v celé síti, rovnocenná kontrole pouze dřívějších záznamů na společném zdroji.

Identification.listed Identification.lean 46

Pokud mohou posílat zprávy pouze osoby uvedené v seznamu, musí být na seznamu osoba, která je v době nové odpovědi na místě, kde se tato odpověď musí vyslat.

Identification.identify Identification.lean 54

Dvě intervaly dávají nové odpovědi. Pokud stejná osoba zastává stejný post po celou dobu a pouze jeden kandidát je na obou seznamech způsobilých lidí, můžeme tuto osobu identifikovat.

## 69

**Jak dva testy mohou identifikovat B?**

Po obecném argumentu pro identifikaci osoby se kontrolují tři stálé kandidáty jeden po druhém. Seznam nám říká, kdo je způsobilý. Pořád musíme zjistit, kdo to udělal.

Identification.named\_date Identification.lean 63

Použijte síť a dvě odpovědi k identifikaci společného místa a osoby, která ho zastává. Přidejte potvrzenou smrt, žádný život ve druhém dni a osobní řeč pravidlo, aby se první návrat na třetí den.

Identification. named\_series Identification.lean 81

Také vyžadují test na nové odpovědi v každém intervalu od třetího dne. Pak následuje další život pro stejnou osobu, která je identifikována oběma seznamy.

Lists.overlap Lists.lean 38

Jen B může být na seznamu způsobilých osob v obou intervalech.

Lists.not\_single Lists.lean 41

Každý seznam má dva odlišné způsobilé lidi. Ani jeden seznam sám o sobě neidentifikuje jediného kandidáta.

Lists.past Lists.lean 46

Experiment se třemi lidmi nikdy nepoužívá informace, které přijdou až později.

Lists.laws Lists.lean 56

Tento konkrétní kabelovací diagram pro tři lidi splňuje všechny podmínky pro přenos.

Lists.pin Lists.lean 69

V tomto zařízení, kdykoli lidský stožár vysílá signál, kabeláž identifikuje stožár B a čas přidělený pro tuto zkoušku.

Lists.access Lists.lean 79

Každý osobní výstup z zařízení splňuje požadavky způsobilosti v okamžiku, kdy se vyskytne.

Lists.personal Lists.lean 84

Když je B ve velení, každý lidský výstup z zařízení se odehrává, zatímco osoba, která je za to zodpovědná, je naživu.

Lists.before Lists.lean 89

V příkladu B byl živý dříve, mrtvý první den a stále mrtvý druhý den.

## 70

**Změna jako protinázor k dřívější definici času**

Zkontrolujte si například tři osoby, pak porovnejte kalendář života s předchozí knihou. Srovnání odděluje předchozí výklady.

Lists.repeated Lists.lean 92

V každém intervalu od třetího dne můžeme najít dva pokusy s identickými historiemi až do tohoto bodu a různými odpověďmi poté.

Lists.realized Lists.lean 110

V našem příkladu najdeme první unikátní a nevyhnutelný příspěvek a identifikujeme jeho držitele jako B. Zjistili jsme, že B se poprvé vrátil k životu třetího dne a zůstal naživu čtvrtého dne.

Lists.continued Lists.lean 116

Stejný experiment se třemi osobami také splňuje podmínky pro pokračování testu každý den. Tím se potvrzuje pokračování života od třetího dne.

Lists.relay Lists.lean 124

A a C si to vezmou na řadě. Živá, oprávněná osoba stále posílá každou zprávu, zatímco B může zůstat mrtvý po celou dobu.

Comparison.exact17 Comparison.lean 28

Podle výkladu, který byl přijat v předchozí knize, je bod 17 ekvivalentní prvnímu návratu k životu podle lidské přirozenosti třetího dne.

Comparison.transport17 Comparison.lean 36

Jakmile se osoba a den smrti explicitně shodnou, bod 17 v předchozí knize a první návrat třetího dne v novém kalendáři se navzájem naznačují.

Comparison.pattern17 Comparison.lean 41

Předchozí kniha už vyžaduje, aby život pokračoval. Když bude mít bod 17, tak se určí stav každého dne po smrti.

Comparison.projection Comparison.lean 56

Porovnejte kalendář života s dnem smrti. Každý kalendář, který odpovídá položce 17, může také odpovídat příkladu z předchozí knihy, kde platí všech 31 položek. Tento výsledek se týká pouze tohoto sloupce.

Comparison.instantiates Comparison.lean 68

Příklad s pokračujícím životem od třetího dne odpovídá časovému sloupci modelu v předchozí knize, který splňuje všech 31 položek.

## 71

**Srovnání s položkou 17 předchozího svazku**

Zkontrolujte jen kalendář života od dne smrti. Další podmínky předchozí knihy musíme dodávat samostatně.

Comparison.never Comparison.lean 73

Kalendář bez návratu k životu se nemůže hodit do položky 17 v předchozí knize.

Comparison.old\_independent Comparison.lean 77

Stejná zaznamenaná zpráva a osoba se vejde do dvou kalendářů. Jeden odpovídá časovému sloupci plného předchozího příkladu. Ten druhý selže dokonce u bodu 17.

Comparison. fresh\_independent Comparison.lean 87

I když je zjištěna nová odpověď a skutečný návrat k životu po smrti, první datum se může lišit. Jeden kalendář splňuje dřívější časové podmínky a druhý je neplní.

Comparison.alternative Comparison.lean 102

Jakmile shodneme osobu a čas, potvrďte absenci života ve druhém dni a novou osobní odpověď ve třetím. Následuje bod 17 v dřívějším čtení.

Comparison.nonvacuous Comparison.lean 111

Platný soubor dat opravdu splňuje tyto další požadavky dohromady. Tento závěr platí bez jakéhokoli rozporu mezi podmínkami.

Comparison.complete\_time Comparison.lean 121

S každodenními novými odpověďmi a ostatními požadavky může kalendář vyhovovat kompletnímu staršímu modelu. Dříve uvedený příklad stále doplňuje ostatní sloupce.

Comparison.gaps\_matter Comparison.lean 132

I při prvním návrhu na třetí den kalendář s mezerami mezi střídavými dny odpovědí nesplňuje dřívější požadavek na kontinuitu. Nemůže to být v plném znění bodu 17.

Comparison.read\_day Comparison.lean 143

Vyberte si libovolný začátek a osobu. Když se kalendáře shodnou, můžeme ověřit, že se objevil první návrat.

## 72

**Zpátky k předpokladu, že něco existuje**

V každé neprázdné doméně můžeme vyplnit dva protilehlé kalendáře života, pokud ostatní matematické podmínky ponechávají kalendář volný.

Comparison.named\_route Comparison.lean 150

Necháváme otevřené, která role je rozhodující. Z sítě, dvou seznamů kvalifikací a nové odpovědi se odvozuje, kdo se na úkol ujme a že první zotavení nastane třetí den. Identifikace této osoby s osobou z předchozího svazku vyžaduje samostatný argument.

Comparison.three\_people Comparison.lean 161

Příklad se třemi lidmi uvádí kalendář, který odpovídá položce 17 v předchozím svazku. Daty se shodují. Ještě musíme zjistit, že osoba v experimentu je historický Ježíš.

Comparison.no\_name\_rescues Comparison.lean 171

V příkladu, kde po smrti nikdo znovu nežije, ani volba jmen a dat po smrti nám nemůže dát shodu s bodem 17.

Comparison.necessary\_part Comparison.lean 186

Pokud kalendář života a smrti odpovídá úplnému vzoru z předchozího svazku, odpovídá také položce 17 tohoto vzoru.

Comparison.arbitrary\_name Comparison.lean 197

Vyberte si kteréhokoliv kandidáta. Můžeme dát dva kalendáře dohromady do druhého dne. Po tomto se jedna z nich shoduje s časovým sloupcem úplného předchozího příkladu a druhá nevyhovuje položce 17 pro všechny.

Comparison.free\_background Comparison.lean 216

Jakékoliv další pozadí s neprázdným příkladem, který ponechává kalendář života volný, stále umožňuje tyto dva opačné dokončení.

Comparison. from\_bare\_existence Comparison.lean 224

Neprázdná doména sama o sobě nezaručuje, že někdo zemře a vrátí se, jak požaduje bod 17, ani nevylučuje kalendář, který odpovídá úplnému předchozímu příkladu.

Stránky · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Vnitřní struktura existence](book-3-1.md#1)

[Průvodce čtením](README.md) · [Čtěte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Bible otázky (265)](questions.md) · [Co předpokládáme (144)](premises.md) · [Co můžeme uzavřít (49)](claims.md)
