# Credo · 3 · Vnútorná štruktúra existencie · 81–92

[Sprievodca čítaním](README.md) · [Čítajte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Biblické otázky (265)](questions.md) · [Predpoklady (144)](premises.md) · [Čo môžeme uzavrieť (49)](claims.md)

slovenčina · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Index jazykov](../../LANGUAGES.md)

> Tento text bol preložený počítačom a môže obsahovať chyby. Skôr ako vyučujete, porovnávajte tento preklad s originálom. Anglický text sa objavuje tam, kde chýba preklad.

Toto čitateľské vydanie sa riadi pôvodnými číslami strán. Skontrolujte v origináli diagramy, vzorce a pokusy.

Stránky · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Vylučovanie nemožných vzoriek**

Príliš silné predpoklady možno nebudú možné splniť. Taktiež overujeme, či aspoň jeden stroj dokáže vyčítať tieto hodnoty.

Evidence.sample\_of\_pattern Evidence.lean 11

Vezmite si akýkoľvek kompletný kalendár, ktorý zostane po uzdravení navždy. Každá konečná časť od začiatku spĺňa príslušné požiadavky na pozorovanie.

Evidence.possible Evidence.lean 14

Pre kladné k a m je najmenšia hranica, ktorá umožňuje vzorku, k plus menšia z m a 2.

Evidence.useful Evidence.lean 28

Aby bola vzorka možná a aby sa zaručilo trvalé získavanie, musí byť viazaná hodnota minimálne k plus 2 a striktne menšia ako k plus m.

Evidence.least\_days Evidence.lean 33

Predpokladajme, že známa horná hranica n je aspoň k plus 2. Najkratšia doba odpovedí áno, ktorá dáva záruku je presne n mínus k plus 1 deň.

Evidence.every\_cut Evidence.lean 48

Bez ohľadu na počet odpovedí, ktoré vidíme, pokiaľ sú povolené k plus m stavy, stále máme protinázor záruky.

Evidence.four Evidence.lean 53

Pri štyroch štátoch sú možné aj dvojdňové a trojdňové stretnutia s "áno". Len dlhšia zaručuje trvalosť.

## 82

**Hodiny s celým číslom, ktoré môžeme otáčať dozadu.**

Hodinky pridávajú jeden krok. Nastavte nulovú hodnotu a zachovajte krok aj východiskový bod. Zostáva len funkcia identity. Stále môžeme zmeniť test na čítanie hodín.

Shift.reversible Shift.lean 16

Pridanie jedného na každom kroku na rovnici celých čísel nikdy nezlučuje stavy a každá pozícia má predchodcu.

Shift.forwards Shift.lean 19

Začnite od nuly na rovnici a každý deň pridávajte jednu. Číslo dňa potom zodpovedá dosiahnutému celému číslu.

Shift.unbounded Shift.lean 26

Hodiny s celými číslami navždy navštevujú nový stav. Žiadna konečná hranica nezahŕňa jeho dosiahnuteľné stavy.

Shift.commutant Shift.lean 32

Každá funkcia od celé hodiny k sebe, ktorá zachováva svoj krok posúva celú čiaru o pevnú vzdialenosť.

Shift.rigid Shift.lean 55

Ak tiež ponecháme nulu fixnú, aj posun musí byť nulový. Každý bod zostane tam, kde je.

Shift.without\_origin Shift.lean 60

Bez určeného východiskového bodu, vlastnosť nezmenená pri každej zmene názvu, ktorá zachováva kroky, dáva rovnakú odpoveď v ľubovoľných dvoch bodoch.

Shift.template Shift.lean 70

Celkové hodiny a jedna pevná skúška môžu spôsobiť prerušenie ľubovoľnej zvolenej dĺžky, po ktorom nasleduje trvalé áno.

Shift.alternative Shift.lean 77

Ďalší test súhlasí v nekonečnej minulosti až do posledného dňa prerušenia a potom už nikdy nepovie áno.

Shift.any\_horizon Shift.lean 91

Vyberte si ľubovoľný posledný deň pozorovania. Vždy môžeme prejsť na test, ktorý bude v poriadku počas dňa a potom sa to okamžite zmení.

Shift.unforced Shift.lean 103

