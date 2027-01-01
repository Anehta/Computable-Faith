# Credo · 3 · Vnitřní struktura existence · 41–80

[Průvodce čtením](README.md) · [Čtěte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Bible otázky (265)](questions.md) · [Co předpokládáme (144)](premises.md) · [Co můžeme uzavřít (49)](claims.md)

čeština · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Jazykový index](../../LANGUAGES.md)

> Tento text byl přeložen počítačem a může obsahovat chyby. Před tím, než budeš učit, porovnej tento překlad s originálem. Anglický text je uveden tam, kde chybí překlad.

Toto čtenářské vydání se řídí původními čísly stran. Zkontrolujte si v originále schémata, vzorce a pokusy.

Stránky · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Jak malý může být jeden stroj?**

Nyní je otázka přísnější než v příkladu s číslicí. Obě budoucnosti musí používat jeden stroj se stejnými kroky, světlem a tabulkou stavů. Může se lišit pouze výchozí bod.

Po stejném přerušení zůstane B také rozsvícena po dobu m míst, ale později se zatemní. Oba k a m jsou kladné. Spočítej jednotlivé stavy, které obě cesty navštěvují společně.

Tady máme dvě odpovědi ne, následované dvěma odpověďmi ano. A potřebuje nejméně čtyři státy. B potřebuje čtyři další sloty, které nemůže sdílet s A. Spárování barev ukazuje pouze, že denní údaje souhlasí.

**Proč si mohou sdílet tak málo míst?**

A má k plus 2 různé stavy od slotu 0 do prvního návratu světla. B potřebuje k plus m více od otvoru 0 přes otvor před posledním pozorovaným světlem. Dokonce ani počáteční stav se nemůže opakovat dřív. V opačném případě by tmavá skvrna po startu spadla do osvětleného úseku.

Tyto dvě sady se také nemohou překrývat. Různé temné otvory jsou různé vzdálenosti od prvního světla. Po otevíracím světle následuje temnota, zatímco po trvalém světle nikdy. Pokud se obě cesty setkají ve stejnou dobu, jejich budoucnost bude navždy stejná a B už nikdy nebude tma.

Přidejte dvě sady sloty, které nemůžeme znovu použít. To dává minimální počet stavů pro jeden stroj, který může přijmout obě cesty.

<code dir="ltr">Dolní hranice = (k + 2) + (k + m) = 2k + m + 2</code>

S k a m oběma 2 dostaneme 8. Dřívější výsledek 4 byl pro jednu cestu. Zde počítáme obě cesty v jednom systému se dvěma možnými výchozími body.

## 42

**Zkuste přímku osmi buněk**

Je osm států dost? Uložit je do řady zleva doprava. Posuňte se o jedno místo doprava, kdykoli je to možné, a zůstaňte na nejzazším konci, jakmile ho dosáhnete.

A začíná na 4 a B na 0. Čtení pod každým otvorem je pevné. A dosáhne konce první. B projde další část temnoty.

| Denní | Nula | Jedna. | Dva. | Tři. | Čtyři. | Pět. |
| --- | --- | --- | --- | --- | --- | --- |
| Poloha A | 4 | 5 | 6 | 7 | 7 | 7 |
| Poloha B | 0 | 1 | 2 | 3 | 4 | 5 |
| Světlo pro A | Na | Vypnout | Vypnout | Na | Na | Na |
| Světlo pro B | Na | Vypnout | Vypnout | Na | Na | Vypnout |

**Kde se ukazatele liší**

A zůstává na konci od třetího dne. Čtvrtý den B dosáhne výchozího bodu A, stále zapáleného. O krok později B dosáhne prvního temného otvoru A. B se nakonec zastaví také u osvětleného otvoru, ale ten jeden temný den již vyvrací nikdy znovu tma od třetího dne.

Po dvou ne a dvou ano, může být odpověď ano navždy? Aby se dva výchozí body na jednom stroji nesouhlasili, sedm států je nedostatečných a osm je právě dost.

<code dir="ltr">Omezit obě cesty dohromady na 7 států a nesouhlas je nemožný. Dovolit 8 a můžeme napsat kompletní tabulku.</code>

## 43

**O hraničním případu jsme se mýlili.**

Co když nastavíme počet denních světlometů na nulu? Musíme udělat víc, než jen změnit vzorec. Tady přesně naše první přímka selhává.

V posledním vzorku B dosáhne výchozího bodu A v posledním pozorovaném dni světla. Ale pokud naše pozorování skončí ve druhém dni, pak jsme po přerušení neviděli žádné světlo. Pokud bychom v ten den přenesli B do osvětleného výchozího bodu A, bylo by to špatné čtení pro poslední tmavou skluz.

**Přidat dva stavy**

A stále prochází čtyřmi stavy, světlo, dvě tmavé otvory a trvalé světlo. Dát B samostatný rozsvícený start a tmavý čekací otvor. B tam vstoupí první den a může tam zůstat druhý den. Nech tam B navždy a světlo se nikdy nevrátí. V jiné verzi B vstoupí do prvního temného prostoru A druhý den a zotaví se o den později než A.

| Poslední poznámka | Kolikrát jsme viděli světlo od chvíle, kdy se znovu rozsvítilo? | Minimální součet umožňující dvě pokračování |
| --- | --- | --- |
| Druhý den | 0 | 6 států |
| Třetí den | 1 | 7 států |
| Čtvrtý den | 2 | 8 států |

Dokud nebude pozorováno zotavení, B nemůže sdílet své první dvě pozice s minimální sadou, kterou A potřebuje. Dvě další pozice stačí.

<code dir="ltr">Když je m = 0, dolní hranice je k + 4. Použijte 2k + m + 2 pouze tehdy, je-li m větší než 0.</code>

Když je k rovno 2, i špatný vzorec dává 6. Zkuste trojdenní přerušení a stará formula dává 8 zatímco nová konstrukce potřebuje jen 7. Správná odpověď na jeden příklad stále vyžaduje důkaz.

## 44

**Co můžeme rekonstruovat z úplného deníku?**

Představte si, že máme záznam od prvního dne, který se táhne nekonečně daleko do budoucnosti. Mohli bychom nyní určit úplný stav za každým dnem?

Pro každý den vyříznout ten den a celý záznam, který následuje. Pokud se dvě takové části shodují od začátku do konce, žádný test založený na budoucích odečtech tohoto světla nemůže tyto dva momenty rozlišit. Spočítejte je jako jeden pozorovatelný stav.

Čtěte stejný kalendář z různých pozic. První čtyři odlišné pokračování se od sebe liší. Potom vidíme jen to samé nepřetržité světlo.

**Postavte stroj z deníku**

Každé odlišné pokračování považujte za stav. Přečtěte si světlo z prvního záznamu a udělejte krok, když ten záznam pustíte. Začněte s celým deníkem. Stroj nám denně dává původní údaje. Každý stav je dosažitelný a dva různé stavy nakonec dávají různé údaje.

Odstraňte nedosažitelné stavy z obou strojů a kombinujte stavy, které nikdy nebudeme moci rozeznat. Stejný úplný záznam pak dává jedinečnou shodu všech jejich stavů.

<code dir="ltr">Identické kompletní kalendáře ⇔ Tyto dvě stroje se liší pouze přejmenováním</code>

Může se vyskytnout skryté vnitřní rozdíly. Nejmenší stroj s rozsvíceným světlem od třetího dne má přesně čtyři stavy. Celkové hodiny dávají stejný kalendář s nekonečně mnoha stavy.

## 45

**Identifikace druhé osoby z konečného záznamu**

Spojme ty dva argumenty. Máme tři kandidáty. Nezávislé informace již identifikovaly první. Může se řada záznamů shodovat jen s jedním z ostatních dvou?

**Zkuste nějaký pracovní příklad.**

Předpokládejme, že každý člověk navštíví maximálně čtyři úplné státy. Druhá role vyžaduje světlo na nultém místě, dvě tmavé místo v řadě a po něm trvalé světlo. Máme jen omezené údaje.

| Kandidát | Nula | Jedna. | Dva. | Tři. | Čtyři. | Pět. |
| --- | --- | --- | --- | --- | --- | --- |
| B | Na | Vypnout | Vypnout | Na | Na | Na |
| C | Na | Na | Na | Na | Na | Na |

B začíná na nule na čtyřmístném počítadle. C začíná v pravém rohu. Bs záznam splňuje prah na straně 37. Vzorky a horní hranice už naznačují, že B zůstane zapálen, takže to nemusíme předem předpokládat. C selže hned první den. B je tedy jediným kandidátem na druhé místo.

Předpokládejme, že limit stavu na každé cestě je nižší než součet temných dnů a světlých dnů, které jsme od té doby viděli. Přesně jedna osoba, která projde konečnou zkouškou, je pak ekvivalentní jedinečnému plnému shodu rolí a kalendářů.

<code dir="ltr">První osoba je známa a druhá jedinečně identifikována ⇒ Třetí je také určena</code>

**Mějte oddělenou otázku na paměti**

Pokud už víme, že jedna osoba se hodí do celého kalendáře, můžeme použít hranici na dvou cestách dohromady, abychom se zeptali, zda konečný záznam identifikuje tuto osobu. Nemůžeme tedy použít tento argument k tomu, abychom zjistili, že se na něj hodí kdokoliv. Výše uvedený příklad funguje bez předpokladu, že někdo odpovídá.

Tento krok identifikuje kandidáta, který splňuje stanovené podmínky. Stále potřebujeme důvody, proč tento kalendář popisuje Krista a důkazy o tom, že se vztahuje na státy v reálné historii.

