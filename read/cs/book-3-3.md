# Credo · 3 · Vnitřní struktura existence · 81–92

[Průvodce čtením](README.md) · [Čtěte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Bible otázky (265)](questions.md) · [Co předpokládáme (144)](premises.md) · [Co můžeme uzavřít (49)](claims.md)

čeština · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Jazykový index](../../LANGUAGES.md)

> Tento text byl přeložen počítačem a může obsahovat chyby. Před tím, než budeš učit, porovnej tento překlad s originálem. Anglický text je uveden tam, kde chybí překlad.

Toto čtenářské vydání se řídí původními čísly stran. Zkontrolujte si v originále schémata, vzorce a pokusy.

Stránky · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Vylučování nemožných vzorků**

Dostatečně silné předpoklady mohou být nemožné splnit. Také zkontrolujeme, zda alespoň jeden stroj dokáže tyto údaje vyvolat.

Evidence.sample\_of\_pattern Evidence.lean 11

Vezměte si jakýkoliv kompletní kalendář, který zůstane "ano" navždy po zotavení. Každá konečná část od začátku splňuje příslušné požadavky na pozorování.

Evidence.possible Evidence.lean 14

Pro kladné k a m je nejmenší omezení, které umožňuje vzorek, k plus menší z m a 2.

Evidence.useful Evidence.lean 28

Aby byl vzorek možný a aby bylo zaručeno trvalé získání, musí být vázaná hodnota nejméně k plus 2 a přísně menší než k plus m.

Evidence.least\_days Evidence.lean 33

Předpokládejme, že známá horní hranice n je alespoň k plus 2. Nejkratší doba, kdy odpovědi "ano" zaručují, je přesně n minus k plus 1 den.

Evidence.every\_cut Evidence.lean 48

Bez ohledu na to, kolik po sobě jdoucích odpovědí ano, pokud jsou povoleny stavy k plus m, stále máme protinázor pro záruku.

Evidence.four Evidence.lean 53

S čtyřmi státy jsou možné jak dvoudenní, tak třídenní "ano". Jenom ta delší zaručuje trvalost.

## 82

**Hodiny s celým číslem, které můžeme spustit pozpátku.**

Hodiny přidávají jeden na každý krok. Nastavte nulu a zachovejte krok i výchozí bod. Zbývá pouze funkce totožnosti. Pořád můžeme změnit test na čtení hodin.

Shift.reversible Shift.lean 16

Přidání jednoho na každém kroku na celkové přímce nikdy nespojuje stavy a každá pozice má předchůdce.

Shift.forwards Shift.lean 19

Začneme na nulce na celé čáře a přidáme jeden denně. Číslo dne pak odpovídá dosaženému celému číslu.

Shift.unbounded Shift.lean 26

Hodiny celých čísel navštěvují nový stav navždy. Žádná konečná hranice nezahrnuje jeho dosažitelné stavy.

Shift.commutant Shift.lean 32

Každá funkce od celé hodiny k sobě, která zachovává svůj krok posouvá celou přímku o pevnou vzdálenost.

Shift.rigid Shift.lean 55

Pokud také ponecháme nulu pevnou, i posun musí být nulový. Každý bod zůstane tam, kde je.

Shift.without\_origin Shift.lean 60

Bez určeného výchozího bodu, neměnná vlastnost pod každým přejmenováním, která zachovává kroky, dává stejnou odpověď v libovolných dvou bodech.

Shift.template Shift.lean 70

Hodiny s celým číslem a jedna pevná zkouška mohou způsobit přerušení libovolné délky, po němž následuje trvalé ano.

Shift.alternative Shift.lean 77

Další test souhlasí v nekonečné minulosti až do posledního dne přerušení a pak už nikdy neřekne ano.

Shift.any\_horizon Shift.lean 91

Vyberte si poslední den pozorování. Vždycky můžeme přejít na test, který je v pořádku celý den a hned potom zmizí.

Shift.unforced Shift.lean 103

Nastavte celé hodiny a výchozí bod. Změna jen testu může vytvořit jakýkoliv kalendář od nuly.

## 83

**Schované informace na začátku**

Použijte stejný reverzibilní krok a stejnou pevnou zkoušku. Tentokrát počáteční stav obsahuje přepínač, který předchozí údaje ještě neodhalily.

Hidden.orbit Hidden.lean 18

V stavu, který zahrnuje přepínač, krok mění pouze čas. Ten spínač zůstane na místě.

Hidden.reversible Hidden.lean 20

I když je přepínač v kompletním stavu, můžeme sledovat každý krok zpět.

Hidden.state\_at Hidden.lean 25

