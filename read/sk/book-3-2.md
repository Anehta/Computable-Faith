# Credo · 3 · Vnútorná štruktúra existencie · 41–80

[Sprievodca čítaním](README.md) · [Čítajte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Biblické otázky (265)](questions.md) · [Predpoklady (144)](premises.md) · [Čo môžeme uzavrieť (49)](claims.md)

slovenčina · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Index jazykov](../../LANGUAGES.md)

> Tento text bol preložený počítačom a môže obsahovať chyby. Skôr ako vyučujete, porovnávajte tento preklad s originálom. Anglický text sa objavuje tam, kde chýba preklad.

Toto čitateľské vydanie sa riadi pôvodnými číslami strán. Skontrolujte v origináli diagramy, vzorce a pokusy.

Stránky · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Ako malý môže byť jeden stroj?**

Teraz je otázka prísnejšia ako v príklade s číslicou. Obe budúce musia používať jeden stroj s rovnakými krokmi, svetlom a tabuľkou stavov. Iba východiskový bod sa môže líšiť.

Po k tmavých otvoroch A označte cestu s trvalým osvetlením. Po rovnakej prerušení zostane B tiež osvetlená po m otvoroch, ale neskôr sa zotmie. Obaja k a m sú kladné. Spočítaj jednotlivé stavy, ktoré obe cesty navštevujú spoločne.

Tu máme dve odpovede nie, po ktorých nasledujú dve odpovede áno. A potrebuje aspoň štyri štáty. B potrebuje štyri ďalšie sloty, ktoré nemôže zdieľať s A. Zodpovedajúce farby ukazujú len to, že denné hodnoty sú v súlade.

**Prečo sa môžu podeliť o tak málo miest?**

A má k plus 2 rôzne stavy od otvoru 0 do prvého návratu svetla. B potrebuje k plus m viac od otvoru 0 cez otvor pred posledným pozorovaným svetlom. Dokonca ani počiatočný stav sa nemôže predčasne opakovať. V opačnom prípade by tmavé otvory po štartovaní padli do osvetleného úseku.

Ani tieto dve skupiny sa nemôžu prekrývať. Rôzne tmavé otvory sú rôzne vzdialenosti od prvého svetla. Po otváracom svetle nasleduje tma, zatiaľ čo po trvalom svetle nikdy nie je. Ak sa tieto dve cesty stretnú v rovnakom čase, ich budúcnosť bude navždy rovnaká a B už nikdy nemôže ísť do temna.

Pridajte dve sady slotov, ktoré nemôžeme znovu použiť. Toto je minimálny počet stavov, ktoré musí mať jeden stroj, aby mohol zvládnuť obe cesty.

<code dir="ltr">Dolná hranica = (k + 2) + (k + m) = 2k + m + 2</code>

S k a m obidvoma 2 dostaneme 8. Predchádzajúci výsledok 4 bol pre jednu cestu. Tu počítame obe cesty v jednom systéme s dvoma možnými východiskovými bodmi.

## 42

**Skúsme priamu líniu ôsmich buniek.**

Je osem štátov dosť? Uložiť ich v rade zľava doprava. Pohyb jeden miesto doprava, kedykoľvek je to možné a zostať na konci, keď sa dostanete.

A začína na 4 a B na 0. Čítanie pod každým otvorom je pevné. A dosiahne koniec ako prvý. B prejde ďalším úsekom temnoty.

| Deň | Nula | Jeden. | Dva. | Tri. | Štyri | Päť. |
| --- | --- | --- | --- | --- | --- | --- |
| Poloha A | 4 | 5 | 6 | 7 | 7 | 7 |
| Poloha B | 0 | 1 | 2 | 3 | 4 | 5 |
| Svetlo pre A | Na | Vypnutie | Vypnutie | Na | Na | Na |
| Svetlo pre B | Na | Vypnutie | Vypnutie | Na | Na | Vypnutie |

**Kde sa rozlišujú dva ukazovatele**

A zostáva na konci od tretieho dňa. V štvrtý deň B dosiahne východiskový bod A, stále svieti. O krok neskôr B dosiahne A prvý tmavý otvor. B sa nakoniec zastaví aj pri osvetlenom otvoru, ale tento jeden temný deň už vyvrátil, že od tretieho dňa už nikdy nebude tma.

Po dvoch odpovediach nie a dvoch odpovediach áno, môže odpoveď zostať áno navždy? Aby sa dva štartovacie body na jednom stroji nezhodli, sedem štátov je nedostatočných a osem je dostatočných.

<code dir="ltr">Obmedzujte obe cesty do 7 štátov a nezhoda je nemožná. Ak budeme mať 8 môžeme napísať kompletnú tabuľku.</code>

## 43

**Hraničný prípad sme sa mýlili**

Čo ak nastavíme počet pozorovaných dní na nulu? Musíme urobiť viac ako len zmeniť vzorec. Tu presne zlyháva naša prvá priama čiara.

V poslednom návrhu B dosiahne počiatočný bod A v poslednom pozorovanom dni svetla. Ale ak naše pozorovania prestanú na druhý deň, potom sme po prerušení nevideli žiadne svetlo. Ak by sme v ten deň zobrazili B od A, to by znamenalo nesprávny výsledok posledného tmavého miesta.

**Pridať dva stavy**

A stále prechádza cez štyri stavy, svetlo, dve tmavé otvory a trvalé svetlo. Dajte B samostatný rozsvietený štart a tmavý čakací otvor. B tam vstúpi prvý deň a môže tam zostať druhý deň. Nechajte tam B navždy a svetlo sa nikdy nevráti. V inej verzii B vstúpi do prvého temného priestoru A na druhý deň a zotaví sa o deň neskôr ako A.

| Posledné pozorovanie | Litové čítania pozorované po obnovení | Minimálny celkový počet, ktorý umožňuje dve pokračovania |
| --- | --- | --- |
| Druhý deň | 0 | 6 štátov |
| Tretí deň | 1 | 7 štátov |
| Štvrtý deň | 2 | 8 štátov |

Kým sa nezačne zotavovať, B nemôže zdieľať svoje prvé dve pozície s minimálnou množinou, ktorú A potrebuje. Dve ďalšie pozície stačia.

<code dir="ltr">Keď je m = 0, dolná hranica je k + 4. Používajte 2k + m + 2 len vtedy, ak je m väčšie ako 0.</code>

Keď je k rovné 2, aj nesprávny vzorec dáva 6. Skús trojdňovú prestávku a stará formula dáva 8, zatiaľ čo nová konštrukcia potrebuje len 7. Správna odpoveď na jeden príklad stále vyžaduje dôkaz.

## 44

**Čo môžeme rekonštruovať z úplného denníka?**

Predstavte si, že máme záznam od prvého dňa, ktorý sa tiahne nekonečne ďaleko do budúcnosti. Mohli by sme teraz určiť úplný stav za každým dňom?

Pre každý deň vystrihnúť ten deň a celý záznam, ktorý nasleduje. Ak sa dve takéto úseky zhodujú od začiatku do konca, žiadny test založený na budúcich odčítaniach tohto svetla nemôže rozlíšiť tieto dva momenty. Spočítaj ich ako jeden pozorovateľný stav.

Ak tú istú postupnosť v kalendári čítame od rôznych miest, prvé štyri pokračovania sa od seba líšia. Ďalej sa už iba opakuje stav, v ktorom je všetko rozsvietené.

**Vytvorte stroj z denníka**

Každé odlišné pokračovanie sa musí považovať za stav. Prečítajte si svetlo z prvého záznamu a urobte krok tým, že ho pustíte. Začnite s celým denníkom. Stroj nám dáva pôvodné údaje deň čo deň. Každý stav je dosiahnuteľný a akékoľvek dva odlišné stavy nakoniec poskytujú rôzne odčítania.

Odstráňte nedosiahnuteľné stavy z oboch strojov a skombinujte stavy, ktoré nikdy nebudeme vedieť odlíšiť. Rovnaký úplný záznam potom poskytuje jedinečné zhodovanie všetkých ich stavov.

<code dir="ltr">Identické kompletné kalendáre ⇔ Tieto dve zmenšené stroje sa líšia iba menovaním</code>

Môžu pretrvávať skryté vnútorné rozdiely. Najmenší stroj, ktorý zostáva zapnutý od tretieho dňa, má presne štyri stavy. Hodiny s celými číslami poskytujú rovnaký kalendár s nekonečne mnohými stavmi.

## 45

**Identifikácia druhej osoby z konečného záznamu**

Zapojiť tieto dva argumenty. Máme troch kandidátov. Nezávislé informácie už identifikovali prvú. Môže zostať len jeden spôsob, ako sa stretnúť s ostatnými dvoma?

**Skús pracovný príklad**

Predpokladajme, že každý človek navštívi maximálne štyri úplné štáty. Druhá úloha vyžaduje svetlo na štvrti 0, dve tmavé štvrti v rade a trvalé svetlo po tom. Máme len obmedzené hodnoty.

| Kandidát | Nula | Jeden. | Dva. | Tri. | Štyri | Päť. |
| --- | --- | --- | --- | --- | --- | --- |
| B | Na | Vypnutie | Vypnutie | Na | Na | Na |
| C | Na | Na | Na | Na | Na | Na |

B začína na nule na štvormiestnom počítadle. C začína v pravom rohu. Bs záznam spĺňa prah na strane 37. Vzorky a horná hranica už naznačujú, že B zostane zapnuté, takže to nemusíme predpokladať vopred. C zlyhá prvý deň. B je teda jediným kandidátom na druhé miesto.

Predpokladajme, že štátna hranica na každej ceste je nižšia ako súčet tmavých dní a svetelných dní, ktoré sme videli odvtedy. Presne jedna osoba, ktorá prejde konečnou skúškou, je potom ekvivalentná jedinečnému plnému zhodovaniu úloh a kalendárov.

<code dir="ltr">Prvá osoba je známa a druhá jedinečne identifikovaná ⇒ Tretia je tiež určená</code>

**Nechajte oddelenú otázku na úvahu**

Ak už vieme, že jedna osoba sa hodí do celého kalendára, môžeme použiť hranicu na dvoch cestách, aby sme sa spýtali, či konečný záznam identifikuje túto osobu. Nemôžeme teda použiť tento argument na to, aby sme určili, že niekto sa hodí. Vyšší príklad funguje bez predpokladu, že niekto pasuje.