Nastavte celé hodiny a východiskový bod. Zmena iba testu môže vytvoriť akýkoľvek kalendár od nuly.

## 83

**Skryté informácie na začiatku**

Použite rovnaký reverzibilný krok a rovnakú pevnú skúšku. Tentokrát je v počiatočnom stave prepínač, ktorý sa ešte nezjavil v predchádzajúcich odčítaniach.

Hidden.orbit Hidden.lean 18

V stave, ktorý obsahuje prepínač, krok mení len čas. Ten spínač zostane v mieste.

Hidden.reversible Hidden.lean 20

Aj keď je spínač v úplnom stave, stále môžeme sledovať každý krok späť.

Hidden.state\_at Hidden.lean 25

Začnite s vypínačom v jednej polohe. Po ľubovoľnom počte dní dosiahneme príslušný dátum s nezmeneným prepínačom.

Hidden.twin Hidden.lean 33

Obe nastavenia spínača sú v minulosti v súlade až do posledného dňa prerušenia. Potom jeden hovorí trvalé áno a druhý už nikdy viac nevie povedať áno.

Hidden.both\_gaps Hidden.lean 50

Oba východiskové body skutočne pasujú k pôvodnému "áno" a k nasledujúcemu prerušeniu. Predmety sú konzistentné.

Hidden.two\_outcomes Hidden.lean 54

Pod rovnakým pravidlom a testom, jeden východiskový bod nakoniec dáva áno navždy, zatiaľ čo druhý nikdy nedá ďalšie áno.

Hidden.same\_full\_state Hidden.lean 61

Ak sa úplné stavy v dvoch prípadoch skutočne zhodujú, údaje po rovnakom počte ďalších krokov sa tiež zhodujú.

Hidden.externally\_distinct Hidden.lean 67

Žiadny preklad nemôže zachovať denný krok a čítanie, pričom sa prvý východiskový bod posúva k druhému.

## 84

**Dolná hranica na dvoch kombinovaných cestách**

Jeden kalendár sa navždy obnoví včas. Ďalší súhlasí, ale neskôr sa mu to nepodarí. Spočítajte všetky odlišné stavy, ktoré spoločne navštívia oba smery.

Diverge.mismatch Diverge.lean 16

Ak dva záznamy na jednom stroji začínajú rovnako, skorší tmavý otvor nemôže zdieľať svoj stav s neskorším sledovaným otvorom na druhej ceste. Pre počiatočný časový úsek skontrolujte aj ďalšie čítanie.

Diverge.bad\_segment Diverge.lean 34

Na ceste, ktorá neskôr zlyhá, musí byť každý stav od nuly až po posledné známe áno odlišný.

Diverge.aligned Diverge.lean 41

Ak sa cesty stretávajú v rovnakom čase alebo sa zlyhávajúca cesta spojí s trvalým úsekom druhej cesty príliš skoro, nemôžu sa oddeliť tak, ako je to potrebné.

Diverge.apart Diverge.lean 53

Žiadny z prvých k plus 2 stavov na ceste trvalého uzdravenia sa nemôže zdieľať s prvými k plus m stavmi na druhej ceste.

Diverge.cost Diverge.lean 63

Pridajte dve nesúvislé skupiny stavov. Jeden stroj musí mať priestor aspoň na dva stavy k plus m plus 2.

## 85

**Môže ten istý stroj obsiahnuť dve budúcnosti?**

Rovnaká čiara s koncovým bodom, dvoma východiskovými bodmi a jednou sériou meraní. Vidieť aspoň jeden znak uzdravenia je dôležité.

Common.offset Common.lean 17

Nech dva ukazovatele sledujú rovnakú priamu čiaru. Vodič začína na slotu k plus m a končí na poslednom slotu.

Common.persistent Common.lean 27

Z vedúceho východiskového bodu máme presne k tmavých otvorov, po ktorých nasleduje trvalé svetlo.

Common.early Common.lean 36

Od posledného východiskového bodu sa údaje môžu zhodovať s prvou cestou v celej vzorke za predpokladu, že sme už zaznamenali určité zotavenie.

Common.extinguished Common.lean 45

Jeden slot po poslednom pozorovaní, zadný ukazovateľ dáva znova nie.