Začněte s vypínačem v jedné poloze. Po jakémkoli počtu dnů se dostaneme k odpovídajícímu datu s nezměněným přepínačem.

Hidden.twin Hidden.lean 33

Oba nastavení spínače se shodují v minulosti až do posledního dne přerušení. Potom jeden říká trvalé ano a druhý už nikdy neříká ano.

Hidden.both\_gaps Hidden.lean 50

Oba výchozí body opravdu odpovídají původnímu ano a následnému přerušení. Předpoklady jsou konzistentní.

Hidden.two\_outcomes Hidden.lean 54

Pod stejným pravidlem a zkouškou, jeden výchozí bod nakonec říká ano navždy, zatímco druhý nikdy neříká další ano.

Hidden.same\_full\_state Hidden.lean 61

Pokud se úplné stavy ve dvou případech opravdu shodují, údaje po stejném počtu dalších kroků se také shodují.

Hidden.externally\_distinct Hidden.lean 67

Žádný překlad nemůže zachovat denní krok i čtení, když se přibližuje od prvního bodu k druhému.

## 84

**Dolní hranice obou cest kombinovaných**

Jeden kalendář se obnoví trvale včas. Další souhlasí, ale později se mu to nepodaří. Spočítejte všechny různé státy, které obě cesty navštívily.

Diverge.mismatch Diverge.lean 16

Pokud se dva záznamy na jednom stroji začínají stejně, dřívější tmavé otvor nemůže sdílet svůj stav s pozdějším pozorovaným otvorem na druhé cestě. Pro počáteční časový úsek zkontrolujte i další čtení.

Diverge.bad\_segment Diverge.lean 34

Na cestě, která později selže, musí být každý stav od nuly až po poslední známé ano odlišný.

Diverge.aligned Diverge.lean 41

Pokud se cesty setkávají ve stejné době nebo se chybná cesta spojí s trvalým úsekem druhé cesty příliš brzy, nemohou se odbočit podle potřeby.

Diverge.apart Diverge.lean 53

Žádný z prvních k plus 2 stavů na cestě trvalého zotavení nemůže být sdílen s prvními k plus m stavy na druhé cestě.

Diverge.cost Diverge.lean 63

Sčítají se dvě nesouvislé skupiny stavů. Jeden stroj musí mít místo pro nejméně dvakrát k plus m plus 2 stavy.

## 85

**Může ten samý stroj pojmout dvě budoucnosti?**

Stejná čára s koncovým bodem, dvěma výchozími body a jednou sadou odhadu. Vidět alespoň jeden znak uzdravení je důležité.

Common.offset Common.lean 17

Ať dva ukazatele sledují stejnou přímku. Přední ukazatel začíná na slotu k plus m a končí na posledním slotu.

Common.persistent Common.lean 27

Z předního výchozího bodu získáme přesně k tmavých otvorů, po nichž následuje trvalé světlo.

Common.early Common.lean 36

Z posledního výchozího bodu se odčty mohou shodovat s první cestou v celém vzorku, pokud jsme již pozorovali nějaké zotavení.

Common.extinguished Common.lean 45

Jeden slot po posledním pozorování, zadní ukazatel dává znovu ne.

Common.witness Common.lean 53

Podle stejného pravidla a výkladu tyto dva výchozí body skutečně poskytují požadovanou nesouhlas.

Common.budget Common.lean 62

Průběh s dvakrát k plus m plus 2 stavy má místo pro obě cesty.

Common.sharp Common.lean 72

Jakmile jsme pozorovali obnovení, sdílený stroj může vytvořit tuto nesouhlas přesně, když má alespoň dvakrát k plus m plus 2 stavy.

Common.against\_known Common.lean 78

Předpokládejme, že víme, že jeden výchozí bod dává trvalé zotavení a celkový počet států klesne pod prah pro nesouhlas. Další výchozí bod odpovídající vzorku musí odpovídat i celému kalendáři.

Common.seven\_or\_eight Common.lean 85

Po dvou dnech ne, následovaných dvěma dnech ano, sedm společných států nemůže přijmout obě budoucnosti. Osm plechovek.

## 86

**Když ještě nevidíme jediné zotavení**

M rovná se nula se bere odděleně. Konstrukce na předchozí stránce potřebuje kladné m.

Before.disjoint Before.lean 9

Než uvidíme nějaké zotavení, první dvě sloty druhé cesty také nemohou sdílet první k plus 2 stavy potřebné trvalou cestou.

Before.cost Before.lean 32

Spočítejte oba výchozí body dohromady. Tato nejednoznačnost vyžaduje nejméně k plus 4 úplné stavy.

Before.on\_time Before.lean 62