Tento krok identifikuje kandidáta, ktorý spĺňa špecifikované podmienky. Stále potrebujeme dôvody, prečo tento kalendár opisuje Krista a dôkaz o tom, že sa týka štátov v skutočnej histórii.

## 46

**Porovnanie s položkou 8 predchádzajúceho zväzku**

Až teraz otvoríme predchádzajúci kód. Čísla pochádzajú z tvrdení štúdie, ktoré sa v tomto projekte rozlišujú. Tu porovnávame len trojčlennú štruktúru v bode 8. Plné vyznanie by vyžadovalo oveľa viac.

Predchádzajúci zväzok začína bodom, odrazom, ktorý vás vráti tam, kde ste začali, keď ste ho aplikovali dvakrát, a operáciou na páry. Každý člen musí byť dostupný od začiatku týchto operácií. Tu sme odvodili tabuľku nezávisle tým, že požadujeme, aby poradie nemalo žiaden rozdiel a aby sa menovanie vykonávalo konzistentne.

**Ako ďaleko môžeme porovnať tieto dva východiskové body?**

Pravidlá na generovanie štruktúry v predchádzajúcom zväzku naznačujú, že jej operácia spárovania spĺňa naše požiadavky. Naopak, vzhľadom na tabuľku v tomto zväzku, vyberte si ako východiskový bod a jeho odraz akékoľvek dva odlišné členy. Potom môžeme dokončiť túto časť skoršej štruktúry. Stále máme možnosť vybrať si východiskový bod.

| Čo zahŕňa bod 8? | Čo môže nový dôkaz urobiť |
| --- | --- |
| Otec, Ježiš a Duch Svätý sú odlišní a spolu vyčerpávajú tieto tri | Akceptujte predchádzajúci bod a môžeme si vziať týchto troch ako skupinu. Keď pomenujeme dvoch ľudí v tabuľke, zostávajúci je stanovený. |
| Tri osoby zdieľajú jednu podstatu. | Spoločný záznam o výskytoch sám o sebe nemôže vysvetliť esencia. Tento krok ešte musíme odvodzovať. |
| Nevyhnutnosť a dokonalosť tejto podstaty | Tieto tiež používajú skoršie čítania nevyhnutnosti a dokonalosti. Len nová operácia ich necháva otvorené. |

Aj keď porovnáme A s otcom, B a C si môžu vymeniť miesta a zachovať celý stôl. Interpretácia výsledku párovania ako pôvodu osoby pridáva význam, ktorý v tabuľke chýba.

## 47

**Ktorý stĺpec porovnávame pre položku 17?**

"Pán vstal tretí deň" je spoveď s témou, udalosťou a časom. Pre presné porovnanie vezmite len jeden stĺpec zo starého modelu, záznam o tom, či tá istá osoba žila podľa svojej ľudskej povahy.

**Čo už vyžadoval predchádzajúci model?**

V predchádzajúcom príbehu je osoba mŕtva v deň smrti. Ak je nažive v nasledujúci deň, je nažive aj v nasledujúci deň. Použite toto pravidlo opakovane, aby ste dosiahli každý ďalší deň. Toto pravidlo kontinuity bolo už v predchádzajúcom modeli.

V tomto čítaní bod 17 umiestňuje prvý návrat dva miesta po dni smrti. Kniha II overila, že údaje z dňa smrti sú:

| Čas v novom projekte | Zlučiteľná pozícia v predchádzajúcom projekte | Čítanie na porovnanie |
| --- | --- | --- |
| Políčko nula | Počiatočný záznam pred dňom smrti | Nový projekt tiež vyžaduje počiatočné áno |
| Sloty jedna a dve | Deň smrti a ďalší deň | Nie, nie. |
| Od štvrti číslo tri ďalej | Dva dni po dni úmrtia a neskôr | Vždy áno. |

Dodaj áno v položke nula. Zhodovanie kalendára, ktorý spĺňa predchádzajúci bod 17, je potom ekvivalentné plnému vzoru tejto knihy: dva dni nie, po ktorých nasleduje áno navždy.

<code dir="ltr">Táto kniha má kalendár ⇔ Prvotné áno a denná zhodu s nejakým kalendárom spĺňajúcim predchádzajúci bod</code>

V predchádzajúcom modeli je tiež príklad, v ktorom platí všetky 31 položiek. Jeho príslušná kolóna zodpovedá aj položke po položke. Porovnanie sa vzťahuje iba na jeden stĺpec a neposkytuje nám žiadne odvodenie ostatných tridsiatich položiek z tohto stĺpca.

## 48

**Zosúladenie počtu osôb, ich totožnosti a kalendára**

Čo ak by sme dali dokopy čo najviac z tej starej štruktúry? To by nás prinútilo k jednoznačnému záveru? Dajte tomuto prístupu šancu a poskytnite mu mnoho priaznivých podmienok.

Zoberte akúkoľvek skupinu, ktorá spĺňa požiadavky na párovanie. Určite dvoch odlišných členov A a B. Teraz máme troch ľudí. Zosúlaďte A s prvou osobou zo starého modelu. Každý sa riadi rovnakým reverzibilným pravidlom pre čas a rovnakým testom pre život. Zrešujte si všetky údaje do druhého dňa.

**Nech je len jeden skrytý rozdiel**

Zmeňte iba počiatočný prepínač B medzi týmito dvoma prípadmi. Rozdiel v tomto prepínači sa v zázname objavuje prvýkrát tretí deň.

V prípade, že neskoršie odčítania B môžu byť pravdivé, existuje model, ktorý spĺňa všetky 31 predchádzajúcich položiek s jedinečnou zhodu na prvej identite a stĺpci kalendára. Zmeňte počiatočný stav a nikto sa nikdy nevráti k životu. Nech meníme ľudí akokoľvek, žiadny z kalendárov nezodpovedá bodu 17.

Dokonca aj pri rovnakej trojčlenné operácii, jednej zdieľanej identite, pevnom pravidle a teste a rovnakých pozorovaniach doteraz, je možné, že tretí deň bude mať viac ako jeden výsledok.

<code dir="ltr">Jedna strana sa zhoduje s starším modelom. Na druhej strane žiadna voľba mien nemôže dokončiť zápas.</code>

Tieto príklady spochybňujú len tvrdenie, že uvedené predpoklady nútia k záveru. Ak nezávislé dôkazy identifikujú počiatočný rozdiel alebo vylučujú pokračovanie, musíme znovu uvažovať s týmito dôkazmi.

## 49

**Vylučuje to Krista?**

Nie, ak argument nemôže preukázať, že sa niečo stalo, ten istý argument nám nemôže povedať, že sa to nikdy nestalo.

**Vrátenie k najnižšiemu východiskovému bodu**

Na začiatku iba priznávame, že niečo existuje. Svet s len jedným bodom sa kvalifikuje. Aj keď pridáme jeden krok denne, jediný možný úplný stav je ten istý každý deň. S pevnou skúškou, tento svet nám nemôže dať najprv živých a neskôr mŕtvych.

Ak pripustíme svety s mnohými objektmi a časom, máme dva pokračovania na strane 48. Obidve majú objekty a spĺňajú aj oveľa silnejšie podmienky. Tieto protipríklady ukazujú, že samotná existencia niečoho nemôže určiť tento stĺpec historického kalendára.

**Ktoré závery sme vylúčili?**

| Krok, ktorý zlyhal | Prečo zlyhal |
| --- | --- |
| Niečo existuje, takže je tu nejaký Pán. | Chýba nám rozlišujúci dôvod na identifikáciu konkrétnej osoby od objektu. |
| Majú rovnaké potrebné vlastnosti, takže je tu len jeden | Akýkoľvek počet ľudí môže zdieľať ten istý záznam. |
| Sú traja, takže sme identifikovali Otca, Syna a Ducha Svätého | Neinterpretovali sme operáciu ako podstatu, ani sme nevylučovali výmenu totožnosti. |
| Žije niekoľko dní, tak odteraz navždy. | Neexistuje žiadny nezávislý dôvod, aby sme vylúčili ďalšie prerušenie. |

Matematika môže brať do úvahy ďalšie dôkazy. Ak dôkazy sa týkajú toho, čo niekto povedal, koho videl alebo či sú záznamy nezávislé, musíme povedať, ako sme ich získali a overili. Tie veci necháme otvorené.

## 50

**Ako ďaleko nás tie tri knihy dostali?**

Najpoužiteľnejšou zmenou bolo, že sme vytvorili tri samostatné otázky, ktoré môžeme otestovať. Je niečo možné? Musí to platiť v každom prípade? Identifikovali sme konkrétnu osobu?

| Etapa | Čo sme skontrolovali | Ako čítať počet |
| --- | --- | --- |
| Prvá kniha | Zdieľanie vody, svedectvo, argumenty z Písma a spoločné čítanie. V jednom skoršom modeli sa môže zhodnúť 31 vybraných záverov. | 1 421 pomenovaných výsledkov, vrátane 265 argumentov z Písma. |
| Kniha II | Začnite znova s neprázdnou doménou. Čo môžeme zistiť bez mien? Ako pridáme čas a identitu oddelene? | 317 výsledkov v nezávislom projekte a 20 porovnávaní medzi knižnými publikáciami. |
| Kniha III | Obnovte objekty zo všetkých matematických operácií. Študovať, kto môže mať všetky vlastnosti, čo vyžaduje troch ľudí, konečné pozorovania a ako spájať identity. | 314 výsledkov v nezávislom projekte a 26 porovnávaní medzi knižnými publikáciami. |

**Prečo sa brániť tomu, aby sme všetky čísla priradili k sebe ako k miere úspechu?**

Niektoré dôkazy kontrolujú opačné smery toho istého tvrdenia. Niektorí uvádzajú protipríklad. Iní si len prečítajú dátumy. Opätovné použitie skoršej teórie v novom porovnávaní nám nedáva žiadny druhý samostatný historický dôkaz.

Ak sa pýtame na úplnú náuku odvodenú len z existencie aspoň jednej veci bez predpokladu, že by bola nejaká kresťanská náuka, nový počet a kumulatívny počet zostávajú nulové.