## 46

**Srovnání s položkou 8 předchozího svazku**

Teprve teď otevřeme dřívější kód. Čísla pocházejí z tvrzení studie, která byla v tomto projektu rozlišena. Zde porovnáváme pouze tříčlennou strukturu v bodě 8. Plné vyznání by vyžadovalo mnohem víc.

Předchozí díl začíná bodem, odrazem, který vás vrací na začátek, když jste ho použili dvakrát, a operací na páry. Každý člen musí být dosažitelný od počátečního bodu těchto operací. Zde jsme odvodili tabulku nezávisle tím, že požadujeme, aby pořadí nemělo žádný rozdíl a aby přejmenování fungovalo konzistentně.

**Jak daleko můžeme porovnat ty dva výchozí body?**

Pravidla pro generování struktury v předchozím svazku naznačují, že její párující se operace splňuje naše požadavky. Naopak, vzhledem k tabulce v tomto svazku, vyberte jako výchozí bod a jeho odraz libovolné dva odlišné členy. Pak můžeme dokončit tuto část dřívější struktury. Pořád máme možnost vybrat si východisko.

| Co zahrnuje bod 8? | Co může nový důkaz udělat |
| --- | --- |
| Otec, Ježíš a Duch svatý jsou odlišní a společně vyčerpávají tři | Přijměte předchozí bod a můžeme vzít tyto tři jako skupinu. Jakmile jmenujeme dva lidi v tabulce, zbývající je fixní. |
| Tři osoby sdílejí jednu podstatu. | Společný záznam o zjeveních sám o sobě nemůže vysvětlit "esenci". Ještě musíme odvodit tento krok. |
| Nevyhnutelnost a dokonalost této podstaty | Tyto také používají dřívější čtení nutnosti a dokonalosti. Jen nová operace je nechává otevřené. |

I když se A shoduje s otcem, B a C si mohou vyměnit místo a zachovat si celou tabulku. Interpretace výsledku páru jako původu osoby přidává význam, který v tabulce chybí.

## 47

**Který sloupec porovnáváme pro položku 17?**

"Pán vstal třetího dne" je zpověď s předmětem, událostí a časem. Pro přesné srovnání vezměte jen jeden sloupek ze starého modelu, záznam o tom, zda ta samá osoba byla živá podle své lidské povahy.

**Co již předchozí model vyžadoval?**

V předchozím vyprávění je osoba mrtvá v den smrti. Jestliže je naživu v kterémkoli pozdějším dni, je ta osoba naživu i následující den. Použijte toto pravidlo opakovaně, abyste dosáhli každého dalšího dne. Toto pravidlo kontinuity bylo již v dřívějším modelu.

V tomto čtení položka 17 umístí první návrat dva sloty po dni smrti. Kniha II zkontrolovala, že údaje z dne smrti jsou: "Ne, ne, ano, ano"...

| Čas v novém projektu | Způsobilost v rámci předchozího projektu | Čtení pro srovnání |
| --- | --- | --- |
| Nulový slot | Počáteční záznam před dnem úmrtí | Nový projekt také vyžaduje počáteční souhlas |
| Sloty jedna a dvě | Den smrti a další den | Ne, ne |
| Od slotu 3 a dále | Dva dny po dni úmrtí a později | Vždy ano. |

Do polohy nula přidejte ano. Způsobení kalendáře, který splňuje předchozí bod 17, je pak ekvivalentní plnému vzoru této knihy dvou dnů ne, následovaných ano navždy.

<code dir="ltr">Tento kalendář je vzorem ⇔. První ano a denně odpovídající kalendář, který splňuje předchozí bod.</code>

Dřívější model má také příklad, ve kterém platí všech 31 položek. Jeho odpovídající sloupce se také shoduje s každým sloupcem. Porovnání se týká pouze jednoho sloupce a neposkytuje nám žádné odvození dalších třiceti položek z tohoto sloupce.

## 48

**Stanovení počtu osob, jejich totožnosti a kalendáře společně**

Co když dáme dohromady co nejvíce starší struktury, jak jen to půjde? To by nás donutilo k jednomu závěru? Dejte tomuto přístupu férovou šanci tím, že mu poskytnete mnoho příznivých podmínek.

Vezměte jakoukoli skupinu, která splňuje požadavky na páření. Uveďte dva členy A a B. Teď máme tři lidi. Zapojte A s první osobou ze starého modelu. Každý se řídí stejným reverzibilním pravidlem pro čas a stejným testem pro život. Ustálte čtení všech během druhého dne.

**Zanech jen jeden skrytý rozdíl**

Změňte pouze počáteční přepínač B mezi oběma případy. Rozdíl v tomto přepínači se poprvé objeví ve záznamu třetího dne.

V případě, že pozdější odhady B mohou být pravdivé, existuje model, který splňuje všech 31 předchozích položek s jedinečnou shodou na první totožnosti a sloupci kalendáře. Změňte výchozí stav a nikdo se nikdy nevrátí k životu. Ať už lidi pojmenujeme jakkoli, žádný odpovídající kalendář nesplňuje bod 17.

Dokonce i při stejné operaci tří lidí, sdílené totožnosti, pevného pravidla a testu a stejných pozorování, je možné, že třetí den bude mít více než jeden výsledek.

<code dir="ltr">Jedna strana odpovídá staršímu modelu. Na druhé straně žádná volba jmen nemůže dokončit zápas.</code>

Tyto příklady zpochybňují pouze tvrzení, že uvedená místa nutí k tomuto závěru. Pokud nezávislé důkazy identifikují počáteční rozdíl nebo vylučují pokračování, musíme znovu uvažovat s těmito důkazy.

## 49

**Vylučuje to Krista?**

Pokud argument nemůže prokázat, že se něco stalo, ten samý argument nám nemůže říct, že se to nikdy nestalo.

**Návrat k nejmenšímu výchozímu bodu**

Vše, co na začátku připustíme, je, že něco existuje. Svět s jedním bodem se kvalifikuje. I když přidáme denní krok, jediný možný úplný stav je každý den stejný. S pevnou zkouškou, tento svět nám ani nemůže dát živý nejprve a mrtvý později.

Pokud připustíme světy s mnoha předměty a časem, máme dvě pokračování na straně 48. Obě mají objekty a splňují i mnoho silnějších podmínek. Tyto protinápadky ukazují, že existence něčeho samotného nemůže vyřešit tento sloupek historického kalendáře.

**Které závěry jsme vyloučili?**

| Krok, který selhal | Proč to selhalo |
| --- | --- |
| Něco existuje, takže je tu nějaký Pán. | Chybí nám jasný důvod, abychom určitou osobu od předmětu identifikovali. |
| Mají stejné nezbytné vlastnosti, takže je tu jen jeden | Každý může mít stejný záznam. |
| Jsou tři, takže jsme identifikovali Otce, Syna a Ducha svatého. | Nevyložili jsme operaci jako podstatnou, ani jsme nevylučovali výměnu identity. |
| Žijeme několik dní, takže od teď budeme žít navždy. | Chybí nám nezávislý důvod, abychom vyloučili další přerušení. |

Matematiky mohou vzít v úvahu další důkazy. Pokud se důkaz týká toho, co někdo řekl, koho viděl nebo zda jsou záznamy nezávislé, musíme říct, jak jsme je získali a zkontrolovali. Ty věci necháme otevřené do té doby.

## 50

**Jak daleko nás ty tři knihy zavedly?**

Nejpoužitelnější změnou bylo vytvořit tři samostatné otázky, které můžeme otestovat. Je něco možné? Musí to platit v každém případě? Identifikovali jsme konkrétní osobu?

| Fáze | Co jsme zkontrolovali | Jak číst počet |
| --- | --- | --- |
| První kniha | Sdílení vody, svědectví, argumenty z Písma a společného čtení. 31 vybraných závěrů může být shodných v jednom starším modelu. | 1 421 jmenovaných výsledků, včetně 265 argumentů z Písma. |
| Kniha II | Začněte znovu s neprázdnou doménou. Co můžeme zjistit bez jmen? Jak přidáme čas a identitu odděleně? | 317 výsledků v nezávislém projektu a 20 srovnání mezi knihami. |
| Kniha III | Získání objektů ze všech matematických operací. Zkoumat, kdo může mít všechny vlastnosti, co vyžaduje tři lidi, omezené pozorování a jak se shodují identity. | 314 výsledků v nezávislém projektu a 26 srovnání mezi knihami. |

**Proč se bránit tomu, aby se všechny čísla shromažďovaly jako měřítko úspěchu?**

Některé důkazy zkoumají opačné směry stejného tvrzení. Někteří uvádějí protipříklady. Jiní si jen ověřují výpočet dat. Opětovné použití starší věty v novém srovnání nám nedává žádný druhý kus nezávislého historického důkazu.

Pokud se ptáme na úplnou doktrínu odvozenou jen z existence alespoň jedné věci, aniž bychom předpokládali žádnou křesťanskou doktrínu, nový počet i kumulativní počet zůstávají nulové.

<code dir="ltr">Kniha III pojednává o 340 výsledcích. Kompletní doktríny odvozené z existence něčeho samotného · 0.</code>

Chcete-li zkontrolovat konkrétní změnu, otevřete soubor průběhu výzkumu v hlavní složce. Čísla od strany 6 a dále následují tento záznam. V položkách 18 a 19 je uveden konkrétní příklad poruchy a její opravy.

## 51