Common.witness Common.lean 53

Podľa rovnakého pravidla a výkladu tieto dva východiskové body skutočne poskytujú požadovaný nesúhlas.

Common.budget Common.lean 62

Priprava s dvojitým k plus m plus 2 stavmi má priestor pre obe cesty.

Common.sharp Common.lean 72

Akonáhle sme pozorovali obnovenie, zdieľaný stroj môže vyprodukovať tento nesúhlas presne, keď má aspoň dvakrát k plus m plus 2 stavy.

Common.against\_known Common.lean 78

Predpokladajme, že vieme, že jeden východiskový bod dáva trvalé uzdravenie a celkový počet štátov klesne pod prah nezhody. Ďalší východiskový bod, ktorý zodpovedá vzorke, musí zodpovedať aj celému kalendáru.

Common.seven\_or\_eight Common.lean 85

Po dvoch dňoch "nie" a dvoch "áno" sedem spoločných štátov nemôže prijať obe budúce. Osem plechovok.

## 86

**Keď ešte nevidíme jediné zotavenie**

M rovná sa nule sa považuje za samostatnú hodnotu. Konštrukcia na predchádzajúcej strane potrebuje kladné m.

Before.disjoint Before.lean 9

Predtým, než sme videli akékoľvek zotavenie, prvé dva sloty druhej cesty tiež nemôžu zdieľať prvé k plus 2 stavy potrebné pre trvalú cestu.

Before.cost Before.lean 32

Spočítajte oba východiskové body spolu. Táto nejednoznačnosť vyžaduje aspoň k plus 4 úplné stavy.

Before.on\_time Before.lean 62

V ďalšom príklade, začatie od nuly nás vezme do cieľového bodu včas a tam nás nechá.

Before.waits Before.lean 72

Druhý ukazovateľ začína na slotu k plus 2 a najprv sa presúva na špeciálny čakací slot.

Before.range Before.lean 77

Ak sa druhý ukazovateľ nikdy uvoľní, zostáva v čakacom priestore od prvého kroku ďalej.

Before.later Before.lean 87

Ak sa uvoľní, druhý ukazovateľ sa pripojí k pôvodnej ceste do koncového bodu o jeden krok neskôr.

Before.different Before.lean 98

Dve nastavenia pre uvoľnenie dávajú druhému ukazovateľovi buď žiadne ďalšie odpovede áno, alebo návrat o jeden deň neskôr, ako bolo plánované.

Before.witness Before.lean 110

Oba príklady nesúhlasu, deň oneskorenia a žiadneho návratu, používajú len k plus 4 stavy.

Before.zero\_boundary Before.lean 139

Predtým, než uvidíme akékoľvek zotavenie, presná spodná hranica pre model s nesúhlasom je k plus 4.

Before.all\_lengths Before.lean 147

Pred prvým novým "áno", je dolná hranica k plus 4. Keď uvidíme nové "áno", stane sa to dvakrát k plus m plus 2.

## 87

**Každé čítanie odteraz**

Stroj má východiskový bod, krok a test na jeho čítanie. Dva stavy sa dajú rozlíšiť, ak v budúcnosti budú mať odlišné hodnoty.

Observer.suffix Observer.lean 27

Začnite znova nahrávať v stave dosiahnutom po n krokoch. Čítame časť pôvodného záznamu od miesta n ďalej.

Observer.shift Observer.lean 32

Zostúpte z daného stavu a potom začnite čítať. Toto je presne prvý záznam z pôvodného záznamu.

Observer.preserves Observer.lean 38

Preklad, ktorý zachováva kroky a čitateľnosť, zachováva aj všetky budúce čitateľnosti z každého stavu.

Observer.agreement Observer.lean 44

Zhodnite aj výchozné body a všetky kalendáre pred a po preklade budú v súlade.

Observer.route Observer.lean 48

Preklad zachovávajúci začiatok a krok zodpovedá úplným štátom, ktoré obe strany navštevujú každý deň.

Observer.one\_route Observer.lean 52

Ak je každý stav dostupný od začiatku, môže sa zachovať maximálne jeden preklad, počiatočný bod, krok a odčítania.

Observer.into\_reduced Observer.lean 58