<code dir="ltr">Kniha III vysvetľuje 340 výsledkov jednotlivo. Kompletné doktríny odvodené z existencie niečoho samotného · 0.</code>

Ak chcete skontrolovať konkrétnu zmenu, otvorte súbor o pokroku výskumu v hlavnej zložke. Čísla na strane 6 a ďalej nasledujú za týmto záznamom. V položkách 18 a 19 sa uvádza konkrétny príklad poruchy a jej opravu.

## 51

**Čo presne kontroloval Lean 4?**

Aby sme zabránili starým súborom, aby poskytli podporu novému argumentu, najprv sme zostavili tretí zväzok sám v prázdnom adresári. Až potom sme vybudovali samostatné prostredie pre prvé dva zväzky a zostavili súbor, ktorý ich porovnáva.

**Tri kontroly s rôznymi prácami**

- Opakuj dôkazy. Jadro Lean 4.14.0 prehralo 616 bezpečných vyhlásení v samostatnom projekte a 32 v porovnávaní medzi knižkami. Ani jedna časť nepridala logickú axiómu. Deklarácie obsahujú definície a podporné výsledky, takže ich je viac ako ručne napísaných teórií.

- Skúška, či sa zachytili chyby. Poskytli sme 18 zámerne nesprávnych rozsudkov, vrátane dátumu posunutého o jedno miesto. Všetky boli zamietnuté. Ich opravené verzie boli všetky schválené.

- Vypočítajte príklady nezávisle. Ďalší program zaradil malé stoly jeden po druhom. Sledoval stavov až do prvého opakovania pred rozhodnutím o neskorších odčítaniach a tiež kontroloval 900 konštrukcií rôznych dĺžok.

| Čo sme uviedli | Rozsah pokrytia | Počítanie |
| --- | --- | --- |
| Neprázdne množiny možných situácií | Jeden až štyri objekty, s niekým v každej scéne | 32,902 |
| Tabuľky, v ktorých sa pri výmene vstupov zachováva výsledok | Jeden až štyri objekty, ktoré sú najprv uvedené a potom testované na prezmenovanie | 1,049,314 |
| Kombinácie krokov, východiskových bodov a meraní | Jeden až päť štátov, s 3 413 pravidlami pre krok | 517,066 |

Nepridali sme žiadne logické axiómy a stále sa spoliehame na logické základy Lean. Kontrolný zoznam zobrazuje štandardné závislosti, ako je extenzionalita výrokov, klasická voľba a typy kvocientov. Musíme sa sami rozhodnúť, ktorý kalendár sa zhoduje s skutočnou históriou.

V tlači sa na každej strane nachádzajú súvisiace teorémy. V elektronickej knihe vyberte názov na jej vysvetlenie. Čítač offline tiež uvádza pôvodné podmienky, dôkaz a riadok v zdrojovom súbore.

## 52

**Akú otázku by sme mali ďalej preskúmať?**

Ak sa to naozaj stalo, aké pozorovanie by sa líšilo od toho, čo by sme videli, keby sa to nikdy nestalo? Táto otázka nás privádza bližšie k poslednému kroku, než k pridaní ďalších ideálnych vlastností k našim predpokladom.

**Zmeniť tri medzery do otázok, ktoré by sme mohli vyriešiť dôkazmi**

Kto je tá osoba? Keď poznáme prvú, ostatné dve si môžu vymeniť miesta. Ak by to urobili, ktorá informácia by sa stala falošnou? Nič, čo zostane rovnaké, nemôže identifikovať druhú osobu. Nabudúce by sme mohli začať s tabuľkou nezávisle overiteľných dôkazov o totožnosti.

Čo robí niekoho rovnakým človekom? Dve rovnaké odpovede môže dať jedna osoba alebo niekto, kto sa za ňu zodpovedá. Oddelené telo, pamäť, identita a svedectvo, aby sme videli, akú kontinuitu sme ukázali. V predchádzajúcej knihe bol uvedený protinávrh, ktorý zahŕňal náhradu.

Prečo by život už nikdy nebol prerušený? Táto kniha poskytuje dostatočne silnú hranicu počtu štátov. Ak nemáme dôvod myslieť si, že realita sa s tým zhoduje, hľadajte iný zákon, ktorý vylučuje ďalšie prerušenie. Potom skontrolujte, či sa tento zákon jednoducho opakuje: "Nikdy viac nezomrie".

**Nabudúce sa držte rovnakého štandardu.**

Zakaždým, keď vyskúšame nový stav, napíšte, odkiaľ pochádza. Potom vytvor dva prípady, ktoré budú čo najviac podobné. Ak dodržia podmienku a poskytnú opačné závery, uložte protipríklad. Ak to vylúčime, skontrolujte, či aspoň jeden prípad zostáva možný.

Užívanie viery vážne začína tým, že urobíme tento krok správne. Z čeľadí našich premis vyplýva? Kde potrebujeme dôverovať svedkovi? Čo zostáva neznáme?

<code dir="ltr">Toto kolo končí s podmienkami na štruktúru a dôkazy. Identifikácia skutočnej osoby stále vyžaduje nezávislé dôvody.</code>

Na ďalšej strane sa začína index v jednoduchom jazyku. Ak ste prišli kvôli hádke, môžete tu zavrieť knihu.

## 53

**Čo nám každý dôkaz hovorí?**

Každá veta má jedno-rečenkové vysvetlenie v čínštine. Ak chcete jednu z nich skontrolovať, pozrite sa sem pod jej tému. Ak si vyberiete názov v angličtine, ktorý je v dolnej časti stránky, dostanete sa priamo k jeho vysvetlení.