V příkladu navíc, začínání od nuly nás dovede do cílového bodu včas a nechá nás tam.

Before.waits Before.lean 72

Druhý ukazatel začíná na slotu k plus 2 a nejprve se přesune do speciálního čekacího slotu.

Before.range Before.lean 77

Pokud se druhý ukazatel nikdy nepoužije, zůstává v čekacím prostoru od prvního kroku.

Before.later Before.lean 87

Pokud je uvolněn, druhý ukazatel se připojí k původní cestě do koncového bodu o jeden krok později.

Before.different Before.lean 98

Dvě nastavení pro uvolnění dávají druhému ukazatele buď žádné další odpovědi ano nebo návrat o den později, než bylo plánováno.

Before.witness Before.lean 110

Oba příklady nesouhlasu, den zpoždění a vůbec žádný návrat, používají pouze k plus 4 stavy.

Before.zero\_boundary Before.lean 139

Než uvidíme nějaké zotavení, přesná spodní hranice pro model s nesouhlasem je k plus 4.

Before.all\_lengths Before.lean 147

Před prvním novým "ano" je dolní hranice k plus 4. Když uvidíme nové ano, stane se to dvakrát k plus m plus 2.

## 87

**Každé čtení od teď**

Stroj má svůj výchozí bod, krok a test, jak ho přečíst. Dva stavy jsou odlišitelné, pokud budou mít různé hodnoty v budoucnu.

Observer.suffix Observer.lean 27

Začněte znovu nahrávat ve stavu dosaženém po n krocích. Čteme část původního záznamu od bodu n.

Observer.shift Observer.lean 32

Udělej krok od daného stavu a pak začni číst. Tímto se přesně odehrává první záznam z původního záznamu.

Observer.preserves Observer.lean 38

Překlad, který zachovává kroky a čtení, také zachovává všechna budoucí čtení z každého stavu.

Observer.agreement Observer.lean 44

Srovnejte i výchozí body a všechny kalendáře před a po překladu se shodnou.

Observer.route Observer.lean 48

Překlad zachovávající začátek a krok odpovídá úplným státům, které obě strany navštěvují každý den.

Observer.one\_route Observer.lean 52

Pokud je každý stav dosažitelný od začátku, může se zachovat výchozí bod, krok a odčty.

Observer.into\_reduced Observer.lean 58

Předpokládejme, že všechny stavy na obou stranách jsou dosažitelné a budoucnost rozlišuje stavy na přijímající straně. Identické záznamy poskytují jedinečný překlad, který pokrývá celý tento systém.

## 88

**Jak můžeme odstranit neshody, které nejsou vidět?**

Změňte každý stav na celý budoucí záznam, který začíná tam. Rozlišitelné záznamy poskytují minimální počet rozlišitelných stavů, které potřebujeme, ačkoli některé vnitřní stavy mohou zůstat skryté.

Minimal.reconstruction Minimal.lean 10

Dva stroje se všemi nadbytečnými stavy odstraněny dávají stejný záznam přesně, když je jedinečná shoda jejich celých struktur.

Minimal.path Minimal.lean 34

Vezměte si zbývající části kalendáře jako stavy. Po n krocích máme část začínající na slotu n.

Minimal.actual Minimal.lean 44

Zbylé části pak sestaví stroj, který den za dnem přečte původní kalendář.

Minimal.reduced Minimal.lean 50

Každá z těchto částí je dosažitelná a dvě různé části v určitém okamžiku dávají odlišné údaje.

Minimal.compress Minimal.lean 62

Pokud je každý stav v původním stroji dosažitelný, existuje jedinečný způsob, jak jej zmapovat na stroj, udržet pouze rozlišitelné pokračování.

Minimal.tails Minimal.lean 67

Zmenšený stroj má nejvíce n stavů přesně tehdy, když se dvě z prvních n plus 1 pokračování shodují.

Minimal.lower Minimal.lean 74

Každá horní hranice dosažitelných stavů stroje, který vytváří stejný kalendář, musí zahrnovat počet stavů sníženého stroje.

Minimal.exact\_memory Minimal.lean 79

Můžeme vytvořit kalendář s nejvýše n stavy? Musíme jen zkontrolovat, zda standardní stroj postavený z možných pokračování spadá do tohoto limitu.

Minimal.price Minimal.lean 86

Pro trvalé obnovení po k po sobě jdoucích tmavých otvorů s kladným k, musí být redukovaný stroj přesně v k plus 2 státech.

Minimal.invisible Minimal.lean 95

Ten samý kalendář může pocházet z konečné řady kroků nebo z celé hodiny, která navštěvuje nové pozice navždy.