Predpokladajme, že všetky štáty na oboch stranách sú dosiahnuteľné a budúcnosť rozlišuje štáty na prijímajúcej strane. Identické záznamy poskytujú jedinečný preklad pokrývajúci celý tento systém.

## 88

**Ako môžeme odstrániť nezhody, ktoré nie sú viditeľné?**

Nahradiť každý stav s celým budúci záznam začína tam. Rozlišné záznamy poskytujú minimálny počet rozlišiteľných stavov, ktoré potrebujeme, hoci niektoré vnútorné stavy môžu zostať skryté.

Minimal.reconstruction Minimal.lean 10

Dva stroje so všetkými nadbytočnými stavmi odstránenými poskytujú rovnaký záznam presne vtedy, keď je jedinečná zhoda ich celých štruktúr.

Minimal.path Minimal.lean 34

Zvyšné časti kalendára ako stavy. Po n krokoch máme časť začínajúcu v režime n.

Minimal.actual Minimal.lean 44

Stroj, ktorý bol postavený z zostávajúcich častí, denno-denne číta pôvodný kalendár.

Minimal.reduced Minimal.lean 50

Každá z týchto častí je dosiahnutelná, a akékoľvek dva odlišné časti poskytujú rôzne výklady v niektorej chvíli.

Minimal.compress Minimal.lean 62

Ak je každý stav v pôvodnom stroji dosiahnuteľný, existuje jedinečný spôsob, ako ho zmapovať na stroj, pričom sa zachovajú len rozlišiteľné pokračovania.

Minimal.tails Minimal.lean 67

Znížený stroj má najviac n stavov presne vtedy, keď sa zhodujú dva z prvých n plus 1 pokračovaní.

Minimal.lower Minimal.lean 74

Každá horná hranica dosiahnuteľných stavov stroja, ktorý vyrába rovnaký kalendár, musí zahŕňať počet stavov zníženého stroja.

Minimal.exact\_memory Minimal.lean 79

Môžeme vytvoriť kalendár s najviac n stavmi? Musíme len skontrolovať, či štandardný stroj postavený z možných pokračovaní spĺňa tento limit.

Minimal.price Minimal.lean 86

Na trvalé zotavenie po k po sebe nasledujúcich tmavých otvoroch s k pozitívnym k potrebuje redukovaný stroj presne k plus 2 stavy.

Minimal.invisible Minimal.lean 95

Ten istý kalendár môže pochádzať z konečnej série krokov alebo z hodiniek s celým číslom, ktoré navždy navštevujú nové polohy.

## 89

**Aký náznak identity nám môže kalendár poskytnúť?**

Prvá pozícia už bola identifikovaná nezávisle. Pri hľadaní druhého rozlište medzi testovaním len obmedzeného vzorku a vedením vopred, že niekto zapadá do celého kalendára.

Identify.source Identify.lean 14

Ak sa musí zachovať známa zhoda s prvou osobou, zdrojom odlišnej druhej pozície musí byť iná kvalifikovaná osoba.

Identify.one\_match Identify.lean 19

S tromi na každej strane a prvým už identifikovaným, je celý zápas jedinečný presne vtedy, keď sa kvalifikuje len jeden z ostatných dvoch.

Identify.detect Identify.lean 48

Ak každá cesta používa menej stavov ako prah pozorovania, jeden kandidát, ktorý prejde vzorkou, sa rovná jedinečnej zhode, ktorá sa hodí do celého kalendára.

Identify.known\_source Identify.lean 56

Predpokladajme, že už vieme, že jedna osoba sa hodí do celého kalendára a že obaja majú príliš málo stavov, aby mohli skryť nesúhlas. Potom len tá osoba môže odovzdať vzorku.

Identify.zero\_known Identify.lean 63

Ak ešte nemáme potvrdenú nájdu, ale stále vieme, že presne jedna osoba sa hodí, kombinovaný počet pod k plus 4 stavov nám tiež umožňuje identifikovať túto osobu zo vzorky.

Recognition.fits Recognition.lean 16

Uveďte východiskové body pre oboch kandidátov v tom istom systéme. Teraz môžeme použiť kombinovanú hranicu pre dve cesty v príklade s tromi osobami.