**Co přesně Lean 4 prověřilo?**

Aby staré soubory nepodporovaly nový argument, nejdřív jsme sestavili třetí svazek v prázdném adresáři. Teprve pak jsme vytvořili samostatné prostředí pro první dva svazky a sestavili soubor, který je porovnává.

**Tři kontroly s různými úkoly**

- Zopakujte důkazy. Jádro Lean 4.14.0 přehrálo 616 bezpečných deklarací v samostatném projektu a 32 v porovnání mezi knihami. Ani jedna část nepřidala logické axiomy. Prohlášení obsahují definice a podpůrné výsledky, takže jich je více než ručně psaných věta.

- Zkouška, zda jsou chyby zachytěny. Poskytli jsme 18 záměrně nesprávných rozhodnutí, včetně posunu dat o jedno místo. Všechny byly odmítnuty. Jejich opravené verze byly všechny schváleny.

- Vypočítejte příklady nezávisle. Další program seznamoval malé stoly jeden po druhém. Sledoval stavy až do prvního opakování, než se rozhodl o pozdějších čteních a také zkontroloval 900 konstrukcí různých délek.

| Co jsme uvedli | Rozsah pokrytí | Počítání |
| --- | --- | --- |
| Neprázdné sady možných situací | Jeden až čtyři objekty, s někým v každé scéně | 32,902 |
| Tabulky, kde výměna vstupů zachovává výsledek | Jeden až čtyři objekty, které jsou nejprve uvedeny a poté testovány pro přejmenování | 1,049,314 |
| Kombinace kroků, výchozích bodů a odčítání | Jeden až pět států, s 3 413 pravidly pro podniknutí kroku | 517,066 |

Nevydali jsme žádné logické axiomy a stále se spoléháme na logické základy Lean. Kontrolní seznam ukazuje standardní závislosti, jako je propoziční extensionalita, klasická volba a typy kvocientů. Musíme se sami rozhodnout, který kalendář odpovídá skutečné historii.

V tištěné podobě je každá stránka v dolní části uvedená s příbuznými věty. V elektronické knize vyberte název pro její vysvětlení. Offline čtečka také uvádí původní podmínky, důkaz a řádek ve zdrojovém souboru.

## 52

**Kterou otázku bychom měli následně prozkoumat?**

Kdyby se to opravdu stalo, jaké pozorování by se lišilo od toho, co bychom viděli, kdyby se to nikdy nestalo? Tato otázka nás přibližuje k poslednímu kroku, než abychom přidali více ideálních vlastností k našim předpokladům.

**Změňte tři mezery na otázky, které můžeme vyřešit důkazy.**

Kdo je ta osoba? Jakmile poznáme první, ostatní dva si mohou vyměnit místa. Jaká informace by se stala falešnou, kdyby to udělali? Cokoliv zůstane stejné, nemůže identifikovat druhou osobu. Příště bychom mohli začít s tabulkou nezávisle ověřitelných vodítek k totožnosti.

Co dělá někoho stejným člověkem? Dvě identické odpovědi mohou pocházet od jedné osoby nebo od někoho, kdo odpovídá za ně. Oddělené tělo, paměť, identita a svědectví, abychom viděli, jakou kontinuitu jsme ukázali. Předchozí kniha uváděla proti-příklad zahrnující náhražku.

Proč by život už nikdy nebyl přerušen? Tato kniha dává dostatečně silnou hranici počtu států. Pokud nemáme důvod si myslet, že se to realita setkává, hledáme jiný zákon, který vylučuje další přerušení. Pak zkontrolujte, zda se tento zákon jednoduše opakuje: "Nikdy nezemře znovu".

**Příště se držte stejného standardu.**

Pokaždé, když zkusíme nový stav, napište, odkud to přišlo. Tak si vytvořte dva případy, co nejvíce se podobají. Pokud dodrží podmínku a vyjdou s opačnými závěry, uložíme proti-příklad. Pokud to vyloučíme, zkontrolujte, že je ještě alespoň jeden případ možný.

Vzetí víry vážně začíná tím, že uděláme tento krok správně. Co vyplývá z našich předpokladů? Kde potřebujeme důvěřovat svědkovi? Co zůstává neznámé?

<code dir="ltr">Tento kolo končí podmínkami o strukturě a důkazech. Identifikace skutečné osoby stále potřebuje nezávislé důvody.</code>

Na další stránce začíná index v jednoduchém jazyce. Jestli jste přišli kvůli hádce, můžete tu zavřít knihu.

## 53

**Co nám každý důkaz říká?**

Každá věta má jedno-věta vysvětlení v čínštině. Pro ověření jednoho z nich se podívejte pod jeho téma. Když si vyberete anglické jméno v dolní části stránky, dostanete se přímo k jeho vysvětlení.