## 89

**Jaké nápovědy o totožnosti nám může kalendář dát?**

První pozice již byla identifikována nezávisle. Při hledání druhého rozlište mezi testováním jen omezeného vzorku a předem se dozvědět, že někdo zapadá do celého kalendáře.

Identify.source Identify.lean 14

Pokud známá shoda pro první osobu musí zůstat pevná, zdroj odlišné druhé pozice musí být jiná kvalifikovaná osoba.

Identify.one\_match Identify.lean 19

S třemi na každé straně a první již identifikován, celý zápas je jedinečný přesně, když jen jeden z dalších dvou se kvalifikuje.

Identify.detect Identify.lean 48

Pokud každá cesta používá méně stavů než prah pozorování, jeden kandidát, který projde vzorkem, odpovídá jedinečné shodě, která odpovídá celému kalendáři.

Identify.known\_source Identify.lean 56

Předpokládejme, že už víme, že jedna osoba se hodí do celého kalendáře a obě mají příliš málo stavů, aby skryly nesouhlas. Pak může vzorek předat jen ta osoba.

Identify.zero\_known Identify.lean 63

Pokud jsme ještě neviděli uzdravení, ale stále přesně víme, že jedna osoba se hodí, kombinovaný počet pod k plus 4 stavy nám také umožní identifikovat tuto osobu ze vzorku.

Recognition.fits Recognition.lean 16

Uveďte výchozí body obou kandidátů ve stejném systému. Nyní můžeme použít kombinovanou hranici pro dvě cesty v příkladu tří osob.

Recognition.distinguishes Recognition.lean 25

V páru různých cest se přesně jedna osoba vejde do celého kalendáře, ale konečný vzorek nemůže určit tuto osobu jedinečně.

Recognition.sharp Recognition.lean 39

Pokud víme, že přesně jedna osoba odpovídá úplnému záznamu, přesný stav, který zaručuje identifikaci konečnými pozorováními, závisí na tom, zda jsme již viděli první zotavení.

Recognition.demo\_small Recognition.lean 58

V této ukázce cesta od jakéhokoli výchozího bodu návštěvy nejvýše čtyři úplné stavy.

Recognition.demo\_sample Recognition.lean 68

Jen jeden z dalších dvou lidí na demonstraci řekl ne první dva dny a ano od třetího do pátého dne.

Recognition. demo\_identifies Recognition.lean 75

V tomto příkladu, pokud je uveden první člověk a odlišná druhá pozice, konečný vzorek určuje jedinečnou platnou tabulku shod.

## 90

**Původní operace v předchozím svazku a položce 8**

V následujících srovnáních jsou uvedeny první dvě knihy odděleně. Zde porovnáme jednorázovou operaci v této knize s dřívějším generujícím systémem a ptáme se, zda sama operace může vyřešit tři jména.

Calibration.number Comparison.lean 14

Obě knihy vyjadřují "přesně tři lidi" odlišně. Kontrola každé části ukazuje, že výrazy jsou ekvivalentní.

Calibration.generation Comparison.lean 23

Reflexe a podmínky vytváření v předchozí knize postačují k tomu, aby její párující operace splňovala požadavky této knihy na swapy a libovolné přejmenování.

Calibration.all\_choices Comparison.lean 37

Vezměte operaci v této knize a vyberte si jako výchozí bod a její protějšek libovolné dva odlišné lidi. Můžeme dokončit systém, který splňuje podmínky předchozí generace.

Calibration.forget\_origin Comparison.lean 50

S více než jednou osobou, odložte dřívější výchozí bod a úvahu. Podmínky zbývající operace jsou přesně naše dvě pravidla.

Calibration.built\_in Comparison.lean 60

Dříve uvedená interpretace zahrnuje výrobní podmínky podle definice. Jeho provoz automaticky splňuje nová pravidla.

Calibration.eight Comparison.lean 63

V bodě 8 v předchozí knize se říká, že Otec, Ježíš a Duch svatý jsou odlišní a společně představují všechny tři osoby, o nichž se mluví.

Calibration.named\_points Comparison.lean 67

Pod rolí uvedenými v bodě 8 se původní operace vztahuje na Otce a Ježíše, což dává zbývající osobu.

Calibration.every\_eighth Comparison.lean 76

Jakmile určíme, které dvě osoby v novém modelu odpovídají Otci a Ježíši, třetí shodou a celý stůl jsou jedinečné.

Calibration.no\_second Comparison.lean 82

Identifikujte jen otce a dvě shody zachovají celou operaci. Jedna osoba se shoduje s danou jinou osobou s Ježíšem, zatímco druhá ne.