Recognition.distinguishes Recognition.lean 25

V páre divergentných ciest sa presne jedna osoba zapája do celého kalendára, ale konečná vzorka ju nedokáže jednoznačne identifikovať.

Recognition.sharp Recognition.lean 39

Ak vieme, že presne jedna osoba sa hodí do celého záznamu, presný stav, ktorý zaručuje identifikáciu konečnými pozorovaniami, závisí od toho, či sme už videli prvé zotavenie.

Recognition.demo\_small Recognition.lean 58

V demonštrácii cesta z východiskového bodu každej osoby navštevuje najviac štyri úplné stavy.

Recognition.demo\_sample Recognition.lean 68

Len jeden z ostatných dvoch ľudí v demonštrácii odpovedal nie počas prvých dvoch dní a áno od tretieho do piateho dňa.

Recognition. demo\_identifies Recognition.lean 75

V tomto príklade, ak je daná prvá osoba a odlišná druhá pozícia, konečná vzorka určuje jedinečnú platnú tabuľku zhody.

## 90

**Pôvodná operácia v predchádzajúcom zväzku a položke 8**

Nasledujúce porovnania obsahujú prvé dve knihy samostatne. Tu porovnávame jednovýhodnotenú operáciu v tejto knihe s predchádzajúcim generujúcim systémom a pýtame sa, či samotná operácia môže vyriešiť tri mená.

Calibration.number Comparison.lean 14

Obe knihy vyjadrujú "presne tri osoby" odlišne. Kontrola každej časti ukazuje, že výrazy sú ekvivalentné.

Calibration.generation Comparison.lean 23

Reflexiva a generácia podmienok v predchádzajúcej knihe postačujú na to, aby jej operácia párovania spĺňala požiadavky tejto knihy na výmeny a svojvoľné premenovanie.

Calibration.all\_choices Comparison.lean 37

Vezmite operáciu v tejto knihe a vyberte si ľubovoľných dvoch ľudí ako východiskový bod a jeho prototyp. Môžeme dokončiť systém, ktorý spĺňa podmienky predchádzajúcej generácie.

Calibration.forget\_origin Comparison.lean 50

Pri viac ako jednej osobe, odložte skorší východiskový bod a reflexie. Podmienky pre zvyšnú operáciu sú presne naše dve pravidlá.

Calibration.built\_in Comparison.lean 60

Predchádzajúca interpretácia zahŕňa výrobné podmienky podľa definície. Operácia, ktorú vykonáva, automaticky spĺňa nové pravidlá.

Calibration.eight Comparison.lean 63

V bode 8 v predchádzajúcej knihe sa hovorí, že Otec, Ježiš a Duch Svätý sú odlišní a spolu predstavujú všetky tri osoby, o ktorých sa hovorí.

Calibration.named\_points Comparison.lean 67

V rámci úloh uvedených v bode 8 uplatnenie pôvodnej operácie na Otca a Ježiša dáva zostávajúcu osobu.

Calibration.every\_eighth Comparison.lean 76

Keď sa nám podarí určiť, ktoré dve osoby v novom modeli zodpovedajú Otcovi a Ježišovi, tretie zhody a celý stôl sú jedinečné.

Calibration.no\_second Comparison.lean 82

Identifikujte len otca a dve zhody zachovajú celú operáciu. Jedna z nich spája určitú osobu s Ježišom, druhá nie.

## 91

**Denné hodnoty v položke 17**

Porovnaj len stĺpec zaznamenávajúci ľudský život od dňa smrti v staršom modeli. Jeho interpretácia už vyžaduje, aby život pokračoval po uzdravení.

Calibration.Days.clock Comparison.lean 100

Deň smrti sa počíta ako prvý deň. Pridajte prvé áno k starému záznamu s áno od tretieho dňa na ďalší, aby ste získali nový vzor.

Calibration. Days.projection Comparison.lean 115

V stĺpci, ktorý je v súlade s bodom 17 predchádzajúceho zväzku a so vzorom všetkých 31 položiek, pridanie počiatočného "áno" dáva nepretržitú sériu "áno" odpovedí, ktoré začínajú presne tretí deň.

Calibration. Days.admissible Comparison.lean 121