- [Všechno necháme nezměněné a všechno resetujeme. · 54](book-3-2.md#54)

- [Jak číst operační tabulku · 55](book-3-2.md#55)

- [Rekonstruovat svět spolu s každou akcí · 56](book-3-2.md#56)

- [Může vztah ukazovat jedním směrem? · 57](book-3-2.md#57)

- [Jen přejmenování a libovolné transformace · 58](book-3-2.md#58)

- [Mít všechny vlastnosti, které nelze vyhnout · 59](book-3-2.md#59)

- [Konečný seznam a nekonečný práh · 60](book-3-2.md#60)

- [Vidět stejnou barvu a rozpoznat stejnou osobu · 61](book-3-2.md#61)

- [Podmínka, že nikdy nebude chybět · 62](book-3-2.md#62)

- [Náklady na testování společné závislosti · 63](book-3-2.md#63)

- [Proč dva vstupy naznačují třetí osobu? · 64](book-3-2.md#64)

- [Od tří lidí k jedné operaci · 65](book-3-2.md#65)

- [Co když můžeme vrátit seznam? · 66](book-3-2.md#66)

- [Můžeme dát jména těch tří lidí? · 67](book-3-2.md#67)

- [Starat se o sebe a starat se o všechny · 68](book-3-2.md#68)

- [Jakýkoli počet lidí, kteří zve · 69](book-3-2.md#69)

- [Kombinace odpovědí všech · 70](book-3-2.md#70)

- [Hledání jedné osoby v odpovědi · 71](book-3-2.md#71)

- [Transkripce a interní číslování · 72](book-3-2.md#72)

- [Zaznamenává každou akci. · 73](book-3-2.md#73)

- [Jakýkoliv počet dní v pevném tempu · 74](book-3-2.md#74)

- [Čas postupuje krok za krokem · 75](book-3-2.md#75)

- [Znovu se objevují a znovu mizí · 76](book-3-2.md#76)

- [Stav posledního dne přerušení · 77](book-3-2.md#77)

- [Počítání úplných stavů · 78](book-3-2.md#78)

- [Co nám může o budoucnosti říct omezený vzorek? · 79](book-3-2.md#79)

- [Otáčecí číselník a počítadlo, které se zastavuje · 80](book-3-2.md#80)

- [Vylučování nemožných vzorků · 81](book-3-3.md#81)

- [Hodiny s celým číslem, které můžeme spustit pozpátku. · 82](book-3-3.md#82)

- [Schované informace na začátku · 83](book-3-3.md#83)

- [Dolní hranice obou cest kombinovaných · 84](book-3-3.md#84)

- [Může ten samý stroj pojmout dvě budoucnosti? · 85](book-3-3.md#85)

- [Když ještě nevidíme jediné zotavení · 86](book-3-3.md#86)

- [Každé čtení od teď · 87](book-3-3.md#87)

- [Jak můžeme odstranit neshody, které nejsou vidět? · 88](book-3-3.md#88)

- [Jaké nápovědy o totožnosti nám může kalendář dát? · 89](book-3-3.md#89)

- [Původní operace v předchozím svazku a položce 8 · 90](book-3-3.md#90)

- [Denní hodnoty v položce 17 · 91](book-3-3.md#91)

- [Porovnání identity a kalendáře · 92](book-3-3.md#92)

Každý referenční údaj shrnuje bod důkazu v jedné větě. Někdy to musíš přečíst s podmínkami na vrcholu stránky. Pro úplné prostory a zdrojový kód otevřete část pro ověřování offline čtečky. Číslo vedle názvu souboru je řádek ve zdrojovém kódu.

## 54

**Všechno necháme nezměněné a všechno resetujeme.**

Dovolte každé matematické funkci z množiny k sobě. První tři výsledky vysvětlují obousměrné shodování. Pak se ptáme, které operace můžeme rozpoznat jen podle toho, jak se kombinují v pořadí.

Iso.injective Change.lean 31

Přejmenování, které můžeme zrušit v obou směrech, nikdy nedává odlišným objektům stejné jméno.

Iso.onto Change.lean 35

Každé nové jméno má staré jméno, které se k němu hodí. Žádné jméno nezůstane bez vlastníka.

Iso.same Change.lean 39

Pokud se dvě reverzibilní shody shodnou v každém bodě vpřed, musí souhlasit i s tím, že jdou zpět.

Change.identity\_only Change.lean 61

Přesně jedna operace ponechává výsledek nezměněný, když je umístěn před nebo po jakékoli operaci.

Change.center Change.lean 65

Ze všech funkcí od množiny k sobě samé, jen identita může vyměňovat místa s každou operací v sekvenci.

Change.erases Change.lean 73

Posílání každého vstupu na stejné místo vymaže efekt všeho, co bylo provedeno v předchozím kroku.

Change.represented Change.lean 75

Pro operaci, která vymaže předchozí krok, jeden vstup nám říká každý výstup.

Change.reset\_inj Change.lean 78

Poslat všechno na jedno místo a poslat všechno na jiné místo, to jsou dvě různé operace.

## 55

**Jak číst operační tabulku**

Použití jedné operace za druhou se nazývá kompozice. Zde musíme rozlišit prázdný svět od světa obsahujícího alespoň jeden objekt.

Change.points Change.lean 80

Dokud existuje objekt, každá operace, která zcela vymaže předchozí krok, odpovídá jedinečnému cíli.

Change.composition Change.lean 88

Pošlete všechno na A, pak provedete operaci. Místem určení je místo, kam tato operace posílá A.

Change.determined Change.lean 90

Pokud se dvě operace shodnou po každém resetu, jsou to stejná operace.

Change.closed Change.lean 99

V neprázdném světě resety tvoří neprázdnou skupinu operací. Umístění jakékoli operace před nebo po resetu stále dává reset.

Change.least Change.lean 105

Každá neprázdná sada operací, která zůstane uzavřená při sčítání jakékoli operace před nebo po jejích členích, obsahuje všechny resety.

Change.exceptional Change.lean 112

V prázdném světě i operace totožnosti vymaže každý předchozí krok, a přesto nemůžeme najít cíl.

Change.collision Change.lean 117

Prázdný svět a svět s jedním objektem mají shodné tabulky operací, ale jejich objekty nemohou být spárovány jeden s druhým.

## 56

**Rekonstruovat svět spolu s každou akcí**

Obě tabulky musí odpovídat položce za položkou a zachovat složení. Jedinečnost se týká konkrétní dané shody mezi tabulkami.

Recover.reverse Recover.lean 15

Pokud doprovodné operace dopředu zachovávají kompozici, doprovodné operaci zpětně ji také zachovává.

Recover.carries Recover.lean 22

Operace, která vymaže jakýkoli předchozí krok v jedné tabulce, zachovává tuto schopnost v odpovídající tabulce.

Recover.transports Recover.lean 30

Přeložit reset do jiné tabulky a zkusit jakýkoliv vstup pro přečtení jeho nového cíle.

Recover.decoder\_left Recover.lean 34

Přeložit cíl resetu do jiné tabulky a zpět. Získáme původní objekt.

Recover.acts Recover.lean 44

Soulad, který získáme z resetů, dokonce souhlasí s tím, co každá operace udělá s každým objektem.

Recover.unique Recover.lean 50

Pokud dva způsoby páření objektů vysvětlují stejnou shodu mezi tabulkami operací, musí se oba páření shodovat.

Recover.reconstruction Recover.lean 59

Když jsou obě strany neprázdné, každá kombinace operací, která zachovává kompozici, pochází z přesně jedné kombinace objektů.

Recover.lifting Recover.lean 70

Po párování objektů přeložíme zpět na staré jméno, provede operaci a přeložíme dopředu. To dává odpovídající tabulku operací.

Recover.forced Recover.lean 78

Jakmile shodneme, jak každá operace působí na každý objekt, přeložení mezi tabulkami je opraveno.

Recover. exact\_correspondence Recover.lean 86

Pro dva neprázdné světy je daný překlad operací zachovává složení přesně, když pochází z jedinečné přejmenování objektů.

## 57

**Může vztah ukazovat jedním směrem?**

Požadovat, aby vztah zůstal nezměněn při každé přejmenování jedné na jednu. Tady nemáme žádný pevný výchozí bod, který musí zůstat na svém místě.

Symmetry.swap Symmetry.lean 8

Vyberte si libovolné dva objekty. Můžeme vyměnit jen jejich jména a nechat všechny ostatní jména na místě.

Symmetry.pair Symmetry.lean 23

Vezměte libovolné dva páry, z nichž každý obsahuje odlišné předměty. Můžeme současně porovnat první s prvním a druhý s druhým.

Symmetry.equal\_cases Symmetry.lean 40

Vztah nezměněný přejmenováním dává stejnou odpověď, kdykoli porovnáme objekt sám se sebou.

Symmetry.distinct\_cases Symmetry.lean 45

Pod stejným pravidlem, kdykoli se dva konce liší, dostaneme stejnou odpověď, ať už si vybereme kterýkoliv pár.

Symmetry.classification Symmetry.lean 50

Binární vztah nezměněný přejmenováním má přesně čtyři možné formy. Může se použít pro žádné páry, pro stejné páry, pro odlišné páry nebo pro všechny páry.

Symmetry.mirror Symmetry.lean 80

Pro binární vztah nezávislý na jménech, obrácení pořadí dvou objektů zachovává pravdu vztahu.

Symmetry.no\_strict Symmetry.lean 84

Předpokládejme, že vztah nemůže nikdy držet obráceně, když se drží vpřed. Pokud ho každá přejmenování zachová, nikde to nebude držet.

Symmetry.no\_favorite Symmetry.lean 88

Objekt zůstává na svém místě při každé přejmenování přesně tehdy, když se každý objekt rovná.

## 58

**Jen přejmenování a libovolné transformace**

První čtyři výsledky se týkají přejmenování v rámci jednoho světa. Další čtyři také vyžadují souhlas, když děláme seznamy a seskupujeme lidi v jakémkoli pořadí, dokonce i mezi skupinami různé velikosti.

Intrinsic.table\_bound Intrinsic.lean 15

I když můžeme konzultovat celou tabulku operací, zbývají pouze čtyři druhy vztahu mezi resetovacími destinacemi, když jména na tabulce nemají žádnou přednost.

Intrinsic.choices Intrinsic.lean 25

Funkce ze sady na sebe, která respektuje každé přejmenování, buď nechává všechno na svém místě, nebo pošle každý objekt na jeho jedinečný druhý.

Intrinsic.two\_only Intrinsic.lean 47

Pokud má každý objekt přesně jeden cíl odlišný od sebe, pak z jakéhokoli bodu celá sada se skládá z tohoto bodu a jeho partnera.

Intrinsic.flip\_example Intrinsic.lean 54

Změna pravdy a nepravdy se stává při každé přejmenování, ale nemusí se stává při každé funkci ze sady na sebe.

Pick.impartial Pick.lean 13

Také umožněte jakékoliv přeskupení vstupních pozic a jediné seznamy, které zbývají, jsou prázdný seznam, všichni jmenovaní nebo všichni ve skupině.

Pick.projection Pick.lean 34

V každé neprázdné skupině je výběr přesně jedné osoby způsobem, který respektuje každou fúzi, ekvivalentní kopírování určité pevné pozice.

Pick.no\_slot Pick.lean 60

Pokud musí být výsledek jedinečný, všechny pozice stejné a pravidlo slučitelné se sloučením, může existovat pouze jedna vstupní pozice.

Pick.unpointed Pick.lean 67

Bez vstupních pozic vůbec, žádný takový způsob výběru jedné osoby nefunguje pro všechny neprázdné skupiny.

## 59

**Mít všechny vlastnosti, které nelze vyhnout**

"Nevyhnutelné" znamená pouze, že v každé scéně něco má tu vlastnost. Můžeme otestovat každý majetek, i ten, který vylučuje konkrétního kandidáta.

Bearer.excludes Bearer.lean 23

S někým v každé scéně, "vždycky najdeme někoho jiného" selže přesně, když je scéna s touto osobou sama.

Bearer.characterization Bearer.lean 36

Objekt má všechny vlastnosti, které má někdo v každé scéně, pokud a pouze pokud existuje scéna, kde je přítomen sám.

Bearer.fixed\_iff Bearer.lean 43

Být vždy přítomen a mít všechny nevyhnutelné vlastnosti vyžaduje, aby se osoba objevila v každé scéně a objevila se sama alespoň v jedné.

Bearer.one Bearer.lean 47

Jakmile je někdo vždy přítomen a má všechny nevyhnutelné vlastnosti, každá další osoba, která je vždy přítomen, musí být tou samou osobou.

Bearer.unique Bearer.lean 51

Mít přesně takovou osobu je ekvivalentem někoho, kdo nikdy není pryč a může se objevit sám v scéně.

Bearer.interchange Bearer.lean 59

Můžeme kombinovat jakoukoli sbírku nevyhnutelných vlastností v každé scéně přesně tehdy, když každá scéna obsahuje někoho, kdo se může objevit sám.

Bearer.conjunction Bearer.lean 69

Pokud můžeme kombinovat libovolný počet nevyhnutelných vlastností najednou, můžeme určitě kombinovat libovolné dvě.

Bearer.uniform Bearer.lean 74

Mít jednoho jedinečného konstantního nositele je ekvivalentem mít objekt, jehož vlastnosti jsou přesně nevyhnutelné vlastnosti.

## 60

**Konečný seznam a nekonečný práh**

Scéna může mít mnoho objektů. Otázkou je, zda jeden objekt v každé scéně může splnit celý seznam najednou.

Conjunction.finite\_list Conjunction.lean 10

Pokud je každá scéna neprázdná a můžeme kombinovat jakékoliv dvě nevyhnutelné vlastnosti, můžeme také kombinovat jakýkoliv konečný seznam.

Conjunction.finite\_scene Conjunction.lean 29

V scéně s konečným počtem kandidátů, schopnost kombinovat vlastnosti v párech nám umožňuje najít jednoho kandidáta, který má všechny vlastnosti najednou.

Conjunction. finite\_equivalence Conjunction.lean 53

Pokud má každá scéna konečný, neprázdný obsazení, kombinace jakýchkoli dvou vlastností je ekvivalentní kombinaci jakéhokoli počtu z nich.

Conjunction.filled Conjunction.lean 67

Proti-příklad umožňuje pouze scény obsahující libovolně velké přirozené čísla. Každá taková scéna je skutečně neprázdná.

Conjunction.eventually Conjunction.lean 72

V tomto příkladu vlastnost patří někomu v každé scéně přesně tehdy, když ji má každé číslo za určitým práhem.

Conjunction.jointly Conjunction.lean 89

Můžeme vyřešit dva prahové hodnoty společně, takže jakékoliv dvě takové vlastnosti mohou být splněny najednou.

Conjunction.none\_all Conjunction.lean 95

Pro každé číslo kandidátů je prah, který nedosahuje, že někdo vždy projde.

Conjunction.finite\_only Conjunction.lean 101

Pravidlo pro kombinaci dvou vlastností může platit i když kombinace všech vlastností selže.

## 61

**Vidět stejnou barvu a rozpoznat stejnou osobu**

Pokud jsou otázky závislé pouze na barvě odznaku, každý přítomný může číst jen jeden druh. Později na této stránce dovolíme všechny neprázdné seznamy.

Resolution.image Resolution.lean 14

Jelikož je vidět pouze jedno čtení, otázka o tomto čtení má stejný výsledek jako otázka předmětu, který čtení vytvořil.

Resolution.class\_only Resolution.lean 24

Mít všechny viditelné nevyhnutelné vlastnosti je ekvivalentem toho, že existuje scéna, kde všichni přítomní dávají stejné čtení jako tento objekt.

Resolution.recovers Resolution.lean 39

Pokud údaje oddělují dva jednotlivce, jsou testy založené na těchto údajích stejně účinné jako přímé testy jednotlivců.

Resolution.blurred Resolution.lean 49

Dva lidé se vždy objeví spolu s odznaky stejné barvy. Oba jsou způsobilé podle barvy, ale ani jeden z nich nemá všechny nevyhnutelné vlastnosti jednotlivců.

Resolution.bare Resolution.lean 64

Povolte každý neprázdný seznam. Někdo na každém seznamu, který má majetek, znamená, že ho má každý.

Resolution.everybody Resolution.lean 74

Když jsou povoleny všechny neprázdné seznamy, každý objekt má všechny nevyhnutelné vlastnosti.

Resolution. unavoidable\_person Resolution.lean 76

Když jsou povoleny všechny neprázdné seznamy, někdo nikdy nepřijde přesně tehdy, když není nikdo jiný.

Resolution.no\_name Resolution.lean 85

Pokud je k ověření alespoň jedna scéna, nemění se vlastnost každé přejmenování, kterou má někdo v každé scéně, musí patřit všem.

## 62

**Podmínka, že nikdy nebude chybět**

Zde A závisí na B znamená pouze, že B je přítomen, kdykoli je A. Když se soubor vystoupení přísně rozšiřuje, nová osoba se objeví alespoň v jedné další scéně.

Support.chain Support.lean 19

Pokud A nemůže existovat bez B a B nemůže existovat bez C, pak A nemůže existovat bez C.

Support.profiles Support.lean 22

Dva lidé se navzájem spoléhají na to, jak se budou objevovat, přesně v okamžiku, kdy se jejich záznamy shodnou, scénu za scénou.

Support.ground Support.lean 29

Když je někdo v každé scéně, lidé, na kterých všichni závisí, jsou přesně ti, kteří jsou v každé scéně.

Support.prevailing Support.lean 36

Pokud má každý pár společnou závislost, lidé, jejichž soubory vzhledů nelze rozšířit, jsou přesně ti, na kterých všichni závisí.

Support.climb\_from Support.lean 44

Pokud je možné soubor vzhledů každého objektu přísně zvětšit, můžeme začít u jakéhokoli objektu a vybudovat nekonečný stoupající řetězec.

Support.either Support.lean 50

Vzhledem k společné závislosti každého páru, buď někdo nikdy nezmešká scénu, nebo můžeme začít s vybraným objektem a navždy rozšířit sadu vzhledů.

Support.criterion Support.lean 62

Když máme kandidáta, žádné prázdné scény a nekonečné zvětšení, někdo je vždy přítomný přesně tehdy, když každý pár má společnou závislost.

Support.one\_profile Support.lean 73

Když je někdo vždy přítomen, existuje jen jeden vzor vzhledů, který sdílejí všichni tito lidé.

Support.individuals Support.lean 80

Když je někdo vždy přítomen, jedinečnost také vyžaduje, aby byli dva členové této skupiny identičtí.

Support.collapse Support.lean 89

Předpokládejme, že někdo nikdy nezmešká scénu. Jejich přítomnost zaručuje přítomnost všech přesně v okamžiku, kdy jsou všichni vždy přítomni.

## 63

**Náklady na testování společné závislosti**

První dva výsledky se ptají, které seznamy zachovávají všechny závislosti. Pak dáme proti-představy a vytvoříme model, kde libovolný počet lidí sdílí jeden záznam o zjeveních.

Scenes.generated Scenes.lean 13

Nové seznamy, které zachovávají každé pravidlo formy "je-li A přítomno, je B přítomno", jsou přesně ty, které jsou vytvořeny tím, že se vezmou společné členy sad scén a poté se kombinují výsledné skupiny.

Scenes.robust Scenes.lean 25

S někým v každé scéně, každý, kdo je vždy přítomen, se také objeví na každém novém neprázdném seznamu, který zachovává původní závislosti.

Scenes.unbounded Scenes.lean 34

V každé scéně se objeví čísla nad prahem. Každý pár má společnou závislost, ale soubory vzhledu se mohou rozrůstat navždy a nikdo není vždy přítomen.

Scenes.separated Scenes.lean 49

Ať se objeví dva lidé každý sám. Nekonečný růst je nemožný, ale není zde žádná společná závislost.

Scenes.common Scenes.lean 63

Vyberte si jakoukoliv skupinu lidí, která není prázdná, a udržte je přítomné. Přidejte jednoho příležitostného návštěvníka. Obě dodatečné podmínky stále platí.

Scenes.exact\_copies Scenes.lean 83

V těchto příkladech lidé, kteří jsou vždy přítomni, odpovídají vybrané skupině jeden na jednoho, ať už je tato skupina jakákoli.

## 64

**Proč dva vstupy naznačují třetí osobu?**

Pokaždé vraťte jednu osobu ze stejné skupiny. Výměna vstupů zachovává odpověď a přejmenování každého jednoho přejmenuje odpověď odpovídajícím způsobem. Operace nikoho nevylučuje předem.

Pairing.neither Pairing.lean 22

Pokud pořadí a jména nedávají podle pravidla žádnou výhodu, výměna dvou odlišných vstupů ukazuje, že žádný z těchto vstupů nemůže být odpovědí.

Pairing.no\_fourth Pairing.lean 34

Pokud je odpověď mimo tyto dva vstupy, každý kandidát mimo ně musí být stejný jako odpověď.

Pairing.trio Pairing.lean 41

Dva odlišné vstupy spolu s výstupem již uvádějí celou skupinu, která splňuje pravidla.

Pairing.size Pairing.lean 50

Vzhledem k tomu, že jsou dva odlišné objekty a operace, která respektuje výměnu a přejmenování tímto způsobem, jsou přesně tři objekty.

Pairing.diagonal Pairing.lean 54

Dvakrát zadáte stejný objekt a jediným možným výsledkem je tento objekt sám.

Pairing.value Pairing.lean 61

Pro stejné vstupy se vrátí vstup. Pro odlišné vstupy vrátěte jednu zbývající osobu.

Pairing.determined Pairing.lean 66

Na stejné skupině může maximálně jedna operace s jednou hodnotou splnit obě požadavky.

Pairing.recovers Pairing.lean 74

Spojte jeden vstup s první odpovědí a získáme další původní vstup.

Pairing.nonassoc Pairing.lean 81

U více než jedné osoby může změna závorek v sekvenci operací změnit odpověď tím, že změníme, který pár použijeme jako první.

Pairing.no\_anchor Pairing.lean 89

I když se musí změna jména zachovat kompletní tabulku operací, můžeme přestěhovat každou osobu, kterou jmenujeme předem.

## 65

**Od tří lidí k jedné operaci**

Teď to posunout pozpátku. S více než jedním člověkem, vyžadování existence této operace je logicky ekvivalentní potřebě tří lidí.

Cardinal.transport Cardinal.lean 9

Pokud tři odlišní lidé tvoří celou skupinu, stále to dělají po každé přejmenování jedné na jednu.

Cardinal.any\_pair Cardinal.lean 19

Když je skupina přesně tří, vyberte si libovolné dva odlišné lidi. Třetí můžeme vždy dodat.

Cardinal.answer Cardinal.lean 25

S třemi lidmi má pravidlo "vrátit vstup, pokud se dva shodnou, jinak vrátit zbývající osobu" vždy jedinečnou odpověď.

Cardinal.construct Cardinal.lean 38

Skupina přesně tří vždy připouští jedinečnou operaci, která ignoruje pořadí a nedává přednost jménům.

Cardinal.exact\_three Cardinal.lean 59

Pokud je více než jedna osoba, existence takové operace je ekvivalentní tomu, že jsou přesně tři.

Cardinal.unrestricted Cardinal.lean 62

Zahrnujte i prázdnou skupinu. Jedinečná operace tohoto druhu existuje přesně tehdy, když je nejvýše jeden člen nebo přesně tři.

Cardinal.few\_names Cardinal.lean 74

Použijte blank, no a yes k vytvoření příkladu s přesně třemi možnostmi.

Cardinal.not\_two Cardinal.lean 78

Žádná operace s jednou hodnotou na skupině dvou členů nesplňuje obě požadavky.

Cardinal.independent Cardinal.lean 85

S dvěma lidmi můžeme splnit oba požadavky odděleně, ale žádná operace nesplňuje oba.

Cardinal.actual\_model Cardinal.lean 89

Konkrétní model má společné závislosti, žádný nekonečný růst, tři lidé jsou vždy přítomni a unikátní operace tohoto druhu.

Cardinal.single\_profile Cardinal.lean 100

Pokud je vždy přítomno více než jedno tělo a operace existuje, máme jeden vzor vzhledů, který sdílejí tři osoby. Lidé zůstávají odlišní.

## 66

**Co když můžeme vrátit seznam?**

Seznam může obsahovat několik osob. Udržet požadavky na libovolnou přejmenování a výměnu dvou vstupů. Na konci budeme potřebovat opět jedinou volbu.

Options.inclusive Options.lean 14

Pokud můžeme jako odpověď uvést oba vstupy, nemůžeme dávat přednost jménům ani pořadí ve skupině jakékoli velikosti.

Options.inputs Options.lean 19

Pro daný pár musí seznam, který respektuje swapy a přejmenování, obsahovat oba vstupy nebo ani jeden.

Options.outsiders Options.lean 25

Pro stejný vstupní pár musí seznam zahrnovat všechny ostatní osoby nebo žádnou z nich.

Options.four Options.lean 31

Každý pár tedy umožňuje pouze čtyři formy seznamu, nikdo, dva vstupy, všichni ostatní nebo všichni.

Options.single Options.lean 57

Pokud je v seznamu pro každý vstupní pár přesně jedna osoba, můžeme získat jednodílnou operaci, která splňuje obě pravidla.

Options.no\_input\_only Options.lean 66

Při více než jedné osobě operace nemůže vždy vybrat svou odpověď ze dvou vstupů.

Options.no\_enlarging Options.lean 71

Pokud je již několik lidí a tato operace s jednou volbou je možná, přidání jednoho nového objektu znemožňuje stejné požadavky.

## 67

**Můžeme dát jména těch tří lidí?**

Vědět, kdo plní každou z těchto dvou rolí, znamená víc než jen předem určit, kdo je první. Operace na párech nemůže sama o sobě poskytnout druhou identitu.

Names.labels Names.lean 13

Můžeme porovnat seznam tří lidí jeden na jednoho třemi odlišnými symboly.

Names.match\_three Names.lean 35

Je-li na každé straně kompletní seznam tří položek, je jen jeden způsob, jak je spojit v pořadí.

Names.two\_anchors Names.lean 45

Jakmile jsou shodná dvě odlišná jména v každé ze dvou skupin po třech, třetí jméno a celá shodná tabulka jsou pevně stanoveny.

Names.one\_anchor Names.lean 59

Pokud shodneme jen první jméno, máme dva různé způsoby, jak shodnout ostatní.

Names.operation\_natural Names.lean 67

Každé párování jedné skupiny s jedním členem mezi skupinami, které splňují pravidla, automaticky zachovává funkci.

Names.order\_matters Names.lean 75

I když se operace musí zachovat, fixace první osoby zanechává dvě páry, které se neshodnou ohledně druhé.

## 68

**Starat se o sebe a starat se o všechny**

Náš dodatečný stav vyžaduje stejný výsledek, ať už seskupujeme lidi před vytvořením seznamu nebo nejdříve vytvoříme seznam a pak skupiny spojíme. Dostali jsme se na seznam, což je jeden příklad vztahu.

Scope.renames Scope.lean 20

Pokud je tvorba seznamů v souladu se všemi způsoby sloučení skupin, zachovává se pravidlo i jednoduchá změna jmen.

Scope.test Scope.lean 25

Dejte osobu, o které se jedná, do jedné skupiny a všechny ostatní do jiné. Toto testování členství v seznamu používá pouze dvě skupiny.

Scope.other Scope.lean 38

Pokud se osoba, která je v úvahu, liší od osoby, která seznam sestavuje, každá skupina vydá stejný úsudek jako jeden test dvou osob.

Scope.two\_to\_one Scope.lean 43

Pokud je možné vybrat další osobu, sloučení této osoby s osobou, která sestavila seznam, musí do seznamu zařadit její vlastní skupinu.

Scope.self Scope.lean 54

Příklad dvou lidí nám říká, zda někdo zahrne sebe. Dokonce i skupina jedné osoby se řídí stejným rozsudkem.

Scope.universal Scope.lean 70

Pokud se seznamy po sloučení vždy shodnou, vybrat někoho jiného, i když jen jednou, nutí pravidlo vybrat všechny ve všech skupinách.

Scope.classification Scope.lean 78

Přesně tři druhy pravidel fungují při každé fúzi. Vyber si nikoho, vyber si jen sebe nebo vyber si všechny.

Scope.selfish Scope.lean 100

Když někdo uvede jen sebe, projde každým skupinovým testem a stále někoho vynechá ve skupině dvou.

Scope.others\_fail Scope.lean 104

Seznamování pouze jiných lidí nedává přednost jménům, ale sloučení jmen může změnit, které skupiny jsou vybrány.

## 69

**Jakýkoli počet lidí, kteří zve**

Může existovat nekonečně mnoho vstupních pozic nebo žádná. Jedna osoba může obsáhnout několik. I když se počet osob změní, seznamy se musí shodovat před a po seskupení.

Lists.unnamed Lists.lean 20

Vezměte dva objekty, které nemají vkládané jména. Když je vybrána jedna, tak je vybrána i druhá.

Lists.extra\_copies Lists.lean 29

Při zkoušce s samostatným označením na každé poloze, je-li vybrán jeden dodatečný předmět, bude vybrán libovolný počet dodatečných předmětů.

Lists.generic Lists.lean 40

Pro kontrolu, která vstupní pozice je kopírována, jedna neznámá osoba pro srovnání funguje stejně dobře jako jakékoliv číslo.

Lists.formula Lists.lean 58

Můžeme sestavit seznam ze dvou faktů. Máme zahrnout nejmenovanou osobu? Které vstupní pozice kopírujeme?

Lists.classification Lists.lean 78

Způsob, jak seznamovat lidi, který funguje s každou skupinou, buď vždy vybere všechny, nebo kopíruje pouze pevnou sadu pozic.

Lists.no\_accidental\_extra Lists.lean 96

Pravidlo vybírá někoho, koho nikdy nepojmenoval alespoň v jednom případě, přesně když vždy vybírá každého.

Lists.unique\_positions Lists.lean 107

Pokud pravidlo vždy kopíruje pevnou sadu vstupních pozic, můžeme tuto sadu identifikovat jedinečně.

## 70

**Kombinace odpovědí všech**

Opakování zprávy stejného druhu ponechává rozhodnutí beze změny. Hlasování pro "ano" nebo "ne" musí rovněž respektovat jednomyslnou dohodu v neprázdné skupině.

Judgment.range\_test Judgment.lean 13

Rozhodnutí přehlíží opakované hlášení přesně tehdy, pokud závisí pouze na tom, která z nich se objeví.

Judgment.mixed Judgment.lean 40

Kdykoliv někdo hlasuje ano a někdo ne, sloučení se opakuje, sníží případ na jedno ano a jedno ne.

Judgment.signs Judgment.lean 54

Projít jednomyslným souhlasem a odmítnout jednomyslnou opozici už dává prah někde mezi jedním ano a všemi, kteří říkají ano.

Judgment.classification Judgment.lean 68

Pokud jeden projde, jeden ne, jedno ano stačí. Pokud prohrají, projde jen jednomyslné ano.

Judgment.alternatives Judgment.lean 85

Ve všech neprázdných skupinách tyto dvě podmínky ponechávají pouze tyto dva způsoby rozhodování.

Judgment.some\_rule Judgment.lean 92

Přijmout, když někdo řekne ano, respektuje jak jednomyslnost, tak i opakování fúze. Každý hlas projde.

Judgment.all\_rule Judgment.lean 103

Požadovat, aby všichni řekli ano, také splňuje oba požadavky. Každý prohraje jeden hlas.

Judgment. reversal\_impossible Judgment.lean 114

Nemůžeme požadovat, aby se celková odpověď obrátila, když se všechny individuální odpovědi obrátily a současně volně sloučily opakované zprávy.

## 71

**Hledání jedné osoby v odpovědi**

Tady dovolíme jakoukoliv otázku o objektu. V položce "Does at least one hold?" může být seznam alternativ libovolný.

Answer.order Answer.lean 18

Konsistentní odpovědi na každou "alespoň jednu" otázku vyžadují přijetí všeho, co vyplývá z tvrzení, které přijímáme.

Answer.pinpoint Answer.lean 33

Přijměte, že je to A a respektujte negaci a implikaci. Každá odpověď pak souhlasí s otázkou přímo o vlastnostech As.

Answer.identifiable Answer.lean 43

Pokud jedna kompletní sada odpovědí představuje A i B, musí to být stejný objekt.

Answer.exact\_point Answer.lean 46

Podle pravidel pro negaci a implikaci, ano na některou otázku jmenování jen jednu osobu je ekvivalentní jedinečné identifikaci jednotlivce zastoupené.

Answer.coverage Answer.lean 54

Konsistence s negací a libovolnými "nejméně jedna" otázkami nutí odpověď "ano" na alespoň jednu otázku o jedné osobě.

Answer.representation Answer.lean 64

Splnění těchto dvou požadavků na odpovědi je ekvivalentní tomu, že máme přesně jeden objekt, jehož vlastnosti se shodují s každou odpovědí.

Answer.no\_privilege Answer.lean 75

Požadujeme-li navíc, aby žádné přejmenování tyto odpovědi nezměnilo, musí existovat právě jeden objekt. Platí i opak.

Answer.diagonal Answer.lean 89

Každému objektu přidělíte jen jednu otázku s odpovědí ano nebo ne. Položte každou otázku na svůj vlastní objekt a zvrátit odpověď. To nám dává otázku, která chybí na seznamu.

## 72

**Transkripce a interní číslování**

První čtyři výsledky rozšiřují odpovědi "ano" nebo "ne" na libovolná odčítání. Dalších sedm zkontroluje, kolik otázek se vejde do tabulky, která dává každému objektu jedno číslo otázky.

Readout.recode\_iff Readout.lean 13

Způsob přenosu údajů respektuje všechny pozdější konverze přesně tak, že každý přijímající bod bere vždy svou hodnotu z jednoho pevného zdroje.

Readout.reports Readout.lean 26

Způsob přenosu odpovědí "ano" nebo "ne" respektuje negaci a každou "alespoň jednu" otázku přesně, pokud pochází z jedinečné tabulky zdrojů.

Readout.extend Readout.lean 39

Toto pravidlo pro odpovědi "ano" nebo "ne" se vztahuje výhradně na pravidlo pro všechny typy odčítání, které respektuje konverzi.

Readout.reverse\_comp Readout.lean 63

Zpráva jde z bodu A do bodu B a pak do bodu C. Chcete-li sledovat výčet zpět k jeho zdroji, začněte u bodu C, pokračujte přes bod B a skončete u bodu A.

Inside.fixed Inside.lean 13

Položte každou otázku na svůj vlastní objekt a měňte odpovědi podle stejného pravidla. Pokud je výsledná otázka také v tabulce, musí pravidlo ponechat alespoň jednu odpověď nezměněnou.

Inside.smaller Inside.lean 18

Pokud pravidlo změní každou odpověď, otázka, kterou sestavíme z vlastních položek tabulky, musí chybět.

Inside.two\_answers Inside.lean 24

S dvěma odlišnými možnými odpověďmi nemůže jedna otázka číslo na objekt zahrnovat každou otázku.

Inside.capacity Inside.lean 35

Vzhledem k předmětům, které můžeme číslovat, může vnitřní tabulka tohoto druhu přesně vyjmenovat všechny otázky, když jsou všechny možné odpovědi totožné.

Inside.cannot\_close Inside.lean 44

Předpokládejme, že vnitřní tabulka uvádí všechny otázky ve třídě uzavřené pod negací. Otázka, která se klade každému záznamu o jeho vlastním čísle, nemůže také patřit do této třídy.

Inside.self\_allowed Inside.lean 53

Každý se může ptát, "Jsem to já?" Těžko je zapsat do tabulky všechny možné otázky.

Inside.outside Inside.lean 56

Nechme otázky, aby sloužily jako externí označení a každá otázka má označení.

## 73

**Zaznamenává každou akci.**

Toto pravidlo musí platit pro každý systém s výchozím bodem a akcemi. Překlad zachovávající akce musí zachovat výsledek. V kódu je poslední akce na prvním místě.

Word.commutes Word.lean 25

Pokud překlad zachovává, co každá akce dělá, překládání po jakékoli sekvenci akcí také dává odpovídající výsledek.

Word.universal Word.lean 31

Odeslat prázdný záznam na výchozí místo a respektovat každou akci. To jedinečně určuje, jak přeložit každou sekvenci do stavu.

Word.remembers Word.lean 39

Na stroji, který zaznamenává pouze akce, následuje libovolná sekvence z prázdného záznamu, která zanechává tuto sekvenci ve složce.

Word.read Word.lean 44

Pokud běžná metoda jednoduše provádí sekvenci akcí, pokus o to jednou na záznamníku odhalí sekvenci.

Word.action Word.lean 47

Pravidlo, které respektuje všechny akce zachovávající překlad, je ekvivalentní provádění jedinečné pevné konečné sekvence akcí.

Word.every\_word Word.lean 58

Každá konečná pořadí stanovená předem opravdu funguje konzistentně napříč stroji.

Word.rename Word.lean 64

Přejmenujte akce na záznamníku a výsledná sekvence následuje přejmenování položky po položce.

Word.only\_silence Word.lean 69

S alespoň dvěma druhy akce, společný pravidlo, které respektuje překlad a také upřednostňuje žádné jméno akce může provádět pouze prázdný pořadí.

Word.no\_labels Word.lean 82

Když neexistují žádné druhy akce, konzistentní metoda nás prostě nechává na výchozím bodě.

## 74

**Jakýkoliv počet dní v pevném tempu**

Prvních pět výsledků se týká otázky, zda jeden způsob výběru času může fungovat všude. Dalších pět opraví stroj a výchozí bod. Čtení závisí pouze na úplných stavech, ale můžeme test změnit.

Policy.clock Policy.lean 13

Zkusit hodiny počítat přirozená čísla. Ukazuje jedinečný pevný počet kroků pro jakékoli pravidlo, které respektuje všechny překlady zachovávající kroky.

Policy.all\_numbers Policy.lean 23

Každý pevný neomezený počet kroků splňuje tento požadavek na soudržnost.

Policy.not\_forced Policy.lean 27

Řekni, kolik kroků. Další konzistentní pravidlo může mít jiný počet kroků.

Policy.double Policy.lean 36

Přepněte přidání jedné na přidání dvou. Začínat od nuly a dělat stejný počet kroků dává dvakrát větší výsledek.

Policy.neutral\_pace Policy.lean 43

Pokud i kombinace dvou kroků do jednoho musí zachovat výsledek tohoto stejného pravidla, může vrátit pouze výchozí bod.

Trace.test Trace.lean 20

Pevný test může vyprodukovat úplný záznam, pokud a pouze pokud každá návštěva daného úplného stavu dává stejnou odpověď.

Trace.unrestricted Trace.lean 30

Jedna cesta může podporovat jakýkoli záznam o odečtech přesně v době, kdy denně navštíví jiný úplný stav.

Trace.single Trace.lean 43

Vzhledem k pravidlu a cestě, dřívější pozorování určí čtení přesně, když jsme již pozorovali stav pro daný den.

Trace.future Trace.lean 63

Po pozorování skrze slotu k, známe všechna odhady přesně, kdy se další sloty vrátí do úplného stavu, který jsme viděli předtím.

Trace.reachable\_known Trace.lean 79

Dva testy vytvářejí stejný úplný záznam přesně tehdy, když se shodují na každém skutečně navštíveném státě.

## 75

**Čas postupuje krok za krokem**

Můžeme použít stejné pravidlo opakovaně. Opakování znamená, že se opět objeví úplný stav. Návrat na začátek znamená, že stav je ten v slot nule.

Step.add Step.lean 17

Udělej jeden krok a pak další. Dospějeme k stejnému bodu, jako kdybychom od začátku dělali jejich kombinovaný počet kroků.

Step.move Step.lean 22

Z dvou identických úplných stavů, přičemž stejný počet dalších kroků stále dává stejné výsledky.

Step.push Step.lean 26

Překlad, který zachovává jeden krok, zachovává také výsledek libovolného počtu po sobě jdoucích kroků od začátku.

Step.count Step.lean 32

Začneme od nuly a přidáme jednu pokaždé. Číslo se rovná počtu provedených kroků.

Step.injective Step.lean 37

Pokud jeden krok nikdy nespojuje odlišné stavy, žádný konečný počet kroků je nespojuje.

Step.forward Step.lean 42

Pokud se úplný stav opakuje, každý stav, kterého se později dosáhne, se také opakuje.

Step.no\_early\_repeat Step.lean 50

Pokud se stav na slotu k nikdy nevrátí, ani tento slot, ani žádný dřívější slot nemůže mít svůj stav později.

Step.cycle Step.lean 58

Když jeden krok nikdy nespojuje stavy, opakování kdekoli na cestě je ekvivalentní návratu počátečního stavu.

Step.far Step.lean 68

Pokud se výchozí stav vrátí jednou, vrátí se znovu po jakémkoli termínu, který jmenujeme.

Step.rare Step.lean 77

Když jeden krok nikdy nespojuje stavy, stav ve zvoleném čase se nikdy nevrátí, znamená to přesně, že celá cesta je bez opakování.

## 76

**Znovu se objevují a znovu mizí**

Začněte s ano, pak ne od slotu 1 až k. Kdykoli výsledek vyžaduje, aby záznam byl možný, uveďte tuto podmínku výslovně.

Again.earliest Again.lean 24

S počáteční ano a k žádné odpovědi v řadě, žádný z těchto k sloty může mít počáteční stav.

Again.minimal Again.lean 31

Pokud je počáteční stav nepřítomný během přerušení, pak "ano" pouze v počátečním stavu reprodukuje záznam.

Again.admissible Again.lean 33

Počáteční odpověď "ano" následovaná odpovědí "ne" je možná přesně tehdy, když se stroj během tohoto úseku vyhýbá počátečnímu stavu.

Again.at\_time Again.lean 38

Vzhledem k tomu záznamu, každý povolený test říká ano v určitém čase přesně, kdy je stroj zpět v počátečním stavu pak.

Again.infinitely Again.lean 47

Pokud začáteční stav dá "ano" a opakuje se, bude to "ano" později, ať už budeme čekat jak dlouho.

Again.weak Again.lean 52

S ohledem na možný záznam o přerušení musí každý povolený test opět potvrdit, že ano, přesně v okamžiku, kdy se opakuje počáteční stav.

Again.often\_iff Again.lean 60

Podobně podmínky, které zaručují další "ano", zaručují také pozdější "ano" po uplynutí jakéhokoli termínu.

Again.after\_loss Again.lean 65

Každý test, který začíná s ano a dá žádnou další fázi, musí znovu říct ano přesně v okamžiku, kdy se opakuje počáteční stav.

Again.relapse Again.lean 75

Pokud přerušení trvá alespoň jeden časový úsek a počáteční stav se opakuje, opakují se také žádné odpovědi po každé lhůtě.

Again.incompatible Again.lean 85

Pokud se "ne" může objevit po každé lhůtě, není čas, od kterého odpověď zůstane "ano" navždy.

Again.no\_law Again.lean 90

Pravidlo a možné přerušení pozitivní délky samotné nemůže nutit každý pevný test nakonec říct ano navždy.

Again.split Again.lean 97

Buď všechny povolené testy opakovaně odpovídají ano, aniž by zůstaly ano, nebo některé povolené testy nikdy znovu neříkají ano.

## 77

**Stav posledního dne přerušení**

Čtěte "ne" od slotu 1 do slotu k a "ano" navždy poté. Pro k je stav na konci no určuje, zda je toto čtení možné.

Restoration.unpack Restoration.lean 14

Kalendář, který začíná s ano, přestává několikrát a pak zůstává ano, má jak přerušení, tak i případnou kontinuitu.

Restoration.forbid Restoration.lean 21

Pokud po přerušení nakonec přijde trvalé ano, úplný stav jeho konečného slotu se nikdy nemůže vrátit.

Restoration.optimistic Restoration.lean 32

Pokud se tento poslední stav nikdy nevrátí, vyloučte všechny státy navštívené během přerušení. Pak každý sloupec od dalšího dále dává ano.

Restoration.pessimistic Restoration.lean 44

Za stejných podmínek, pokud se počítá pouze počáteční stav jako ano, vznikne kalendář s jediným ano na slotu 0.

Restoration.criterion Restoration.lean 54

Po nejméně jednom po sobě jdoucím "ne" je možné trvalé zotavení v daný den přesně tehdy, když se konečný stav přerušení nikdy neopakuje.

Restoration.eventual Restoration.lean 60

Pokud se některé čtení nakonec po přerušení trvale obnoví, existuje čtení, které se trvale obnoví, jakmile přerušení skončí.

Restoration.alternatives Restoration.lean 67

Kdykoli je možné trvalé zotavení, stejné pravidlo také umožňuje další čtení, které po přerušení nikdy znovu neřekne ano.

Restoration. never\_compelled Restoration.lean 76

Vzhledem k možnému přerušení nemůže samotné pravidlo způsobit, že se každé čtení obnoví trvale ihned poté.

Restoration.all\_lengths Restoration.lean 81

Pokud jeden krok nikdy nespojuje stavy a jeden záznam trvalého obnovení po pozitivním přerušení je možný, pak je možný každý záznam.

Restoration.shorter Restoration.lean 85

Pokud je po delším přerušení možné trvalé zotavení, může jiné odhady také vyvolat kratší přerušení.

Restoration.boundary Restoration.lean 89

Při přerušení délky nula může jediný stacionární bod dát trvalé ano. Už nepotřebujeme, aby poslední stát zůstal mimo.

## 78

**Počítání úplných stavů**

Počítat pouze odlišné stavy, které jsou skutečně dosažitelné z vybraného výchozího bodu. Identické údaje mohou přijít z různých států v různých dnech.

Size.count\_bound Size.lean 14

Seznam obsahující pořadí odlišných stavů musí být alespoň stejně dlouhý jako tento pořadí.

Size.segment Size.lean 28

Pokud jsou všechny stavy v úseku cesty odlišné, musí být každá horní hranice počtu pro celou cestu alespoň délka tohoto úseku.

Size.grow Size.lean 35

Platná horní hranice stavu zůstává platná, pokud ji zvýšíme.

Size.collision Size.lean 39

Pokud je dosažitelných nejvýše n stavů, nejméně dva sloty od nuly do n už sdílejí stav.

Size.forced\_cycle Size.lean 47

S konečným počtem dosažitelných stavů a bez sloučení v jednom kroku se musí výchozí stav opakovat.

Size.two\_signs Size.lean 51

V takovém konečném systému, jakmile ano ustálí ne, obě čtení se opakují za každým budoucím datem.

Size.minimum Size.lean 57

Trvalé obnovení po přerušení k po sobě jdoucích sloty vyžaduje nejméně k plus 2 úplných stavů.

Size.merging Size.lean 61

Pokud konečně mnoho dosažitelných stavů produkuje trvalé zotavení, kroková funkce nemůže být jedna k jedné na celém prostoru stavů.

Size.autonomous\_cover Size.lean 68

Pokud se sloty j opakují dřívější stav, žádný nový stav se nikdy neobjeví. Vidíme nejvíce j stavů.

Size.exact\_cap Size.lean 81

Omezení n zahrnuje všechny dosažitelné stavy, pokud a pouze pokud se některý stav již opakuje v prvních n plus 1 slotov.

## 79

**Co nám může o budoucnosti říct omezený vzorek?**

Řekněme, že k spočítá po sobě jdoucí odpovědi "ne" a m po sobě jdoucí odpověď "ano", které jsme viděli později. Pokud neřekneme něco jiného, už jsme viděli alespoň jedno "ano" po přerušení.

Window.from\_forever Window.lean 15

Pokud je počáteční odpověď ano a každé místo po přerušení odpovídá ano, celý kalendář splňuje cílový vzor.

Window.across Window.lean 27

Jakmile jsme viděli obnovení, úplný stav v každém úseku přerušení se liší od každého pozdějšího stavu ve vzorku.

Window.loop Window.lean 42

Pokud se úplný stav opakuje během běhu odpovědí ano po obnovení, odpověď zůstává ano navždy.

Window.cost Window.lean 58

Po k po sobě jdoucích odpovědich "ne" následovaných m po sobě jdoucích "ano" odpovědi, další "ne" vyžaduje alespoň k plus m úplných stavů.

Window.guarantee Window.lean 66

Za předpokladu, že pozorovaná obnovitelnost je pozitivní, zaručuje trvalou obnovitelnost horní hranice přísně pod hodnotou k plus m.

Window.universal Window.lean 70

Tato přísná nerovnost platí pro každý stroj, který jsme definovali. Nepotřebujeme žádné schéma pro žádný konkrétní stroj.

Window.three\_observations Window.lean 73

S maximálně čtyřmi stavy, dva dny ne následované ano od třetího do pátého dne zaručuje ano navždy poté.

## 80

**Otáčecí číselník a počítadlo, které se zastavuje**

Jeden příklad se znovu ztmaví těsně po skončení vzorku. Druhá zůstává zapálená i poté. Ukazují limity, jak dlouho je třeba sledovat a kolik států je třeba k vytvoření záznamu.

Wheel.position Wheel.lean 14

Volant posouvá jednu pozici v čase. Rozdělte celkový počet kroků počtem pozic a zbytek nám řekne, kde jsme.

Wheel.wheel\_size Wheel.lean 21

Na všech je vidět číslice s kladným počtem poloh. Každá hranice, která ji pokrývá, musí být alespoň stejná jako počet poloh.

Wheel.sample Wheel.lean 32

Zobratel s pouhými k plus m pozicemi může dát počáteční ano, pak k žádné odpovědi následované m ano odpovědi.

Wheel.fails\_next Wheel.lean 48

Hned druhý den po posledním známém ano se tento číselník vrátí na ne.

Wheel.sharp Wheel.lean 54

Pro kladné k a m je vzorek zárukou "ano" pro všechny povolené stroje přesně tehdy, když je horní hranice nižší než k plus m.

Wheel.stops Wheel.lean 64

Jiný pult postupuje postupně o jednu pozici a navždy se zastaví na pozici k plus 1.

Wheel.lasts Wheel.lean 71

Tento stopovací počíták vytváří celý záznam přesně k tmavých sloupů následovaný "ano navždy".

Wheel.hold\_size Wheel.lean 78

Začínat od nuly a zastavit na konci trvá jen k plus 2 stavy po celé cestě.

Wheel.attainable Wheel.lean 81

S alespoň jedním tmavým otvorem je příklad trvalého zotavení přesně tehdy, když dovolíme alespoň k plus 2 stavy.

Wheel.twin Wheel.lean 88

Číslo a počítadlo brzd se shodují v každém slotu až do konce pozorování. V dalším slotu se jeden ztmaví a druhý zůstane zapnutý.

Wheel.threshold Wheel.lean 104

S limitem čtyř států, ano na dny tři a čtyři je krátký. Vidět ano až do pátého dne stačí.

Stránky · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Následující vstup · 81](book-3-3.md#81)

[Průvodce čtením](README.md) · [Čtěte spolu (5)](lessons.md) · [Biblické pasáže (66)](scripture.md) · [Bible otázky (265)](questions.md) · [Co předpokládáme (144)](premises.md) · [Co můžeme uzavřít (49)](claims.md)