## 91

**Denní hodnoty v položce 17**

Porovnejte jen sloupce zaznamenávající lidský život od dne smrti v starším modelu. Jeho interpretace už vyžaduje, aby život pokračoval po zotavení.

Calibration.Days.clock Comparison.lean 100

Den smrti počítej jako den první. Přidejte první ano ke starému záznamu s ano od třetího dne dále, abyste získali nový vzor.

Calibration. Days.projection Comparison.lean 115

V sloupci, která odpovídá bodě 17 předchozího svazku a vzorku všech 31 bodů, přidání prvního "ano" dává nepřerušený řetězec "ano" odpovědí, které začínají přesně třetí den.

Calibration. Days.admissible Comparison.lean 121

Některé pevné zkoušky mohou odpovídat kalendářnímu sloupci staršího modelu spolu s dnem nula přesně, když se úplný stav dne dva nikdy neopakuje.

Calibration.Days.same\_law Comparison.lean 128

Pokud jsou možné dvě počáteční dny bez zkoušky, pevné pravidlo nemůže přesto nutit každou povolenou zkoušku, aby se hodila do kalendáře podle bodu 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Pokud krok nikdy nespojuje státy a získáme kalendář včetně dne nula a položky 17, žádná konečná horní hranice nemůže pokrýt státy.

Calibration. Days.hidden\_state Comparison.lean 139

Podle stejného pravidla a zkoušky jsou dvě nastavení přepínače stejnými dřívějšími záznamy. Jeden odpovídá kalendáři modelu, který obsahuje všech 31 položek. Druhý chybí i v kalendáři položky 17.

Calibration.Days.enough Comparison.lean 148

S maximálně čtyřmi stavy, procházení vzorku přes pátý den nám dává model všech 31 položek, které odpovídají tomuto sloupci.

Calibration. Days.insufficient Comparison.lean 152

Čtyřmístný číselník s rozsvíceným světlem ve třetím a čtvrtém dni se nemůže vejít do celého kalendáře z předchozí položky 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Bez omezení na stavy, každá konečná řada pozorovaných odpovědí ano umožňuje dva pokračování. Jeden odpovídá sloupci a jeden ne.

## 92

**Porovnání identity a kalendáře**

Stále porovnáváme jen jednu identitu a jeden sloupek kalendáře. Dřívější model splňuje všech 31 požadavků. Další údaje odpovídající těmto dvěma vlastnostem stále vyžadují nezávislé důvody pro všechny 31.

Calibration.Joint.dated Comparison.lean 182

Pro konkrétní starší model, který již splňuje bod 17, je kalendářní vzor této knihy ekvivalentní k "ano" v den nuly a souhlasu den po dni od smrti.

Calibration. Joint.coordinate Comparison.lean 188

Jakmile se nastaví dřívější kalendářní podmínky, porovnání jak první osoby, tak denních odhadu je ekvivalentní podmínce nového projektu pro porovnání dvou pozic.

Calibration. Joint.identification Comparison.lean 195

Pokud dřívější model splňuje všech 31 položek a každá cesta navštíví nejvýše čtyři stavy, jedinečný kandidát procházející vzorkem poskytuje přesně jeden způsob, jak odpovídat totožnosti pomocí tohoto sloupce.

Calibration. Joint.actual\_example Comparison.lean 201

Mezi dřívějšími modely, které jsme vlastně sestavili, jeden má jedinečnou shodu s naší demonstrací na první osobě a jeden sloupek kalendáře.

Calibration. Joint.same\_record Comparison.lean 210

Změňte skryté tlačítko vybraného kandidáta. Záznam každého člověka během druhého dne zůstává stejný.

Calibration.Joint.detected Comparison.lean 222

Když je jeden ze tří lidí již spárován s prvním, zapnutí přepínače jiného člověka může dát jedinečnou shodu s těmito dvěma informacemi v dřívějším modelu.

Calibration.Joint.nobody Comparison.lean 236

Když je vypnutý, kalendář od smrti nesplní bod 17 z předchozí knihy pro každou osobu, kterou bychom mohli vybrat.

Calibration. Joint.all\_structure Comparison.lean 241

Udržujte operaci tří osob, první osoba, pravidlo, test a první dva dny pevně. Rozdíl ve třetím dni může zanechat jednu stranu s jedinečnou shodou a druhou s žádnou.

Stránky · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Několik předpokladů a křesťanské nauky](book-4-1.md#1)

[Průvodce čtením](README.md) · [Čtěte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Bible otázky (265)](questions.md) · [Co předpokládáme (144)](premises.md) · [Co můžeme uzavřít (49)](claims.md)