- [Necháva všetko nezmenené a všetko resetuje · 54](book-3-2.md#54)

- [Ako čítať operačnú tabuľku · 55](book-3-2.md#55)

- [Rekonštruovať svet spolu s každou akciou · 56](book-3-2.md#56)

- [Môže vzťah smerovať jedným smerom? · 57](book-3-2.md#57)

- [Samotná premenovanie a ľubovoľné transformácie · 58](book-3-2.md#58)

- [Mať všetky vlastnosti, ktoré nemožno vyhnúť · 59](book-3-2.md#59)

- [Konečný zoznam a nekonečný prah · 60](book-3-2.md#60)

- [Vidieť rovnakú farbu a rozpoznať rovnakú osobu · 61](book-3-2.md#61)

- [Podmienka nikdy nie byť neprítomný · 62](book-3-2.md#62)

- [Náklady na testovanie spoločnej závislosti · 63](book-3-2.md#63)

- [Prečo dva vstupy naznačujú tretiu osobu? · 64](book-3-2.md#64)

- [Spätná preprava od troch ľudí k operácii · 65](book-3-2.md#65)

- [Čo ak by sme mohli vrátiť zoznam? · 66](book-3-2.md#66)

- [Môžeme dať mená týchto troch ľudí? · 67](book-3-2.md#67)

- [Staráme sa o seba a o všetkých. · 68](book-3-2.md#68)

- [Akékoľvek množstvo ľudí, ktorí vydajú pozvánky · 69](book-3-2.md#69)

- [Kombinácia odpovedí všetkých · 70](book-3-2.md#70)

- [Hľadám jednu osobu v odpovediach · 71](book-3-2.md#71)

- [Transkripcia a interné číslovanie · 72](book-3-2.md#72)

- [Zaznamenávanie každej akcie · 73](book-3-2.md#73)

- [ľubovoľný počet dní v pevnom tempe · 74](book-3-2.md#74)

- [Posúva čas krok za krokom · 75](book-3-2.md#75)

- [Znova sa objavuje a znova mizne. · 76](book-3-2.md#76)

- [Stav posledného dňa prerušenia · 77](book-3-2.md#77)

- [Počítanie úplných stavov · 78](book-3-2.md#78)

- [Čo nám môže o budúcnosti povedať obmedzená vzorka? · 79](book-3-2.md#79)

- [Otáčacie číslo a počítadlo, ktoré sa zastaví · 80](book-3-2.md#80)

- [Vylučovanie nemožných vzoriek · 81](book-3-3.md#81)

- [Hodiny s celým číslom, ktoré môžeme otáčať dozadu. · 82](book-3-3.md#82)

- [Skryté informácie na začiatku · 83](book-3-3.md#83)

- [Dolná hranica na dvoch kombinovaných cestách · 84](book-3-3.md#84)

- [Môže ten istý stroj obsiahnuť dve budúcnosti? · 85](book-3-3.md#85)

- [Keď ešte nevidíme jediné zotavenie · 86](book-3-3.md#86)

- [Každé čítanie odteraz · 87](book-3-3.md#87)

- [Ako môžeme odstrániť nezhody, ktoré nie sú viditeľné? · 88](book-3-3.md#88)

- [Aký náznak identity nám môže kalendár poskytnúť? · 89](book-3-3.md#89)

- [Pôvodná operácia v predchádzajúcom zväzku a položke 8 · 90](book-3-3.md#90)

- [Denné hodnoty v položke 17 · 91](book-3-3.md#91)

- [Porovnanie identity a kalendára · 92](book-3-3.md#92)

Každý referenčný údaj zhrnie pointu dôkazu v jednej vete. Niekedy to musíte prečítať s podmienkami na vrchole stránky. Pre úplné predpoklady a zdrojový kód otvorte časť pre overenie offline čítačky. Číslo vedľa názvu súboru je riadok v zdrojovom kóde.

## 54

**Necháva všetko nezmenené a všetko resetuje**

Nechajte každú matematickú funkciu z množiny na seba. Prvé tri výsledky vysvetľujú dvojstranné zhodovanie. Potom sa opýtame, ktoré operácie môžeme rozpoznať len podľa toho, ako sa kombinujú v poradí.

Iso.injective Change.lean 31

Premenovanie, ktoré môžeme zrušiť v oboch smeroch, nikdy nedáva odlišným objektom rovnaké meno.

Iso.onto Change.lean 35

Každé nové meno má staré meno, ktoré sa k nemu hodí. Žiadne meno nezostane bez majiteľa.

Iso.same Change.lean 39

Ak sa dve reverzibilné zhody zhodujú v každom bode smerom dopredu, musia sa zhodnúť aj v smere dozadu.

Change.identity\_only Change.lean 61

Presne jedna operácia ponecháva výsledok nezmenený, keď je umiestnený pred alebo po akejkoľvek operácii.

Change.center Change.lean 65

Zo všetkých funkcií zo množiny na seba samú, len identita môže vymeniť miesto s každou operáciou v sekvencii.

Change.erases Change.lean 73

Odoslanie každého vstupu na rovnaké miesto vymaže účinok všetkého, čo sa stalo v predchádzajúcom kroku.

Change.represented Change.lean 75

Pre operáciu, ktorá vymaže akýkoľvek predchádzajúci krok, jeden vstup nám hovorí každý výstup.

Change.reset\_inj Change.lean 78

Poslanie všetkého na jedno miesto a odoslanie všetkého na iné miesto sú dve rôzne operácie.

## 55

**Ako čítať operačnú tabuľku**

Použitie jednej operácie za druhou sa nazýva kompozícia. Tu musíme rozlíšiť prázdny svet od sveta obsahujúceho aspoň jeden objekt.

Change.points Change.lean 80

Pokiaľ existuje objekt, každá operácia, ktorá úplne vymaže predchádzajúci krok, zodpovedá jedinečnému cieľu.

Change.composition Change.lean 88

Pošlite všetko do A, potom vykonajte operáciu. Cieľom je miesto, kam operácia pošle A.

Change.determined Change.lean 90

Ak sa dve operácie zhodujú po každom resete, ide o tú istú operáciu.

Change.closed Change.lean 99

V neprázdnom svete resety tvoria neprázdnu skupinu operácií. Ak sa akákoľvek operácia umiestni pred alebo po resete, stále sa resetuje.

Change.least Change.lean 105

Každá neprázdna sada operácií, ktorá zostane uzavretá pri sčítaní akejkoľvek operácie pred alebo po jej členoch, obsahuje všetky resety.

Change.exceptional Change.lean 112

V prázdnom svete, dokonca aj operácia identity vymaže každý predchádzajúci krok, ale nemôžeme nájsť cieľ.

Change.collision Change.lean 117

Prázdny svet a svet s jedným objektom majú zodpovedajúce tabuľky operácií, ale ich objekty sa nemôžu spárovať jeden s druhým.

## 56

**Rekonštruovať svet spolu s každou akciou**

Obe tabuľky musia zodpovedať jednotlivé položky a zachovať ich zloženie. Jedinečnosť sa týka konkrétnej daného zhody medzi tabuľkami.

Recover.reverse Recover.lean 15

Ak dopĺňanie operácií dopredu zachováva kompozíciu, dopĺňanie ich dozadu ju tiež zachováva.

Recover.carries Recover.lean 22

Operácia, ktorá vymaže akýkoľvek predchádzajúci krok v jednej tabuľke, zachováva túto schopnosť v zodpovedajúcej tabuľke.

Recover.transports Recover.lean 30

Preložiť reset do inej tabuľky a skúsiť akýkoľvek vstup prečítať jeho nový cieľ.

Recover.decoder\_left Recover.lean 34

Preložiť cieľ resetu na druhú tabuľku a späť. Získať pôvodný objekt.

Recover.acts Recover.lean 44

Zhoda, ktorú získame z resetov, sa dokonca zhodne na tom, čo každá operácia robí s každým objektom.

Recover.unique Recover.lean 50

Ak dva spôsoby párovania objektov vysvetľujú rovnakú zhodu medzi tabuľkami operácií, musia sa oba páry zhodovať.

Recover.reconstruction Recover.lean 59

Keď sú obe strany neprázdne, každá dvojica operácií, ktorá zachováva kompozíciu, pochádza z presne jednej dvojice objektov.

Recover.lifting Recover.lean 70

Pri zobrazení párovania objektov, previesť späť na starý názov, vykonať operáciu a previesť dopredu. Toto je príslušná tabuľka operácií.

Recover.forced Recover.lean 78

Keď sa zhodneme s tým, ako každá operácia pôsobí na každý objekt, preklad medzi tabuľkami je stanovený.

Recover. exact\_correspondence Recover.lean 86

Pre dva neprázdne svety sa daný preklad operácií zachováva presne vtedy, keď pochádza z jedinečného premenovania objektov.

## 57

**Môže vzťah smerovať jedným smerom?**

Vyžadovať, aby sa vzťah pri každej premenovaní jeden na jedného nezmenil. Tu nemáme žiadny pevný východiskový bod, ktorý musí zostať na svojom mieste.

Symmetry.swap Symmetry.lean 8

Vyberte si akékoľvek dva objekty. Môžeme vymeniť len ich mená a ponechať všetky ostatné mená na mieste.

Symmetry.pair Symmetry.lean 23

Vezmite si akékoľvek dva usporiadané páry, z ktorých každý obsahuje rôzne objekty. Môžeme súčasne porovnať prvú s prvou a druhú s druhou.

Symmetry.equal\_cases Symmetry.lean 40

Vzťah nezmenený menovaním dáva rovnakú odpoveď vždy, keď porovnáme objekt so sebou samým.

Symmetry.distinct\_cases Symmetry.lean 45

Podľa rovnakého pravidla, kedykoľvek sa dva konce líšia, dostaneme rovnakú odpoveď, bez ohľadu na to, ktorý pár si vyberieme.

Symmetry.classification Symmetry.lean 50

Binárny vzťah nezmenený menovaním má presne štyri možné formy. Môže sa použiť pre žiadne páry, pre rovnaké páry, pre odlišné páry alebo pre všetky páry.

Symmetry.mirror Symmetry.lean 80

Pre binárny vzťah nezávislý od mien, zvrátenie poradia dvoch objektov zachováva pravdu vzťahu.

Symmetry.no\_strict Symmetry.lean 84

Predpokladajme, že vzťah nemôže nikdy držať v opačnom smere, keď sa drží dopredu. Ak ho zachová každé premenovanie, nikde sa nezmôže.

Symmetry.no\_favorite Symmetry.lean 88

Objekt zostáva na svojom mieste pri každej zmene názvu presne vtedy, keď sa každý objekt rovná nemu.

## 58

**Samotná premenovanie a ľubovoľné transformácie**

Prvé štyri výsledky sa týkajú menovania v rámci jedného sveta. Ďalšie štyri tiež vyžadujú dohodu, keď robíme zoznamy a zoskupujeme ľudí v akomkoľvek poradí, dokonca aj v skupinách rôznych veľkostí.

Intrinsic.table\_bound Intrinsic.lean 15

Aj keď môžeme konzultovať celú tabuľku operácií, zostávajú iba štyri druhy vzťahu medzi resetovanými cieľmi, keď mená na tabuľke nemajú žiadnu preferenciu.

Intrinsic.choices Intrinsic.lean 25

Funkcia zo súboru k sebe, ktorá rešpektuje každé premenovanie, buď ponecháva všetko na mieste, alebo pošle každý objekt k jeho jedinečnému druhému.

Intrinsic.two\_only Intrinsic.lean 47

Ak má každý objekt presne jeden cieľ, ktorý sa líši od neho, potom z akéhokoľvek bodu celá sústava pozostáva z tohto bodu a jeho partnera.

Intrinsic.flip\_example Intrinsic.lean 54

Obrátenie pravdivého a falošného prechádza s každým premenovaním, ale nemusí prechádzať s každou funkciou zo množiny na seba.

Pick.impartial Pick.lean 13

Povolte aj akékoľvek preorganizovanie vstupných pozícií a jediné zoznamy, ktoré zostanú, sú prázdny zoznam, všetci menovaní alebo všetci v skupine.

Pick.projection Pick.lean 34

V každej neprázdnej skupine je výber presne jednej osoby spôsobom, ktorý rešpektuje každú zlúčenie, ekvivalentný kopírovaniu konkrétnej pevnej pozície.

Pick.no\_slot Pick.lean 60

Ak musí byť výsledok jedinečný, všetky pozície rovnaké a pravidlo je zlučiteľné so zlúčením, môže existovať len jedna vstupná pozícia.

Pick.unpointed Pick.lean 67

Bez vstupných pozícií vôbec, žiadny spôsob výberu jednej osoby nepracuje pre všetky neprázdne skupiny.

## 59

**Mať všetky vlastnosti, ktoré nemožno vyhnúť**

"Nevyhnutný" znamená len, že v každej scéne niečo má vlastnosť. Môžeme otestovať každú vlastnosť, dokonca aj tú, ktorá vylučuje konkrétneho kandidáta.

Bearer.excludes Bearer.lean 23

S niekým v každej scéne, "vždy nájdeme niekoho iného" zlyhá presne vtedy, keď je scéna s touto osobou sama.

Bearer.characterization Bearer.lean 36

Objekt má všetky vlastnosti, ktoré má niekto v každej scéne, ak a len ak existuje scéna, kde je prítomný len on.

Bearer.fixed\_iff Bearer.lean 43

Vždy prítomný a s každou nevyhnutnou vlastnosťou vyžaduje, aby sa osoba objavila v každej scéne a objavila sa sama aspoň v jednej.

Bearer.one Bearer.lean 47

Ak je niekto vždy prítomný a má všetky nevyhnutné vlastnosti, každá iná osoba, ktorá je vždy prítomná, musí byť tou istou osobou.

Bearer.unique Bearer.lean 51

Mať presne takú osobu je ako mať niekoho, kto nikdy nie je prítomný a môže sa objaviť sám v scéne.

Bearer.interchange Bearer.lean 59

Môžeme kombinovať akúkoľvek zbierku nevyhnutných vlastností v každej scéne presne vtedy, keď každá scéna obsahuje niekoho, kto sa môže objaviť sám.

Bearer.conjunction Bearer.lean 69

Ak môžeme kombinovať ľubovoľný počet nevyhnutných vlastností naraz, môžeme určite kombinovať ľubovoľné dve.

Bearer.uniform Bearer.lean 74

Mať jediného konštantného nositeľa je ekvivalentom mať objekt, ktorého vlastnosti sú presne nevyhnutné vlastnosti.

## 60

**Konečný zoznam a nekonečný prah**

Scéna môže mať mnoho objektov. Otázkou je, či jeden objekt v každej scéne môže naraz splniť celý zoznam.

Conjunction.finite\_list Conjunction.lean 10

Ak je každá scéna neprázna a môžeme kombinovať akékoľvek dve nevyhnutné vlastnosti, môžeme tiež kombinovať akýkoľvek konečný zoznam.

Conjunction.finite\_scene Conjunction.lean 29

V scéne s konečným počtom kandidátov, schopnosť kombinovať vlastnosti v pároch nám umožňuje nájsť jedného kandidáta, ktorý má všetky vlastnosti naraz.

Conjunction. finite\_equivalence Conjunction.lean 53

Ak každá scéna má konečný, neprázdny obsadenie, kombinácia akýchkoľvek dvoch vlastností je ekvivalentné kombinácii ľubovoľného počtu z nich.

Conjunction.filled Conjunction.lean 67

Protipríklad umožňuje iba scény obsahujúce svojvoľne veľké prirodzené čísla. Každá takáto scéna je skutočne neprázdna.

Conjunction.eventually Conjunction.lean 72

V tomto príklade vlastnosť patrí niekomu v každej scéne presne vtedy, keď ho má každé číslo za určitým prahom.

Conjunction.jointly Conjunction.lean 89

Môžeme prejsť dva prahy spolu, takže akékoľvek dve takéto vlastnosti môžu byť splnené naraz.

Conjunction.none\_all Conjunction.lean 95

Pre každé číslo kandidátov je prah, ktorý sa nedá prejsť, ale niekto vždy prejde.

Conjunction.finite\_only Conjunction.lean 101

Pravidlo pre kombináciu dvoch vlastností môže platiť aj vtedy, keď kombinácia všetkých vlastností zlyhá.

## 61

**Vidieť rovnakú farbu a rozpoznať rovnakú osobu**

Ak otázky závisia len od farby odznaku, každý prítomný môže dať iba jeden druh čítania. Neskôr na tejto stránke dovolíme všetky neprázdne zoznamy.

Resolution.image Resolution.lean 14

Pri viditeľnom jednom čítaní, otázka o tom čítaní dáva rovnaký výsledok ako keby sa pýtali na objekt, ktorý vytvoril čítanie.

Resolution.class\_only Resolution.lean 24

Mať všetky viditeľné nevyhnutné vlastnosti je ekvivalentné tomu, že existuje scéna, kde všetci prítomní dávajú rovnaké čítanie ako tento objekt.

Resolution.recovers Resolution.lean 39

Ak sa podľa výsledkov odlíšia dva jednotlivci, testy založené na výsledkoch sú rovnako účinné ako priame testy jednotlivcov.

Resolution.blurred Resolution.lean 49

Dvaja ľudia sa vždy objavujú spolu s odznakmi rovnakej farby. Obaja sa kvalifikujú podľa farby, ale ani jeden z nich nemá všetky nevyhnutné vlastnosti jednotlivcov.

Resolution.bare Resolution.lean 64

Povolte každý neprázdny zoznam. Ak má niekto na každom zozname majetok, znamená to, že ho má každý.

Resolution.everybody Resolution.lean 74

Keď sú povolené všetky neprázdne zoznamy, každý objekt má každú nevyhnutnú vlastnosť.

Resolution. unavoidable\_person Resolution.lean 76

Keď sú povolené všetky neprázdne zoznamy, niekto nie je nikdy neprítomný presne vtedy, keď nie je nikto iný.

Resolution.no\_name Resolution.lean 85

Ak máme aspoň jednu scénu na overenie, vlastnosť nezmenená každým menovaním, ktorú má niekto v každej scéne, musí patriť každému.

## 62

**Podmienka nikdy nie byť neprítomný**

Tu A závisí od B znamená len to, že B je prítomný vždy, keď je A. Keď sa súbor výstupov striktne rozrastá, nová osoba sa objaví aspoň v jednej ďalšej scéne.

Support.chain Support.lean 19

Ak A nemôže existovať bez B a B nemôže existovať bez C, potom A nemôže existovať bez C.

Support.profiles Support.lean 22

Dvaja ľudia závisia od toho, ako sa budú navzájom prezentovať, presne vtedy, keď sa ich záznamy zhodujú, scéna za scénou.

Support.ground Support.lean 29

S niekým v každej scéne, ľudia, na ktorých každý závisí, sú presne tí, ktorí sú prítomní v každej scéne.

Support.prevailing Support.lean 36

Ak má každý pár spoločnú závislosť, ľudia, ktorých súbory vzhľadu nemôžu byť rozšírené, sú presne tí, od ktorých každý závisí.

Support.climb\_from Support.lean 44

Ak je možné prísne zväčšiť množinu zjavov každého objektu, môžeme začať od akéhokoľvek objektu a vybudovať nekonečný vzostupný reťazec.

Support.either Support.lean 50

Vzhľadom na spoločnú závislosť pre každý pár, buď niekto nikdy nevynechá scénu alebo môžeme začať s vybraným objektom a navždy rozšíriť súbor výstupov.

Support.criterion Support.lean 62

Ak máme kandidáta, žiadne prázdne scény a nekonečné zväčšovanie, niekto je vždy prítomný presne vtedy, keď každý pár má spoločnú závislosť.

Support.one\_profile Support.lean 73

Keď je niekto vždy prítomný, existuje len jeden vzor vzhľadu, ktorý zdieľajú všetci títo ľudia.

Support.individuals Support.lean 80

Ak je niekto vždy prítomný, jedinečnosť tiež vyžaduje, aby boli dvaja členovia tejto skupiny identickí.

Support.collapse Support.lean 89

Predpokladajme, že niekto nikdy nepremešká scénu. Ich prítomnosť zaručuje prítomnosť všetkých, presne vtedy, keď sú všetci prítomní.

## 63

**Náklady na testovanie spoločnej závislosti**

Prvé dva výsledky sa pýtajú, ktoré zoznamy zachovávajú všetky závislosti. Potom dáme protipríklad a vytvoríme model, kde ľubovoľný počet ľudí zdieľa jeden záznam o výskyte.

Scenes.generated Scenes.lean 13

Nové zoznamy, ktoré zachovávajú každé pravidlo formy "ak je prítomný A, je prítomný B", sú presne tie, ktoré sa vytvárajú prijatím spoločných členov súborov scén a následnou kombináciou výsledných skupín.

Scenes.robust Scenes.lean 25

S niekým v každej scéne, každý, kto je vždy prítomný, sa tiež objaví na každom novom zozname, ktorý zachováva pôvodné závislosti.

Scenes.unbounded Scenes.lean 34

V každej scéne nech sa objavia čísla nad jej prahom. Každý pár má spoločnú závislosť, ale súbory výzorov sa môžu rozširovať navždy a nikto nie je vždy prítomný.

Scenes.separated Scenes.lean 49

Nech sa dvaja ľudia objavia každý sám. Nekonečný rast je nemožný, ale nie je tu žiadna spoločná závislosť.

Scenes.common Scenes.lean 63

Vyberte si akúkoľvek skupinu ľudí a nechajte ich prítomných. Pridajte jedného príležitostného návštevníka. Obe dodatočné podmienky stále platia.

Scenes.exact\_copies Scenes.lean 83

V týchto príkladoch sa ľudia, ktorí sú vždy prítomní, zhodujú s vybranou skupinou jeden ku jednému, nech už bola táto skupina akákoľvek.

## 64

**Prečo dva vstupy naznačujú tretiu osobu?**

Vždy vráťte jednu osobu z tej istej skupiny. Výmena vstupov zachováva odpoveď a menovanie každého jedného menuje odpoveď zodpovedajúcim spôsobom. Operácia nikoho nevyberá vopred.

Pairing.neither Pairing.lean 22

Ak poradie a mená nedávajú žiadnu výhodu podľa pravidla, výmena dvoch odlišných vstupov ukazuje, že žiadny z vstupov nemôže byť odpoveďou.

Pairing.no\_fourth Pairing.lean 34

Ak je odpoveď mimo týchto dvoch vstupov, každý kandidát mimo nich musí byť rovnaký ako odpoveď.

Pairing.trio Pairing.lean 41

Dva odlišné vstupy spolu s výstupom už uvádzajú celú skupinu, ktorá spĺňa pravidlá.

Pairing.size Pairing.lean 50

Ak máme dva odlišné objekty a operáciu, ktorá rešpektuje vymieňanie a premenovanie týmto spôsobom, sú presne tri objekty.

Pairing.diagonal Pairing.lean 54

Vložte rovnaký objekt dvakrát a jediným možným výsledkom je ten objekt sám.

Pairing.value Pairing.lean 61

V prípade rovnakých vstupov sa vráti vstup. Pre rôzne vstupy sa vráti jedna osoba, ktorá zostáva.

Pairing.determined Pairing.lean 66

Na tej istej skupine môže spĺňať oba požiadavky najviac jedna operácia s jednou hodnotou.

Pairing.recovers Pairing.lean 74

Spárujeme jeden vstup s prvou odpoveďou a získame druhý pôvodný vstup.

Pairing.nonassoc Pairing.lean 81

Pri viacerých ľuďoch môže zmena zátvorky v rade operácií zmeniť odpoveď tým, že zmeníme, ktorý pár použijeme ako prvý.

Pairing.no\_anchor Pairing.lean 89

Aj keď sa musí presunúť kompletná tabuľka operácií, stále môžeme presunúť každú osobu, ktorú pomenujeme vopred.

## 65

**Spätná preprava od troch ľudí k operácii**

Teraz to rob späť. S viac ako jednou osobou, vyžadovanie tejto operácie je logicky ekvivalentné s potrebou troch ľudí.

Cardinal.transport Cardinal.lean 9

Ak tri odlišné osoby tvoria celú skupinu, stále to robia po akejkoľvek premenovaní jedného na jedného.

Cardinal.any\_pair Cardinal.lean 19

Ak máte skupinu presne troch ľudí, vyberte si dvoch rôznych ľudí. Vždy môžeme dodať aj tretie.

Cardinal.answer Cardinal.lean 25

S tromi ľuďmi pravidlo "vrátiť vstup, ak sú dvaja súhlasiť, inak vrátiť zostávajúcu osobu" má vždy jedinečnú odpoveď.

Cardinal.construct Cardinal.lean 38

Skupina presne troch vždy pripúšťa jedinečnú operáciu, ktorá ignoruje poriadok a nedáva prednosť menám.

Cardinal.exact\_three Cardinal.lean 59

Ak je viac ako jedna osoba, existencia takejto operácie je ekvivalentná tomu, že sú presne tri.

Cardinal.unrestricted Cardinal.lean 62

Zahrnúť aj prázdnu skupinu. Jedinečná operácia tohto druhu existuje presne vtedy, keď je najviac jeden člen alebo presne tri.

Cardinal.few\_names Cardinal.lean 74

Použite blank, no a yes na vytvorenie príkladu s presne tromi možnosťami.

Cardinal.not\_two Cardinal.lean 78

Žiadna jednotná operácia na skupine len dvoch spĺňa obe požiadavky.

Cardinal.independent Cardinal.lean 85

S dvoma ľuďmi môžeme uspokojiť obe požiadavky oddelene, ale žiadna operácia nespĺňa obe.

Cardinal.actual\_model Cardinal.lean 89

Konkrétny model má spoločné závislosti, žiadny nekonečný rast, tri osoby sú vždy prítomné a jedinečná operácia tohto druhu.

Cardinal.single\_profile Cardinal.lean 100

Ak je vždy prítomná viac ako jedna osoba a ak operácia existuje, máme jeden vzor výskytu s tromi ľuďmi, ktorí ho zdieľajú. Ľudia zostávajú odlišní.

## 66

**Čo ak by sme mohli vrátiť zoznam?**

Zoznam môže obsahovať niekoľko osôb. Udržujte požiadavky na svojvoľné premenovanie a výmenu dvoch vstupov. Na konci budeme potrebovať opäť jedinú voľbu.

Options.inclusive Options.lean 14

Ak môžeme uviesť oba vstupy ako odpoveď, nemôžeme uprednostniť ani mená, ani poradie v skupine akejkoľvek veľkosti.

Options.inputs Options.lean 19

Pre daný pár musí zoznam, ktorý rešpektuje swapy a premenovanie, obsahovať oba vstupy alebo ani jeden.

Options.outsiders Options.lean 25

Pre rovnaký vstupný pár musí zoznam zahŕňať aj všetkých ostatných ľudí alebo žiadnych z nich.

Options.four Options.lean 31

Každý pár teda umožňuje iba štyri formy zoznamu, nikto, dva vstupy, každý iný alebo každý.

Options.single Options.lean 57

Ak je v zozname pre každý vstupný pár presne jedna osoba, môžeme obnoviť jednovýhodnotu operáciu, ktorá spĺňa obe pravidlá.

Options.no\_input\_only Options.lean 66

Ak je viac ako jedna osoba, operácia nemôže vždy vybrať svoju odpoveď z dvoch vstupov.

Options.no\_enlarging Options.lean 71

Ak už existuje niekoľko ľudí a táto operácia s jednou voľbou je možná, pridanie jedného nového objektu znemožňuje rovnaké požiadavky.

## 67

**Môžeme dať mená týchto troch ľudí?**

Vedieť, kto plní každú z dvoch úloh, znamená viac ako len vopred určiť prvú. Operácia na páry nemôže sama poskytnúť druhú identitu.

Names.labels Names.lean 13

Môžeme porovnať tri osoby na tri rôzne symboly.

Names.match\_three Names.lean 35

Ak máme kompletný zoznam troch položiek na každej strane, je len jeden spôsob, ako ich spárovať položku po položke v poradí.

Names.two\_anchors Names.lean 45

Keď sa zhodujú dve odlišné mená v každej z dvoch skupín troch, tretie meno a celá zhodujúca sa tabuľka sa upevnia.

Names.one\_anchor Names.lean 59

Ak sa zhodujú len prvé meno, máme dva rôzne spôsoby, ako zhodovať ostatné.

Names.operation\_natural Names.lean 67

Akákoľvek jednoducho-jednoduchá spojenie medzi skupinami, ktoré spĺňajú pravidlá, automaticky zachová operáciu.

Names.order\_matters Names.lean 75

Aj keď sa operácia musí zachovať, fixácia prvej osoby zanecháva dve páry, ktoré sa nezhodujú o druhej.

## 68

**Staráme sa o seba a o všetkých.**

Naša dodatočná podmienka vyžaduje rovnaký výsledok, či už zoskupujeme ľudí pred vytvorením zoznamu alebo najprv vytvoríme zoznam a potom zoskupujeme skupiny. Dostať sa na zoznam je príkladom vzťahu.

Scope.renames Scope.lean 20

Ak je tvorba zoznamov v súlade so všetkými spôsobmi zlúčenia skupín, jednoduchá zmena mien tiež zachováva pravidlo.

Scope.test Scope.lean 25

Dajte osobu, o ktorej sa uvažuje, do jednej skupiny a všetkých ostatných do inej. Toto je test členstva v zozname s použitím len dvoch skupín.

Scope.other Scope.lean 38

Ak sa osoba, ktorú sa zvažuje, líši od osoby, ktorá zoznam zostavuje, každá skupina vyniesie rovnaký úsudok ako jeden test pre dve osoby.

Scope.two\_to\_one Scope.lean 43

Ak sa môže vybrať iná osoba, splynutie tejto osoby s tou, ktorá vytvorila zoznam, musí do zoznamu zaradiť ich vlastnú skupinu.

Scope.self Scope.lean 54

Príklad dvoch ľudí nám hovorí, či niekto zahrnie aj seba. Dokonca aj skupina jedného človeka má rovnaký názor.

Scope.universal Scope.lean 70

Ak sa zoznamy vždy zhodujú po zlúčení, výber niekoho iného, aj keď len raz, prinúti pravidlo vybrať každého v každej skupine.

Scope.classification Scope.lean 78

Pri každej fúzii fungujú presne tri druhy pravidiel. Vyberte si nikoho, vyberte si len seba alebo vyberte si všetkých.

Scope.selfish Scope.lean 100

Keď sa niekto zaradí len sám, prejde každým skupinovým testom a stále niekoho vynechá z dvojitej skupiny.

Scope.others\_fail Scope.lean 104

Zoznamovanie iba iných ľudí nedáva žiadnu preferenciu menám, ale zlúčenie mien môže zmeniť, ktoré skupiny sú vybrané.

## 69

**Akékoľvek množstvo ľudí, ktorí vydajú pozvánky**

Môže existovať nekonečne veľa vstupných pozícií alebo žiadna. Jedna osoba môže obsadiť niekoľko. Aj keď sa počet osôb mení, zoznamy sa musia zhodovať pred a po zoskupení.

Lists.unnamed Lists.lean 20

Vezmite dva objekty, ktoré nemajú žiadne názvy. Ak je vybraná jedna, tak je vybraná aj druhá.

Lists.extra\_copies Lists.lean 29

V skúške s samostatným štítkom na každej polohe, ak je vybratý dodatočný objekt, bude vybratý ľubovoľný počet dodatočných objektov.

Lists.generic Lists.lean 40

Aby sa zistilo, ktorá vstupná poloha sa skopíruje, jedna neznáma osoba na porovnanie funguje rovnako ako akékoľvek číslo.

Lists.formula Lists.lean 58

Tento zoznam môžeme rekonštruovať z dvoch faktov. Zahŕňa to aj neznámu osobu? Ktoré vstupné pozície kopírujeme?

Lists.classification Lists.lean 78

Spôsob zaradenia ľudí, ktorý funguje s každou skupinou, buď vždy vyberie každého, alebo kopíruje iba pevný súbor pozícií.

Lists.no\_accidental\_extra Lists.lean 96

Pravidlo vyberá niekoho, koho nikdy nenazvali aspoň v jednom prípade, presne vtedy, keď vždy vyberá každého.

Lists.unique\_positions Lists.lean 107

Ak pravidlo vždy kopíruje fixný súbor vstupných poloh, môžeme tento súbor identifikovať jedinečne.

## 70

**Kombinácia odpovedí všetkých**

Opakovanie správy rovnakého druhu ponecháva rozhodnutie nezmenené. Hlasovanie o áno alebo nie musí tiež rešpektovať jednomyseľnú dohodu v neprázdnej skupine.

Judgment.range\_test Judgment.lean 13

Rozhodnutie nezávisí od opakovania správ práve vtedy, keď závisí len od toho, ktoré rôzne správy sa vyskytli.

Judgment.mixed Judgment.lean 40

Vždy, keď niektorí hlasujú áno a niektorí nie, zlúčenie sa opakuje, čo znižuje prípad na jedno áno a jedno nie.

Judgment.signs Judgment.lean 54

Jednomyseľné schválenie a odmietnutie jednomyseľnej opozície už stavia prah niekde medzi jedným áno a všetkým, ktorí hovoria áno.

Judgment.classification Judgment.lean 68

Ak jedno áno a jedno nie prejde, jedno áno stačí. Ak prehrá, prejde len jednohlasné áno.

Judgment.alternatives Judgment.lean 85

V rámci všetkých neprázdnych skupín tieto dve podmienky ponechávajú iba tieto dva spôsoby rozhodovania.

Judgment.some\_rule Judgment.lean 92

Ak niekto povie áno, tak sa rešpektuje jednomyseľnosť a opakovanie zlúčenia. Každý hlas prejde.

Judgment.all\_rule Judgment.lean 103

Požiadať každého, aby povedal áno, tiež spĺňa obe požiadavky. Každý stratí jeden hlas.

Judgment. reversal\_impossible Judgment.lean 114

Nemôžeme požadovať, aby sa celkové odpovede obrátili, keď sa všetky jednotlivé odpovede obrátia a súčasne sa voľne zlúčia opakované správy.

## 71

**Hľadám jednu osobu v odpovediach**

Tu dovolíme akúkoľvek otázku o objekty. V položke "Prijíma aspoň jeden?" môže byť zoznam alternatív ľubovoľne dlhý.

Answer.order Answer.lean 18

Zlučiteľné odpovede na každú "aspoň jednu" otázku si vyžadujú prijatie všetkého, čo vyplýva z tvrdenia, ktoré prijímame.

Answer.pinpoint Answer.lean 33

Prijať, že je A a rešpektovať negáciu a implikáciu. Každá odpoveď potom súhlasí s otázkou priamo o vlastnostiach As.

Answer.identifiable Answer.lean 43

Ak jedna kompletná sada odpovedí predstavuje A aj B, musia to byť rovnaké objekty.

Answer.exact\_point Answer.lean 46

Podľa pravidiel negácie a implikácie, áno na nejakú otázku menom len jednej osoby je ekvivalentné jedinečnej identifikácii reprezentovaného jednotlivca.

Answer.coverage Answer.lean 54

Zlučiteľnosť s negáciou a svojvoľnými otázkami "aspoň jedna" núti odpovedať áno aspoň na jednu otázku o jednom jednotlivcovi.

Answer.representation Answer.lean 64

Spĺňanie týchto dvoch požiadaviek na odpovede je ekvivalentné s tým, že máme presne jeden objekt, ktorého vlastnosti sú v súlade s každou odpoveďou.

Answer.no\_privilege Answer.lean 75

Ak navyše požadujeme, aby žiadne premenovanie nezmenilo odpovede, musí existovať práve jeden objekt. Platí to aj naopak.

Answer.diagonal Answer.lean 89

Každému objektu zadajte len jednu otázku s odpoveďou áno alebo nie. Položte každú otázku na jej vlastný objekt a obráťte odpoveď. To dáva otázku chýbajúcu zo zoznamu.

## 72

**Transkripcia a interné číslovanie**

Prvé štyri výsledky rozširujú odpovede áno alebo nie na svojvoľné odčítania. Nasledujúcich sedem sa zameriava na to, koľko otázok sa dá vložiť do tabuľky, ktorá dáva každému objektu jedno číslo otázky.

Readout.recode\_iff Readout.lean 13

Spôsob prenosu odčítaní rešpektuje všetky neskoršie konverzie presne vtedy, keď každý prijímací bod vždy získava svoju hodnotu z jedného pevného zdroja.

Readout.reports Readout.lean 26

Spôsob prenosu odpovedí s odpoveďou áno alebo nie rešpektuje zápor a každú "aspoň jednu" otázku presne vtedy, keď pochádza z jedinečnej tabuľky zdrojov.

Readout.extend Readout.lean 39

Takéto pravidlo pre odpovede áno alebo nie sa vzťahuje výlučne na pravidlo pre všetky typy odčítania, ktoré rešpektuje konverziu.

Readout.reverse\_comp Readout.lean 63

Správa ide od A do B a potom do C. Ak chcete sledovať odčítanie späť k jeho zdroju, začnite na C, prejdite späť cez B a skončíte na A.

Inside.fixed Inside.lean 13

Položte každú otázku na jej vlastný objekt a menite odpovede podľa rovnakého pravidla. Ak sa výsledná otázka nachádza aj v tabuľke, pravidlo musí ponechať aspoň jednu odpoveď nezmenenú.

Inside.smaller Inside.lean 18

Ak pravidlo mení každú odpoveď, otázka, ktorú vytvoríme z vlastných položiek tabuľky pomocou tohto pravidla, musí chýbať.

Inside.two\_answers Inside.lean 24

Pri dvoch odlišných možných odpovediach jedna otázka číslo na objekt nemôže pokryť každú otázku.

Inside.capacity Inside.lean 35

Vzhľadom na objekty, ktoré môžeme číslovať, môže vnútorná tabuľka tohto druhu presne uviesť všetky otázky, keď sú všetky možné odpovede identické.

Inside.cannot\_close Inside.lean 44

Predpokladajme, že interná tabuľka uvádza každú otázku v triede uzavretú pod záporom. Otázka, ktorá sa pýta každého záznamu na jeho vlastné číslo, nemôže tiež patriť do tejto triedy.

Inside.self\_allowed Inside.lean 53

Každý sa môže opýtať, či som to ja. Problém je v tom, že sa snažíme zapájať do tabuľky všetky možné otázky.

Inside.outside Inside.lean 56

Nech otázky slúžia ako vonkajšie označenia a každá otázka má označenie.

## 73

**Zaznamenávanie každej akcie**

Pravidlo sa musí vzťahovať na každý systém s východiskovým bodom a akciami. Preklad zachovávajúci akcie musí zachovať výsledok. V kóde sa posledná akcia uvádza na začiatku zoznamu.

Word.commutes Word.lean 25

Ak preklad zachováva to, čo robí každá akcia, preklad po akejkoľvek sekvencii akcií tiež dáva zhodný výsledok.

Word.universal Word.lean 31

Odoslať prázdny záznam na východiskový bod a rešpektovať každú akciu. Toto jedinečne určuje, ako preložiť každú sekvenciu do stavu.

Word.remembers Word.lean 39

Na stroji, ktorý zaznamenáva len akcie, ak sa nasleduje akákoľvek sekvencia z prázdneho záznamu, zostavuje sa táto sekvencia v súbore.

Word.read Word.lean 44

Ak bežná metóda jednoducho vykonáva postupnosť akcií, skúšanie jej raz na záznamníku odhalí postupnosť.

Word.action Word.lean 47

Pravidlo, ktoré rešpektuje všetky akcie zachovania prekladu, je ekvivalentné vykonávaniu jedinečnej pevnej konečnej sekvencie akcií.

Word.every\_word Word.lean 58

Každá konečná sekvencia stanovená vopred skutočne funguje konzistentne naprieč strojmi.

Word.rename Word.lean 64

Premenovanie akcií na záznamníku a výsledná sekvencia nasleduje premenovanie položky po položke.

Word.only\_silence Word.lean 69

Pri najmenej dvoch druhoch akcie môže spoločné pravidlo, ktoré rešpektuje preklady a tiež uprednostňuje žiadne akčné meno, vykonávať iba prázdny postup.

Word.no\_labels Word.lean 82

Keď neexistujú žiadne druhy akcie, konzistentná metóda nás jednoducho ponecháva na východiskovom bode.

## 74

**ľubovoľný počet dní v pevnom tempe**

Prvých päť výsledkov sa pýta, či jeden spôsob výberu času môže fungovať všade. Ďalších päť opraví stroj a východiskový bod. Odčítanie závisí len od úplných stavov, ale môžeme test meniť.

Policy.clock Policy.lean 13

Skús aspoň raz počítanie prirodzených čísel. Odhaľuje jedinečný pevný počet krokov pre každé pravidlo, ktoré rešpektuje všetky preklady zachovávajúce kroky.

Policy.all\_numbers Policy.lean 23

Každé pevné nezáporné celé číslo krokov spĺňa túto požiadavku konzistentnosti.

Policy.not\_forced Policy.lean 27

Povedzte akýkoľvek počet krokov. Ďalšie konzistentné pravidlo môže mať iný počet krokov.

Policy.double Policy.lean 36

Prejdite z pridávania jedného na pridávanie dvoch. Keď začneme od nuly a urobíme rovnaký počet krokov, výsledok sa zdvojnásobí.

Policy.neutral\_pace Policy.lean 43

Ak aj kombinácia dvoch krokov do jedného musí zachovať výsledok tohto istého pravidla, môže sa vrátiť iba počiatočný bod.

Trace.test Trace.lean 20

Pevný test môže vytvoriť úplný záznam, ak a len ak každá návšteva daného úplného stavu dáva rovnakú odpoveď.

Trace.unrestricted Trace.lean 30

Jedna cesta môže podporovať akýkoľvek záznam o odčítaní presne vtedy, keď každý deň navštívi iný úplný stav.

Trace.single Trace.lean 43

Vzhľadom na pravidlo a cestu, skoršie pozorovania určia čítanie presne vtedy, keď sme už pozorovali stav pre daný deň.

Trace.future Trace.lean 63

Po pozorovaní cez otvor k, vieme, všetky údaje presne, keď sa ďalší otvor vráti do úplného stavu sme videli predtým.

Trace.reachable\_known Trace.lean 79

Dva testy vytvárajú rovnaký kompletný záznam presne vtedy, keď sa zhodujú na každom skutočne navštívenom štáte.

## 75

**Posúva čas krok za krokom**

Môžeme použiť to isté pravidlo opakovane. Opakovanie znamená, že sa úplný stav opätovne vyskytuje. Návrat na začiatok znamená, že stav je ten v štvrti 0.

Step.add Step.lean 17

Urobte jeden krok a potom ďalší. Dosiahneme rovnaký bod ako keby sme ich kombinovaný počet krokov vykonali priamo od začiatku.

Step.move Step.lean 22

Z dvoch identických úplných stavov, ktoré majú rovnaký počet ďalších krokov, stále prinášajú identické výsledky.

Step.push Step.lean 26

Preklad, ktorý zachováva jeden krok, zachováva aj výsledok ľubovoľného počtu po sebe nasledujúcich krokov od začiatku.

Step.count Step.lean 32

Začnite od nuly a pridávajte vždy jednu. Čítanie sa rovná počtu vykonaných krokov.

Step.injective Step.lean 37

Ak jeden krok nikdy nezlučuje odlišné stavy, žiadny konečný počet krokov ich nezlučuje.

Step.forward Step.lean 42

Ak sa úplný stav opakuje, každý stav, ktorý sa neskôr dosiahne na tejto ceste, sa tiež opakuje.

Step.no\_early\_repeat Step.lean 50

Ak sa stav v režime k nikdy nevráti, ani tento režim, ani žiadny predchádzajúci režim nemôže mať svoj stav opakovaný neskôr.

Step.cycle Step.lean 58

Keď jeden krok nikdy nezlučuje stavy, opakovanie kdekoľvek na ceste je ekvivalentné návratu počiatočného stavu.

Step.far Step.lean 68

Ak sa počiatočný stav vráti raz, vráti sa po každom termíne, ktorý určíme.

Step.rare Step.lean 77

Keď jeden krok nikdy nezlučuje stavy, stav vo zvolenom čase sa nikdy nevráti, znamená to presne, že celá cesta je bez opakovaní.

## 76

**Znova sa objavuje a znova mizne.**

Začnite s áno, potom nie od miesta 1 po miesto k. Vždy, keď výsledok vyžaduje, aby záznam bol možný, uveďte túto podmienku výslovne.

Again.earliest Again.lean 24

S počiatočnou odpoveďou áno a k odpoveďami nie v rade, žiadna z týchto k slotov nemôže mať počiatočný stav.

Again.minimal Again.lean 31

Pokiaľ sa počas prerušenia nezúčastní počiatočný stav, potvrdenie iba v počiatočnom stave reprodukuje záznam.

Again.admissible Again.lean 33

Počiatočná odpoveď áno, po ktorej nasleduje k odpovedí nie, je možná presne vtedy, keď sa stroj počas tohto úseku vyhýba počiatočnému stavu.

Again.at\_time Again.lean 38

Vzhľadom na tento záznam, každý povolený test hovorí áno v určitom čase presne vtedy, keď je stroj späť v počiatočnom stave.

Again.infinitely Again.lean 47

Ak je začiatočný stav áno a opakuje sa, bude tam neskôr áno, nech čakáme ako dlho.

Again.weak Again.lean 52

Ak sa zaznamená prípadný prerušenie, každá povolená skúška musí povedať "áno" presne vtedy, keď sa opakuje počiatočný stav.

Again.often\_iff Again.lean 60

Pod rovnakým predpokladom podmienky, ktoré zaručujú ďalšie áno, zaručujú aj neskoršie áno po uplynutí akejkoľvek lehoty.

Again.after\_loss Again.lean 65

Každý test, ktorý začína s "áno" a nesie žiadny ďalší krok, musí povedať "áno" presne vtedy, keď sa opakuje počiatočný stav.

Again.relapse Again.lean 75

Ak prerušenie trvá aspoň jeden časový úsek a po každom uplynutí lehoty sa opakuje počiatočný stav, opakuje sa aj obdobie bez odpovedí.

Again.incompatible Again.lean 85

Ak sa môže vyskytnúť nie po každom termíne, neexistuje čas, od ktorého odpoveď zostane áno navždy.

Again.no\_law Again.lean 90

Pravidlo a možné prerušenie pozitívnej dĺžky samotné nemôžu prinútiť každý pevný test, aby nakoniec povedal áno navždy.

Again.split Again.lean 97

Buď všetky povolené testy opakovane odpovedajú áno bez toho, aby zostali áno, alebo niektorý povolený test nikdy znova neodpovie áno.

## 77

**Stav posledného dňa prerušenia**

Čítaj "nie" od miesta 1 do miesta k a "áno" navždy potom. Pre k je stav na poslednom no určuje, či je možné toto čítanie.

Restoration.unpack Restoration.lean 14

Kalendár, ktorý začína s "áno", prestáva na niekoľko časových úsekov a potom zostáva "áno", má prerušenie a nakoniec kontinuitu.

Restoration.forbid Restoration.lean 21

Ak nakoniec nastane trvalé "áno", úplný stav jeho konečného slotu sa už nikdy nemôže vrátiť.

Restoration.optimistic Restoration.lean 32

Ak sa tento posledný stav nikdy nevráti, vylúčte všetky štáty, ktoré boli navštívené počas prerušenia. Potom každý slot od nasledujúceho po ňom dáva áno.

Restoration.pessimistic Restoration.lean 44

Za rovnakých podmienok, ak sa počítá len počiatočný stav ako áno, výsledkom je kalendár s jedným áno v bode 0.

Restoration.criterion Restoration.lean 54

Po najmenej jednom po sebe nasledujúcom "nie" je možné trvalé zotavenie v určený deň presne vtedy, keď sa konečný stav prerušenia nikdy neopakuje.

Restoration.eventual Restoration.lean 60

Ak sa niektoré čítanie nakoniec po prerušení natrvalo obnoví, existuje čítanie, ktoré sa natrvalo obnoví hneď, ako prestávka skončí.

Restoration.alternatives Restoration.lean 67

Vždy, keď je možné trvalé zotavenie, to isté pravidlo tiež umožňuje ďalšie čítanie, ktoré po prerušení nikdy nepovie áno.

Restoration. never\_compelled Restoration.lean 76

Vzhľadom na možné prerušenie samotné pravidlo nemôže okamžite po tom, ako sa zobrazí, navždy obnoviť každé čítanie.

Restoration.all\_lengths Restoration.lean 81

Ak jeden krok nikdy nezlučuje stavy a jeden záznam trvalého obnovenia po pozitívnom prerušení je možný, potom je možný každý záznam.

Restoration.shorter Restoration.lean 85

Ak je možné po dlhšom prerušení trvalo obnoviť, iný odber môže tiež spôsobiť kratšie prerušenie.

Restoration.boundary Restoration.lean 89

Pri prerušení s nulovou dĺžkou môže jediný stacionárny bod dať trvalé áno. Už nepotrebujeme posledný štát, aby sa držal ďalej.

## 78

**Počítanie úplných stavov**

Počítanie iba odlišných stavov, ktoré sú skutočne dostupné z vybraného východiskového bodu. Identické údaje môžu prísť z rôznych štátov v rôznych dňoch.

Size.count\_bound Size.lean 14

Zoznam obsahujúci postupnosť odlišných stavov musí byť aspoň taký dlhý ako táto postupnosť.

Size.segment Size.lean 28

Ak sú všetky stavy v úseku cesty odlišné, každá horná hranica počtu pre celú cestu musí byť aspoň dĺžkou tohto úseku.

Size.grow Size.lean 35

Platná horná hranica stavu zostáva platná, ak ju zvýšime.

Size.collision Size.lean 39

Ak je dosiahnuteľných najviac n stavov, aspoň dva sloty od nuly do n už zdieľajú stav.

Size.forced\_cycle Size.lean 47

Pri konečnom počte dosiahnuteľných stavov a bez zlúčenia v jednom kroku sa musí počiatočný stav opakovať.

Size.two\_signs Size.lean 51

V takomto konečnom systéme, keď áno uľahčí cestu nie, obe hodnoty sa opakujú za každým budúcim dátumom.

Size.minimum Size.lean 57

Trvalé obnovenie po prerušení k po sebe nasledujúcich slotov vyžaduje aspoň k plus 2 úplné stavy.

Size.merging Size.lean 61

Ak konečne veľa dosiahnuteľných stavov produkuje trvalé zotavenie, kroková funkcia nemôže byť jedna ku jednej na celom priestore stavov.

Size.autonomous\_cover Size.lean 68

Ak sa v režime j opakuje predchádzajúci stav, potom sa nikdy nezobrazí žiadny nový stav. Vidíme najviac j stavov.

Size.exact\_cap Size.lean 81

Obmedzenie n zahŕňa všetky dosiahnuteľné stavy, ak a len ak sa nejaký stav už opakuje v prvých n plus 1 slotoch.

## 79

**Čo nám môže o budúcnosti povedať obmedzená vzorka?**

Nech k spočítajú po sebe nasledujúce odpovede "nie" a m nasledujúce odpovede "áno", ktoré sme videli neskôr. Ak nepovieme inak, už sme videli aspoň jedno "áno" po prerušení.

Window.from\_forever Window.lean 15

Ak je počiatočná odpoveď áno a každé miesto po prerušení je áno, celý kalendár spĺňa cieľový vzor.

Window.across Window.lean 27

Keď sme videli obnovu, úplný stav v ktoromkoľvek úseku prerušenia sa líši od každého neskoršieho stavu v vzorke.

Window.loop Window.lean 42

Ak sa úplný stav opakuje počas prebiehania odpovedí áno po obnovení, odpoveď zostáva áno navždy.

Window.cost Window.lean 58

Po k po sebe nasledujúcich odpovediach nie, po ktorých nasleduje m po sebe nasledujúcich odpovedí áno, ďalšie nie vyžaduje aspoň k plus m úplných stavov.

Window.guarantee Window.lean 66

Pri pozitívnom úseku pozorovaného zotavenia horná hranica striktne pod k plus m zaručuje trvalé zotavenie.

Window.universal Window.lean 70

Táto striktná nerovnosť platí pre každý stroj, ktorý sme definovali. Nepotrebujeme žiaden káblový diagram pre žiadny konkrétny stroj.

Window.three\_observations Window.lean 73

S maximálne štyrmi stavmi, dva dni nie, po ktorých nasleduje áno od tretieho do piateho dňa, zaručujú, že áno navždy.

## 80

**Otáčacie číslo a počítadlo, ktoré sa zastaví**

Jeden príklad sa opäť zatmie hneď po skončení vzorky. Druhá zostáva zapnutá. Ukazujú limity na to, ako dlho sa musíme pozerať a koľko štátov potrebujeme na vytvorenie záznamu.

Wheel.position Wheel.lean 14

Stroj sa posúva o jednu polohu za sebou. Celkový počet krokov sa vydelí počtom pozícií a zvyšok nám povie, kde sme.

Wheel.wheel\_size Wheel.lean 21

Na všetkých sa objaví číslica s kladným počtom poloh. Každá hranica, ktorá ju pokrýva, musí byť aspoň rovnaký počet položiek.

Wheel.sample Wheel.lean 32

Na číselníku s k plus m polohami môže byť najprv k áno, potom k nie, potom m áno.

Wheel.fails\_next Wheel.lean 48

Na druhý deň po poslednom známom áno sa tento číselník vráti na nie.

Wheel.sharp Wheel.lean 54

Pre kladné k a m vzorka zaručuje, že od tej doby pre všetky povolené stroje platí "áno" presne vtedy, keď je horná hranica nižšia ako k plus m.

Wheel.stops Wheel.lean 64

Iný pult postupuje postupne do jednej pozície a navždy sa zastaví na pozícii k plus 1.

Wheel.lasts Wheel.lean 71

Tento stop counter produkuje celý záznam presne k tmavých otvorov, po ktorých nasleduje "áno navždy".

Wheel.hold\_size Wheel.lean 78

Začíname od nuly a končíme na konci, trvá to len k plus 2 stavy po celej ceste.

Wheel.attainable Wheel.lean 81

Pri aspoň jednom tmavom otvoru je príklad trvalého obnovenia presne vtedy, keď dovolíme aspoň k plus 2 stavy.

Wheel.twin Wheel.lean 88

Na každom mieste až do konca pozorovania sa hodí číselník a merač brzdenia. V ďalšom priestore sa jeden z nich zatmie a druhý zostane zapnutý.

Wheel.threshold Wheel.lean 104

Pri limitu štyroch štátov, áno, v dňoch 3 a 4 to nedosahuje. Vidieť áno cez piaty deň je dosť.

Stránky · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Ďalší záznam → · 81](book-3-3.md#81)

[Sprievodca čítaním](README.md) · [Čítajte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Biblické otázky (265)](questions.md) · [Predpoklady (144)](premises.md) · [Čo môžeme uzavrieť (49)](claims.md)