Niektoré pevné skúšky môžu zodpovedať stĺpci kalendára staršieho modelu spolu s dňom nula presne vtedy, keď sa úplný stav dňa dva nikdy neopakuje.

Calibration.Days.same\_law Comparison.lean 128

Ak sú možné prvé dva dni bez, pevné pravidlo stále nemôže prinútiť každú povolenú skúšku, aby sa prispôsobila kalendáru položky 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Ak krok nikdy nezlučuje štáty a získame kalendár vrátane dňa nula a položky 17, žiadna konečná horná hranica nemôže pokrývať štáty.

Calibration. Days.hidden\_state Comparison.lean 139

Podľa rovnakého pravidla a skúšky dve nastavenia spínača poskytujú rovnaké skoršie záznamy. Jeden z nich sa zhoduje s kalendárom modelu, ktorý spĺňa všetky 31 položiek. Druhý sa ani nezúčastňuje na kalendári položky 17.

Calibration.Days.enough Comparison.lean 148

S maximálne štyrmi stavmi, prechod vzorky cez piaty deň nám dáva model všetkých 31 položiek, ktoré zodpovedajú tomuto stĺpcu.

Calibration. Days.insufficient Comparison.lean 152

Štvormiestna cifernica s rozsvieteným svetlom v dňoch tri a štyri sa nemôže zmestiť do celého kalendára predchádzajúcej položky 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Bez obmedzenia na stavy, akákoľvek konečná séria pozorovaných odpovedí áno umožňuje dva pokračovania. Jeden sa zhoduje s stĺpcom a jeden sa nezhoduje.

## 92

**Porovnanie identity a kalendára**

Stále porovnávame len jednu identitu a jeden stĺpec kalendára. Predchádzajúci model spĺňa všetky 31 položiek. Ďalšie údaje zodpovedajúce týmto dvom znakom stále potrebujú nezávislé dôvody pre všetkých 31.

Calibration.Joint.dated Comparison.lean 182

Pre konkrétny starší model, ktorý už spĺňa bod 17, je tento kalendárny vzor knihy ekvivalentný s "áno" v deň nula a s "akceptáciou" deň po dni od smrti.

Calibration. Joint.coordinate Comparison.lean 188

Po stanovení predchádzajúcich podmienok kalendára je porovnanie prvých osôb a denných odčítaní ekvivalentné podmienke nového projektu na porovnanie dvoch pozícií.

Calibration. Joint.identification Comparison.lean 195

Ak predchádzajúci model spĺňa všetky 31 položiek a každá cesta navštívi najviac štyri stavy, jedinečný kandidát, ktorý prejde vzorkou, dáva presne jeden spôsob, ako zhodovať identitu pomocou tohto stĺpca.

Calibration. Joint.actual\_example Comparison.lean 201

Medzi skoršími modelmi, ktoré sme vlastne zostavili, jeden sa jedinečne zhoduje s našou demonštráciou na prvej osobe a jednom stĺpci kalendára.

Calibration. Joint.same\_record Comparison.lean 210

Zmeňte skrytý spínač vybraného kandidáta. Každý záznam zostáva rovnaký do druhého dňa.

Calibration.Joint.detected Comparison.lean 222

Keď už jeden z troch ľudí je zhodný s prvým, zapnutie vypínača inej osoby môže poskytnúť jedinečnú zhodu s týmito dvoma informačnými kúskami v skoršom modeli.

Calibration.Joint.nobody Comparison.lean 236

Keď sa vypne, kalendár od smrti nesplní bod 17 predchádzajúcej knihy pre každú osobu, ktorú by sme si mohli vybrať.

Calibration. Joint.all\_structure Comparison.lean 241

Udržujte trojčlennú operáciu, prvú osobu, pravidlo, test a prvé dva dni. Rozdiel v treťom dni môže zanechať jednu stranu s jedinečným zápasom a druhú bez žiadnej.

Stránky · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Niekoľko predpokladov a kresťanská náuka](book-4-1.md#1)

[Sprievodca čítaním](README.md) · [Čítajte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Biblické otázky (265)](questions.md) · [Predpoklady (144)](premises.md) · [Čo môžeme uzavrieť (49)](claims.md)
