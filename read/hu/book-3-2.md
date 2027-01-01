# Credo · 3 · A lét belső szerkezete · 41–80

[Olvasási útmutató](README.md) · [Olvasd együtt (5)](lessons.md) · [Bibliai részek (66)](scripture.md) · [Bibliai kérdések (265)](questions.md) · [Amit feltételezünk (144)](premises.md) · [Mit következtethetünk (49)](claims.md)

Magyar · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Nyelvi index](../../LANGUAGES.md)

> Ezt a szöveget számítógép fordította, és hibákat tartalmazhat. Hasonlítsd össze ezt a fordítást az eredetivel, mielőtt tanítanál belőle. Az angol szöveg ott jelenik meg, ahol fordítás hiányzik.

Ez a olvasókiadás követi az eredeti oldalszámokat. Ellenőrizd az eredeti dokumentumot diagramok, képletek és kísérletek tekintetében.

Oldalak · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Mennyire lehet kicsi egy gép?**

Most a kérdés szigorúbb, mint a tárcás példában. Mindkét jövőnek egy gépet kell használnia ugyanazokkal a lépésekkel, fényekkel és állapotok táblázatával. Csak a kiindulási pont eltérhet.

A k sötét rés után hívjuk állandó fényben az utat A. Ugyanezen megszakítás után a B is világít az m résen, de később sötétedik. Mind a k, mind az m pozitív. Számold meg a két út együttesen meglátogatott különböző állapotát.

Itt két nem válasz van, amit két igen válasz követ. A-nak legalább négy államra van szüksége. B-nek négy szekrényre van szüksége, amit nem oszthat meg A-val. A színek egyezésével csak azt mutatják, hogy a napok olvasatai egyeznek.

**Miért van ilyen kevés helyük?**

A-nak k plusz 2 különböző állapota van a nulláról a fény első visszatéréséig. B-nek k plusz m-re van szüksége a nulláról a legutóbbi megfigyelett fény előtt. Még a kezdő állapot sem ismétlődik meg korábban. Ellenkező esetben a start utáni sötét rés a megvilágított részen belül lenne.

A két halmaz sem átfedhető. A különböző sötét rések különböző távolságokról vannak az első fénytől. A nyitó fény után sötétség következik, míg a tartós fény soha nem következik. Ha a két út egyszerre találkozik, a jövőjük örökre megegyezik, és B soha többé nem sötétedik.

Adjuk hozzá a két részet, amit nem használhatunk újra. Ez adja a minimális állapotszámot, hogy egy gép mindkét útvonalat befogadja.

<code dir="ltr">Alsó határ = (k + 2) + (k + m) = 2k + m + 2</code>

K és m egyaránt 2 az 8. A korábbi 4 eredmény egy út volt. Itt mindkét utat egy rendszerben számoljuk, két lehetséges kiindulópontot használva.

## 42

**Próbálj nyolc cellával egyenes vonalban.**

Nyolc állam elég? Sorakoztassátok sorba balról jobbra. Mozogj egy helyet jobbra, ha lehet, és maradj a végére, ha elérted.

A 4-nél kezdődik, B pedig 0-nál. A minden helyen lévő olvasás rögzített. A ér el először a végét. B áthalad egy újabb sötétségben.

| Nap | Nulla | Egy. | Kettő. | Három. | Négy. | Öt. |
| --- | --- | --- | --- | --- | --- | --- |
| A pozíciója | 4 | 5 | 6 | 7 | 7 | 7 |
| B-helyzet | 0 | 1 | 2 | 3 | 4 | 5 |
| Fény az A-ra | Világos | Sötét | Sötét | Világos | Világos | Világos |
| Fény a B-re | Világos | Sötét | Sötét | Világos | Világos | Sötét |

**Ahol a két mutató eltér**

A a harmadik nap végén marad. A negyedik napon B eléri az A kiindulási pontját, még mindig világítva. Egy lépéssel később B elérte A első sötét rését. B végül megáll egy világított résen is, de ez az egy sötét nap már megcáfolja, hogy a harmadik naptól kezdve soha többé nem lesz sötét.

Két nem és két igen válasz után, az válasz örökké igen maradhat? Ahhoz, hogy egy gépen két kiindulási pont nem egyezzen meg, hét állam nem elég, és nyolc pont elég.

<code dir="ltr">A két útvonalat 7 államra korlátozzuk, és nem lehet egyetérteni. Ha 8 van, akkor egy teljes táblázatot írhatunk.</code>

## 43

**A határügyben tévedtünk.**

Mi van, ha a megfigyelhető napok számát nullára állítjuk? Többet kell tennünk, mint megváltoztatni a képletet. Pontosan itt bukik el az első egyenes.

Az utolsó mintában B az A kezdőpontját éri el az utolsó megfigyelett fénynapon. De ha a megfigyelésünk a második napon leáll, akkor a megszakítás után nem láttunk fényeket. Ha B-t az A-s világított kiindulópontjához viszünk, akkor az utolsó sötét rés rosszul mutatja.

**Két állapotot hozzáadni**

A csillogó négy állapoton megy keresztül, egy világos, két sötét rés és egy állandó fény. A B-nek külön meg kell indítani a lámpát, és egy sötét várakozási résszel. B az első napon belép, és a második napon is ott marad. Ha ott hagyod a B-t, a fény soha nem tér vissza. Egy másik verzió szerint B a második napon lép be A első sötét résébe, és egy nappal később tér vissza, mint A.

| Utolsó észrevétel | A visszanyerés után mért fényérzékelések | A minimális összeg, amely két folytatást tesz lehetővé |
| --- | --- | --- |
| Második nap | 0 | 6 állam |
| Harmadik nap | 1 | 7 állam |
| Negyedik nap | 2 | 8 állam |

Amíg a helyreállítás nem történik meg, B nem oszthatja meg az első két pozícióját az A-nak szükséges minimális halmazával. Két további pozíció elég.

<code dir="ltr">m = 0-ban az alsó határ k + 4-es. A 2k + m + 2-et csak akkor kell használni, ha m nagyobb, mint 0.</code>

Ha k egyenlő 2-vel, még a rossz képlet is 6-ot ad. Próbáld ki a háromnapos megszakítást, és a régi képlet 8 -et ad, míg az új építésnek csak 7 kell. Egy példa helyes válaszához még bizonyíték kell.

## 44

**Mit tudnánk rekonstruálni egy teljes naplóból?**

Képzeljük el, hogy tényleg megvan a feljegyzés az első naptól kezdve, végtelenül messzire a jövőbe. Tudnánk most azonosítani a teljes állapotot, ami minden nap mögött van?

Minden nap kivágjuk a napot és az azt követő teljes rekordot. Ha két ilyen szakasz kezdettől végig megegyezik, a fény jövőbeli mérései alapján nem lehet megkülönböztetni a két pillanatot. Számold őket egy megfigyelhető állapotnak.

Ha ugyanazt a naptárt más-más helyről kezdjük olvasni, az első négy esetben mindannyiszor más folytatást kapunk. Később már csak a csupa világos nap ismétlődik.

**Építs egy gépet a naplóból.**

Kezeljünk minden különböző folytatást állapotként. Olvasd el az első bejegyzés fényét és tegyél egy lépést azzal, hogy leereszted azt a bejegyzést. Kezdd az egész naplóval. A gép minden nap megadja az eredeti adatokat. Minden állapot elérhető, és bármely két különböző állapot végül eltérő olvasatokat ad.

Eltávolítjuk a két géptől a elérhetetlen állapotokat, és egyesítjük azokat, amiket nem tudunk megkülönböztetni. Ugyanaz a teljes feljegyzés aztán egyedi egyeztetést ad minden állapotukról.

<code dir="ltr">⇔ A két kisebbre csökkentett gép csak a névváltozással különbözik egymástól</code>

A belső nézeteltérések rejtve maradhatnak. A legkisebb gép, aminek a lámpa a harmadik naptól ég, pontosan négy állapotban van. Az egész számú óra ugyanazt a naptárat adja végtelen sok állapotával.

## 45

**A második személy azonosítása véges rekordból**

Hozd össze a két érvet. Három jelöltünk van. A független információk már azonosították az elsőt. Egy sor feljegyzés csak egy módszert hagyhat, hogy megfeleljen a másik kettőnek?

**Próbálj meg egy működő példát.**

Tegyük fel, hogy minden ember legfeljebb négy teljes államot látogat meg. A második szerep a nullás résen, két sötét résen egymás után, és azután állandó fényre van szükség. Csak a véges értékek vannak lent.

| Jelölt | Nulla | Egy. | Kettő. | Három. | Négy. | Öt. |
| --- | --- | --- | --- | --- | --- | --- |
| B | Világos | Sötét | Sötét | Világos | Világos | Világos |
| C | Világos | Világos | Világos | Világos | Világos | Világos |

A B a négy pozíciójú számláló nulláról kezdődik. C a jobb oldalon kezdődik. B rekordja megfelel a 37. oldalon szereplő küszöbértéknek. A minták és a felső határ már azt sugallják, hogy B égve marad, így nem kell előre feltételezni. C az első napon elbukik. B tehát az egyetlen jelölt a második pozícióra.

Tegyük fel, hogy az egyes útvonalak állapothatára a sötét és a világos napok összege alatt van, amit azóta láttunk. Pontosan egy személy, aki átmegy a véges teszteken, akkor egyenértékű a szerepek és a naptárak egyedi teljes egyezésével.

<code dir="ltr">Az első személy ismert, a második különösen azonosított ⇒ A harmadik is meghatározott</code>

**Tartson egy külön kérdést szem előtt.**

Ha már pontosan tudjuk, hogy egy személy illik az egész naptárba, akkor a két út határát használhatjuk, hogy megkérdezzük, hogy egy véges feljegyzés azonosítja-e azt a személyt. Akkor nem használhatjuk ezt az érvet arra, hogy megállapítsuk, hogy bárki megfelel. A fenti példa úgy működik, hogy nem feltételezzük, hogy valaki illik.

Ez a lépés a meghatározott feltételeknek megfelelő jelöltet azonosítja. Még mindig szükségünk van arra, hogy miért írja le ezt a naptár Krisztust, és bizonyíték arra, hogy a tényleges történelemben az államokra korlátozódik.

## 46

**Összehasonlítás az előző kötet 8. tételével**

Csak most nyitjuk ki a korábbi kódot. A számok a projektben megkülönböztetett tanulmányi állításokból származnak. Itt csak a 8. pontban szereplő háromfős szerkezetet hasonlítjuk össze. A teljes hitvallás sokkal többet igényel.

Az előző kötet egy pontdal kezdődik, egy visszatükrözéssel, ami visszavisz oda, ahol a kezdetnél, amikor kétszer alkalmazták, és egy páros művelet. A műveletek kezdetétől minden tagot elérni kell. Itt függetlenül származtatunk egy táblát, azzal, hogy azt követeljük, hogy a sorrend nem változzon, és a névváltozás következetesen történjen.

**Mennyire tudunk egyezni a két kiindulási ponttal?**

Az előző kötetben szereplő szerkezet létrehozásának szabályai azt jelzik, hogy a párosítási művelete megfelel az itt szereplő követelményeknek. Ellenkezőleg, a jelen kötet táblázatában szereplő bármely két különböző tagot válasszuk kiindulópontként és annak tükrözéseként. Akkor befejezhetjük a korábbi szerkezet ezen részét. Még mindig választhatunk kiindulási pontot.

| Mit foglal magában a 8. pont? | Mit tehet az új bizonyíték |
| --- | --- |
| Az Atya, Jézus és a Szentlélek különbözőek, és együttesen kimerítik a hármat. | Fogadd el a korábbi tényt, és csoportként vehetjük el ezt a hármat. Ha megnevezünk két embert a táblázatban, a többi megvan. |
| Három személy egy lényegben osztozik. | A közös feljegyzés a megjelenések önmagában nem magyarázza a lényegét. Még nem jöttünk rá erre a lépésre. |
| A lényeg szükségessége és tökéletessége | Ezek a korábbi szükségszerűség és tökéletesség olvasatait is használják. Az új művelet egyedül nyitva hagyja őket. |

Még ha meg is egyeztessük A-t az apjával, B és C cserélheti a helyét, miközben megőrzi az egész asztalt. Ha a párosítás eredményét egy személy eredetének értelmezzük, az a táblázatból hiányzó értelmet ad.

## 47

**Melyik oszlopban hasonlítjuk össze a 17. tételét?**

"Az Úr feltámadt a harmadik napon" egy vallomás, melynek témája, eseménye és ideje van. Egy pontos összehasonlítás érdekében vegyünk csak egy oszlopot a régi modellből, a feljegyzést, hogy ugyanaz az ember élt-e emberi természetének megfelelően.

**Mit igényelt a korábbi modell?**

Az előző beszámolóban a személy a halál napján halott. Ha a későbbi napokban életben van, akkor a következő napon is életben van. Ezt a szabályt alkalmazd újra és újra, hogy minden későbbi nap elérd. Ez a folytonosság szabálya már a korábbi modellben is megvolt.

A 17. pont szerint az első visszatérést két résszel a halál napját követően kell megtenni. A II. könyv ellenőrizte, hogy a halál napján mért adatok:

| Az új projektben töltött idő | A korábbi projektben a megfelelő pozíció | Összehasonlító olvasás |
| --- | --- | --- |
| Nulla hely | A halál előtti első feljegyzés | Az új projekthez egy kezdeti igennel kell |
| Az első és a második rés | A halál napja és a következő nap | Nem, nem, nem. |
| A harmadik résből kezdve | A haláleset napjától két nappal később | Mindig igen. |

Adj igenet a nulla helyre. Ha egy olyan naptárra találunk egy megfelelőt, ami megfelel a 17. pontnak, akkor ez a könyv teljes mintája: két nap nem, amit egy örök igennel követ.

<code dir="ltr">Ez a könyv naptármintája ⇔ Egy kezdeti igen és egy napi egyezés egy korábbi elemet kielégítő naptárral</code>

A korábbi modellben is van egy példa, amelyben mind a 31 tétel érvényes. A hozzá tartozó oszlop is egyenként illeszkedik a helyekhez. A összehasonlítás csak egy oszlopra vonatkozik, és nem ad számunkra a többi harminc tétel levezetését az oszlopból.

## 48

**A személyek számának, személyazonosságuknak és a naptárnak a rögzítése**

Mi lenne, ha annyi régi építményt raknánk össze, amennyit csak tudunk? Ez végül is egy következtetésre kényszerítené? Adjunk ennek a megközelítésnek egy esélyt, és adjunk neki sok kedvező feltételt.

Vegyen bármely csoportot, amely megfelel a párosítási követelményeknek. Két különböző tagot, A és B-t jelölj meg. Most már három ember van. A-t a régi modell első személyével egyeztessük. Mindenki ugyanazt a visszafordítható szabályt követi az időre, és ugyanazt a tesztet az életre. Mindenki olvasását a második napon keresztül.

**Csak egy rejtett különbséget hagyj.**

Csak a B kezdeti kapcsolóját kell megváltoztatni a két eset között. A különbség ebben a kapcsolóban először a harmadik napon jelenik meg a feljegyzésben.

Abban az esetben, ha a B későbbi olvasásai igazak, van egy modell, amely megfelel az összes 31 korábbi tételeknek, az első azonosító és a naptár oszlopon egyedi egyezéssel. Ha megváltoztatjuk a kiindulási állapotot, senki sem tér vissza az életbe. Bárhogy is nevezzük át az embereket, a 17. ponthoz nem illik a naptár.

Még ugyanazzal a három emberrel, egy közös személyazonossággal, egy rögzített szabálysal és testtel, és ugyanazokkal a megfigyelésekkel is, több, mint egy eredmény lehetséges a harmadik napon.

<code dir="ltr">Az egyik oldal egy korábbi modellhez illik. A másik oldalon a névválasztás nem teljesíti a párosítást.</code>

Ezek a példák csak azt az állítást cáfolják, hogy a felsorolt előfeltevések kényszerítik a következtetést. Ha független bizonyítékok azonosítják a kezdeti különbséget, vagy kizárják a folytatást, akkor újra kell érvelnünk a bizonyítékokkal.

## 49

**Ez kizárja Krisztust?**

Ha egy érv nem tudja bizonyítani, hogy valami történt, ugyanaz az érv nem tudja azt mondani, hogy soha nem történt meg.

**Visszatérés a leggyengébb kiindulási ponthoz**

A kezdetektől fogva csak azt tudjuk, hogy valami létezik. Egy világ, ahol csak egy pontot kapunk. Még ha hozzáadunk egy napi lépést is, az egyetlen lehetséges teljes állapot ugyanaz, minden nap. Egy rögzített teszt, ez a világ nem tud nekünk még csak élő először és halott később.

Ha sok tárgyat és időt engedünk meg, akkor megint a 48. oldalon van a két folytatás. Mindkettőnek vannak tárgyaik, és sok erősebb feltételt is teljesítenek. Ezek a ellentételezések azt mutatják, hogy a létezés önmagában nem tudja rendezni a történelmi naptárnak ezt a oszlopát.

**Milyen következtetéseket zártunk ki?**

| A lépés, ami nem sikerült | Miért nem sikerült |
| --- | --- |
| Valami létezik, tehát van egy bizonyos Úr. | Nincs meg az a megkülönböztető ok, hogy egy bizonyos személyt azonosítsunk egy tárgyból. |
| Ugyanazok a szükséges tulajdonságok, így csak egy | Bármely ember oszthatja meg ugyanazt a feljegyzést. |
| Három van, tehát azonosítottuk az Atyát, a Fiút és a Szentlelket. | Nem értelmeztük a műveletet lényegként, és nem zártuk ki a személyazonosságok cseréjét. |
| Életben néhány napig, így mostantól örökre. | Nincs indokunk arra, hogy később kizárjunk egy újabb megszakítást. |

A matematika további bizonyítékokat is figyelembe vehet. Ha a bizonyíték arra vonatkozik, hogy valaki mit mondott, kit látott, vagy hogy a feljegyzések függetlenek-e, meg kell mondanunk, hogyan szereztük meg és ellenőriztük. Addig is nyitva hagyjuk ezeket a kérdéseket.

## 50

**Milyen messzire jutottunk a három könyvvel?**

A leghasznosabb változás itt az volt, hogy három külön kérdést tettünk fel, amiket tesztelhetünk. Van valami lehetőség? Muszáj minden esetben igazolni? Megállapítottuk-e egy adott személyt?

| Szakasz | Amit ellenőriztünk | Hogyan olvassuk el a számlálást |
| --- | --- | --- |
| Az első könyv | Víz megosztása, tanúskodás, érvek a Szentírásból és közös olvasás. A 31 kiválasztott következtetés egy korábbi modellben is megmaradhat. | 1 421 névleges eredmény, már beleértve a 265 érvet a Szentírásból. |
| II. könyv | Kezdjük újra egy nem üres tartománylal. Mit tudnánk megállapítani, ha nem ismernénk a neveket? Hogyan adjuk hozzá az időt és az identitást külön-külön? | 317 eredmény a független projektben és 20 könyvközi összehasonlítás. |
| III. könyv | A matematikai műveletekből visszaszerezhetem az objektumokat. Tanulmányozza, hogy ki birtokolhatja az összes tulajdonságot, mihez kell három ember, véges megfigyelések és hogyan lehet azonosítani a személyiségeket. | 314 eredmény a független projektben és 26 könyvközi összehasonlítás. |

**Miért ellenkezünk annak, hogy összeadjuk az összes számot teljesítmény mérőszámaként?**

Néhány bizonyítás ugyanazon állítás ellentétes irányát ellenőrzi. Egyesek ellentétes példákat is adnak. Mások csak a dátumok kiszámítását nézik. Egy korábbi tétel újbóli felhasználása egy új összehasonlításban nem ad nekünk egy második darab független történelmi bizonyítékot.

Ha egy teljes tanítást kérünk, amely csak legalább egy dolog létezéséből származik, anélkül, hogy bármilyen keresztény tanítást feltételeznénk, az új szám és a kumulatív szám egyaránt nulla marad.

<code dir="ltr">A III. könyv 340 eredményt magyarázza el egyénileg. Teljes tantételek, amelyek csak valaminek a létezéséből származnak · 0.</code>

Egy adott változás ellenőrzése érdekében nyissa meg a kutatás előrehaladásának fájlt a gyökérmapban. A 6. oldalról kezdődő számok ezt a feljegyzést követik. A 18. és 19. bejegyzés konkrét példát ad a meghibásodásról és annak javításáról.

## 51

**Pontosan mit ellenőrizett a Lean 4-as?**

Hogy a régi fájlok ne támogassák az új érvet, először a harmadik kötetet gyűjtöttük össze egy üres könyvtárban. Csak ezután építettünk egy külön környezetet az első két kötethez és összeállítottuk a fájlt, összehasonlítva őket.

**Három ellenőrzés különböző feladatokkal**

- Ismételjük meg a bizonyításokat. A Lean 4.14.0 kernel 616 biztonságos nyilatkozatot játszott le az önálló projektben és 32 a könyvek közötti összehasonlításban. Egyik rész sem adott hozzá logikai axiómát. A nyilatkozatok tartalmaznak definíciókat és alátámasztó eredményeket, így több ilyen, mint kézzel írt tétel.

- Teszteljük, hogy vannak-e felfedve hibák. 18 szándékosan hibás ítéletet adtunk, beleértve egy dátumot, amit egy szögre elhalasztottunk. Mindet elutasították. A javított változataik mind elfogadottak.

- Számítsd ki a példákat önállóan. Egy másik programban a kis asztalok egy-egy sorban szerepelnek. Az első ismétlésig követte az állapotokat, mielőtt a későbbi olvasmányokat eldöntené, és 900 különböző hosszúságú konstrukciót is ellenőriz.

| Amit felsoroltunk | A lefedett tartomány | Szám |
| --- | --- | --- |
| Lehetséges helyzetek nem üres halmazát | Egy-négy tárgy, minden jelenetben valaki | 32,902 |
| A táblázatok, ahol a bemenetek cseréje az eredményt megőrzi | Egy-négy objektum, először felsorolt, majd átnevezésre tesztelt | 1,049,314 |
| A lépések, a kiindulási pontok és az értékek kombinációja | Egy-öt állam, 3 413 szabály, hogy lépjünk előre. | 517,066 |

Nem adtunk hozzá logikai axiómákat, és még mindig a Lean logikai alapjaira támaszkodunk. A kontrolllista mutatja a szabványos függőségeket, mint például a propozitív kiterjesztés, a klasszikus választás és az osztó típusok. Saját magunknak kell eldöntenünk, melyik naptár illik a valódi történelemhez.

A nyomtatott változatban minden oldal alján szerepel a kapcsolódó tétel. Az elektronikus könyvben válasszon egy nevet a magyarázatához. Az offline olvasó az eredeti feltételeket, bizonyítékot és sorokat is megadja a forráskódban.

## 52

**Melyik kérdésre kell most utánajárnunk?**

Ha ez valóban megtörtént, milyen megfigyelés különbözik attól, amit akkor látnánk, ha ez soha nem történt volna meg? Ez a kérdés közelebb visz minket az utolsó lépéshez, mint hogy ideális tulajdonságokat adjunk a feltételezéseinkhez.

**Három ürességet kérdéseinkre fordítunk, amiket bizonyítékokkal rendezhetünk.**

Ki az a személy? Ha az elsőt ismerjük, a másik kettő még mindig cserélhet helyeket. Milyen információ lenne hamis, ha ezt tennék? Bármi, ami változatlan marad, nem azonosíthatja a második személyt. Legközelebb kezdhetnénk egy táblázatban, ahol függetlenül ellenőrizni tudjuk a személyazonosságot.

Mi teszi valakit ugyanazzá az emberré? Két azonos válasz is jöhet egy személytől vagy valakitől, aki a helyükben válaszol. Külön test, emlék, identitás és tanúvallomás, hogy lássuk, milyen folytonosságot mutatunk. Az előző könyv egy ellentétes példát adott, ami egy helyettesítővel kapcsolatos.

Miért ne lenne soha többé megszakítva az élet? Ez a könyv elég erős határokat ad az államok számára. Ha nincs okunk arra, hogy a valóság megfeleljen, keressünk egy másik törvényt, ami kizárja a további megszakítást. Akkor ellenőrizd, hogy ez a törvény egyszerűen megismétli-e, hogy "soha többé nem hal meg".

**A következő alkalommal ugyanazt a standard fenntartjuk**

Minden alkalommal, amikor új állapotot próbálunk ki, írjuk le, honnan jött. Akkor készíts két olyan esetet, ami olyan, mint amilyen. Ha betartják a feltételt és ellentétes következtetéseket vonnak le, mentse el az ellenpéldányt. Ha kizárjuk, ellenőrizzük, hogy legalább egy eset lehetséges-e.

A hit komolyabb megítélése azzal kezdődik, hogy helyesen végzed ezt a lépést. Mi következik a feltételeinkből? Hol kell bíznunk egy tanúban? Mi az, ami még nem ismert?

<code dir="ltr">A kör a struktúrára és a bizonyítékokra vonatkozó feltételekkel zárul. A tényleges személy azonosításához független indokokra van szükség.</code>

A következő oldalon egy egyszerű nyelven leírt index kezdődik. Ha a vitáért jöttél, itt zárhatod a könyvet.

## 53

**Mit mond nekünk minden egyes bizonyíték?**

Minden elméletnek van egy mondatnyi magyarázata kínaiul. Ha szeretnéd ellenőrizni az egyiket, nézd meg a témája alatt. Ha az angol nevet az oldal alján választod, akkor közvetlenül a magyarázathoz is eljutsz.

- [Minden változatlan marad, és mindent visszaállít. · 54](book-3-2.md#54)

- [Hogyan olvasható el egy műveleti táblázat · 55](book-3-2.md#55)

- [A világ rekonstrukciója minden egyes akcióval együtt. · 56](book-3-2.md#56)

- [Egy kapcsolat csak egy irányba mutathat? · 57](book-3-2.md#57)

- [Csak névváltoztatás és önkényes átalakítások · 58](book-3-2.md#58)

- [Megfelelünk minden olyan tulajdonságnak, amit nem lehet elkerülni · 59](book-3-2.md#59)

- [Egy véges lista és egy végtelen küszöb · 60](book-3-2.md#60)

- [Ugyanazt a színt látva és azonos személyt felismerve · 61](book-3-2.md#61)

- [A feltétel, hogy soha ne legyek távol · 62](book-3-2.md#62)

- [A közös függőség vizsgálata költsége · 63](book-3-2.md#63)

- [Miért két bevitel egy harmadik személyt? · 64](book-3-2.md#64)

- [Három emberből egy műveletre visszafelé dolgozunk · 65](book-3-2.md#65)

- [Mi van, ha visszaküldünk egy listát? · 66](book-3-2.md#66)

- [Tudjuk megadni a három ember nevét? · 67](book-3-2.md#67)

- [Gondoskodni magunkról és mindenki másról · 68](book-3-2.md#68)

- [Bármely számú meghívót kiadó személy · 69](book-3-2.md#69)

- [Mindenki válaszainak összefoglalása · 70](book-3-2.md#70)

- [Egy személyt keresünk a válaszokban. · 71](book-3-2.md#71)

- [Átírás és belső számozás · 72](book-3-2.md#72)

- [Rögzítjük minden cselekvést · 73](book-3-2.md#73)

- [Bármilyen számú nap egy meghatározott tempóban · 74](book-3-2.md#74)

- [Egy lépéssel haladunk előre az időben. · 75](book-3-2.md#75)

- [Újra megjelenik és újra eltűnik. · 76](book-3-2.md#76)

- [A megszakítás utolsó napján fennálló állapot · 77](book-3-2.md#77)

- [Teljes állapotok számolása · 78](book-3-2.md#78)

- [Mit tud nekünk a jövőről egy véges minta? · 79](book-3-2.md#79)

- [Egy forgó tárcás és egy megálló számláló · 80](book-3-2.md#80)

- [A lehetetlen minták kizárása · 81](book-3-3.md#81)

- [Egy egész számú óra, amit visszafelé futtathatunk. · 82](book-3-3.md#82)

- [Titkos információk a kezdetektől · 83](book-3-3.md#83)

- [A két út kombinációjának alsó határa · 84](book-3-3.md#84)

- [Egy gép képes két jövőre? · 85](book-3-3.md#85)

- [Ha még nem láttunk egyetlen felépülést · 86](book-3-3.md#86)

- [Minden olvasás mostantól · 87](book-3-3.md#87)

- [Hogyan lehet eltávolítani azokat a különbségeket, amelyeket nem látunk? · 88](book-3-3.md#88)

- [Milyen nyomot adhat nekünk a naptár a személyazonosságra? · 89](book-3-3.md#89)

- [Az eredeti művelet az előző kötetben és a 8. számlán · 90](book-3-3.md#90)

- [A napi értékek a 17. pontban · 91](book-3-3.md#91)

- [Az identitás és a naptár összehasonlítása · 92](book-3-3.md#92)

Minden hivatkozási bejegyzés egy mondatban foglalja össze a bizonyíték lényegét. Néha el kell olvasnod a feltételeket az oldal tetején. A teljes helyiség és forráskód megtekintése érdekében nyissa meg az offline olvasó igazolási szakaszát. A szám a fájlneve mellett a forráskód sorát jelenti.

## 54

**Minden változatlan marad, és mindent visszaállít.**

Engedje, hogy minden matematikai függvény egy halmazból önmagába. Az első három eredmény magyarázza a kétirányú egyeztetést. Aztán megkérdezzük, melyik műveletet ismerjük fel, csak az alapján, hogy hogyan kombinálódnak egymás után.

Iso.injective Change.lean 31

Egy névváltoztatás, amit mindkét irányban vissza lehet fordítani, soha nem ad különböző tárgyaknak ugyanazt a nevet.

Iso.onto Change.lean 35

Minden új névnek van egy régi neve, ami megfelel. Egyetlen név sem marad tulajdonos nélkül.

Iso.same Change.lean 39

Ha két visszafordítható párosítás minden egyes pontban egyetért előre, akkor visszafelé is egyet kell értenie.

Change.identity\_only Change.lean 61

Pontosan egy művelet nem változtatja meg az eredményt, ha bármely művelet előtt vagy után van elhelyezve.

Change.center Change.lean 65

Az összes funkció közül, egy halmazból önmagához, csak az identitás cserélhet helyeket minden műveletével egy sorban.

Change.erases Change.lean 73

Minden bevitel küldése ugyanazon a helyen törli a korábbi lépés hatását.

Change.represented Change.lean 75

Egy művelethez, amely törli az előző lépéseket, egy bemenet ad információt minden kimenetről.

Change.reset\_inj Change.lean 78

Minden küldése egy célba, és minden küldése egy másik célba két különböző műveletet jelent.

## 55

**Hogyan olvasható el egy műveleti táblázat**

Az egyik művelet a másik után történő alkalmazását kompozíciónak nevezzük. Itt meg kell különböztetnünk az üres világot a legalább egy tárgyat tartalmazó világtól.

Change.points Change.lean 80

Amíg van egy objektum, minden művelet, amely teljesen törli az előző lépést, egy egyedi célpontnak felel meg.

Change.composition Change.lean 88

Küldj mindent az A-nak, aztán végezz el egy műveletet. A cél az, ahová az A-t küldjük.

Change.determined Change.lean 90

Ha két művelet minden újraindítás után egyezik, akkor ugyanaz a művelet.

Change.closed Change.lean 99

Egy nem üres világban az újraindítások egy nem üres műveleti csoportot alkotnak. Bármilyen művelet elhelyezése az újraindítás előtt vagy után, még mindig visszaállítást eredményez.

Change.least Change.lean 105

Minden nem üres műveleti halmaz, amely zárva marad, ha bármely műveletet összeadunk a tagjai előtt vagy után, tartalmazza az összes újraindítást.

Change.exceptional Change.lean 112

Egy üres világban még az identitás-művelet is törli az előző lépéseket, de nem találunk célpontot.

Change.collision Change.lean 117

Egy üres világ és egy világ, ahol csak egy objektum van, megegyező műveleti táblázatokkal rendelkezik, de az objektumaik nem párosíthatók egymással.

## 56

**A világ rekonstrukciója minden egyes akcióval együtt.**

A két táblázatnak bejegyzésenként meg kell egyezniük, és meg kell őrizniük a összetételüket. Az egyediség az adott táblázatok közötti egyezésre vonatkozik.

Recover.reverse Recover.lean 15

Ha a műveletek előre történő összehasonlítása megőrzi a kompozíciót, a visszafelé történő összehasonlítása is megőrzi.

Recover.carries Recover.lean 22

Egy művelet, amely törli az egyik táblázat bármely korábbi lépését, megtartja ezt a képességet a megfelelő táblázatban.

Recover.transports Recover.lean 30

Átfordít egy újratelepítést a másik táblába, és megpróbál bármilyen bemenetet, hogy elolvassa az új célpontot.

Recover.decoder\_left Recover.lean 34

Átfordítja az újratelepítés célját a másik asztalra és vissza. Megtaláljuk az eredeti tárgyat.

Recover.acts Recover.lean 44

Az újraindításból származó egyezés még abban is egyezik, hogy minden művelet mit tesz az egyes objektumokkal.

Recover.unique Recover.lean 50

Ha két módon párosított objektumok mindmagyarázza ugyanazt a mérkőzést a műveletek táblázatok között, a két párosításnak egybe kell esnie.

Recover.reconstruction Recover.lean 59

Amikor mindkét oldal nem üres, a műveletek minden párosítása, amely megőrzi a kompozíciót, pontosan egy tárgykombinációból származik.

Recover.lifting Recover.lean 70

A tárgykombináció alapján a régi névre fordítjuk vissza, elvégzzük a műveletet és továbbfordítjuk. Ez adja a megfelelő műveleti táblázatot.

Recover.forced Recover.lean 78

Ha egyszer összehasonlítjuk, hogy minden művelet hogyan működik minden objektummal, a táblázatok közötti átváltás rögzítve van.

Recover. exact\_correspondence Recover.lean 86

Két nem üres világ esetében a műveletek adott fordítása pontosan akkor tartja meg a kompozíciót, ha az objektumok egyedi átnevezéséből származik.

## 57

**Egy kapcsolat csak egy irányba mutathat?**

A kapcsolat minden egyes egy-egy átnevezés esetén változatlan maradását követeljük meg. Itt nincs rögzített kiindulási pont, ami a helyén kell maradnia.

Symmetry.swap Symmetry.lean 8

Válassz két tárgyat. Csak a nevüket cserélhetjük, és a többieket megtartjuk.

Symmetry.pair Symmetry.lean 23

Vegyen két sorrendben álló párt, mindegyikben különböző tárgyak vannak. Egyidejűleg össze tudjuk egyeztetni az elsőt az elsővel, és a másodikat a másodival.

Symmetry.equal\_cases Symmetry.lean 40

A névváltoztatás által nem módosított kapcsolat ugyanazt a választ adja, amikor egy tárgyat önmagával hasonlítunk össze.

Symmetry.distinct\_cases Symmetry.lean 45

Ugyanazon szabály szerint, amikor a két vég eltér, ugyanazt a választ kapjuk, akármilyen párt választunk.

Symmetry.classification Symmetry.lean 50

A névváltoztatás által nem módosított bináris kapcsolatnak pontosan négy lehetséges formája van. Nem tarthat semmilyen párokat, sem egyenlő párokat, sem különböző párokat, sem minden párot.

Symmetry.mirror Symmetry.lean 80

A névektől független bináris kapcsolat esetében a két tárgy sorrendjének megfordítása megőrzi a kapcsolat igazságát.

Symmetry.no\_strict Symmetry.lean 84

Tegyük fel, hogy egy kapcsolat soha nem tarthat visszafelé, amikor előre tart. Ha minden névváltozás megőrzi, akkor sehol sem tart.

Symmetry.no\_favorite Symmetry.lean 88

Egy objektum minden átnevezés alatt pontosan akkor marad a helyén, amikor minden objektum egyenlő vele.

## 58

**Csak névváltoztatás és önkényes átalakítások**

Az első négy eredmény egy világon belüli névváltoztatással kapcsolatos. A következő négy pont is egyetértést igényel, amikor listákat készítünk, és csoportosítjuk az embereket, akármilyen sorrendben, akár különböző méretű csoportokban is.

Intrinsic.table\_bound Intrinsic.lean 15

Még ha az egész műveleti táblázatot is megvizsgálhatjuk, csak négyféle kapcsolat marad az újraindítási célok között, amikor a táblázatban szereplő nevek nem részesülnek előnyben.

Intrinsic.choices Intrinsic.lean 25

Egy funkció egy halmazból önmagába, ami tiszteletben tartja minden átnevet, vagy mindent a helyén hagy, vagy minden objektumot az egyedi másikhoz küld.

Intrinsic.two\_only Intrinsic.lean 47

Ha minden tárgynak pontosan egy, önmagától eltérő rendeltetése van, akkor bármely pontból az egész halmaz ebből a pontból és társából áll.

Intrinsic.flip\_example Intrinsic.lean 54

A true és false visszafordítása minden átnevezéssel jár, de nem kell minden funkcióval az egészből önmagába járnia.

Pick.impartial Pick.lean 13

Engedje meg a bevitel pozícióinak átrendezését is, és az egyetlen maradék listák az üres lista, mindenki, akit megneveznek, vagy mindenki a csoportban.

Pick.projection Pick.lean 34

Minden nem üres csoportban pontosan egy személy kiválasztása minden egyes egyesülés tiszteletben tartásával egyenértékű egy adott rögzített pozíció lemásolásával.

Pick.no\_slot Pick.lean 60

Ha az eredménynek egyedinek kell lennie, minden pozíció egyenlőnek és a szabály összeolvadással összeegyeztethető, csak egy bemeneti pozíció lehet.

Pick.unpointed Pick.lean 67

Ha egyáltalán nincsenek bevitel pozíciók, az egy személy kiválasztásának ilyen módja nem működik az összes nem üres csoportban.

## 59

**Megfelelünk minden olyan tulajdonságnak, amit nem lehet elkerülni**

Az "elkerülhetetlen" csak azt jelenti, hogy minden jelenetben valami rendelkezik a tulajdonságokkal. Kipróbálhatunk minden tulajdonságot, még azt is, ami kizár egy bizonyos jelöltet.

Bearer.excludes Bearer.lean 23

Minden jelenetben van valaki, "mindig találunk valakit" pont akkor nem működik, ha csak ezzel a személlyel van jelenet.

Bearer.characterization Bearer.lean 36

Egy tárgynak megvannak az összes tulajdonságai, amiket az egyes jelenetekben lévő személyeknek megvannak, ha és csak akkor van jelenet, ahol csak ő jelen van.

Bearer.fixed\_iff Bearer.lean 43

Hogy mindig jelen legyen és minden elkerülhetetlen tulajdonságával rendelkezzen, pontosan azt igényli, hogy a személy minden jelenetben jelenjen meg, és legalább egyben egyedül jelenjen meg.

Bearer.one Bearer.lean 47

Ha valaki mindig jelen van és minden elkerülhetetlen tulajdonsággal rendelkezik, akkor minden más mindig jelenlévő személynek ugyanaz a személy kell, hogy legyen.

Bearer.unique Bearer.lean 51

Ha pontosan egy ilyen ember van, az olyan, mintha valaki soha nem hiányzott volna, és egyedül tudna megjelenni egy jelenetben.

Bearer.interchange Bearer.lean 59

Össze tudjuk kapcsolni a elkerülhetetlen tulajdonságok bármelyik gyűjteményét minden jelenetben pontosan akkor, amikor minden jelenet tartalmaz valakit, aki egyedül is megjelenhet.

Bearer.conjunction Bearer.lean 69

Ha egyszerre bármilyen számú elkerülhetetlen tulajdonságot tudunk kombinálni, akkor minden bizonnyal bármely kettőt is.

Bearer.uniform Bearer.lean 74

Egy egyedi állandó hordozóval egyenértékű egy olyan tárgy, amelynek tulajdonságai pontosan az elkerülhetetlen tulajdonságok.

## 60

**Egy véges lista és egy végtelen küszöb**

Egy jelenetben sok tárgy lehet. A kérdés az, hogy egy tárgy minden jelenetben egyszerre képes-e megfelelni az egész listának.

Conjunction.finite\_list Conjunction.lean 10

Ha minden jelenet nem üres, és bármilyen két elkerülhetetlen tulajdonságot kombinálhatunk, akkor bármilyen véges listát is kombinálhatunk.

Conjunction.finite\_scene Conjunction.lean 29

Egy véges számú jelöltvel rendelkező jelenetben, ha képesek vagyunk párban kombinálni a tulajdonságokat, akkor találunk egy jelöltet, aki egyszerre rendelkezik az összes tulajdonsággal.

Conjunction. finite\_equivalence Conjunction.lean 53

Ha minden jelenetnek van egy véges, nem üres szereplői, bármelyik két tulajdonság kombinálása egyenértékű bármelyik tulajdonság kombinálásával.

Conjunction.filled Conjunction.lean 67

Az ellentételezés csak olyan jeleneteket engedélyez, amelyek önkényesen nagy természetes számokat tartalmaznak. Minden ilyen jelenet valóban nem üres.

Conjunction.eventually Conjunction.lean 72

Ebben a példában egy tulajdonság minden jelenetben valakinek tartozik pontosan akkor, amikor minden szám egy bizonyos küszöbön túl van rajta.

Conjunction.jointly Conjunction.lean 89

Két küszöböt együtt is átléphetünk, így bármelyik két tulajdonság egyszerre teljesíthető.

Conjunction.none\_all Conjunction.lean 95

Minden jelölt számnak van egy küszöböt, amit nem sikerül átlépni, és valaki mindig átlépi.

Conjunction.finite\_only Conjunction.lean 101

A két tulajdonság kombinálásának szabálya akkor is érvényes, ha az összes tulajdonság kombinálása nem sikerül.

## 61

**Ugyanazt a színt látva és azonos személyt felismerve**

Ha a kérdések csak a jelvény színétől függnek, akkor minden jelenlévő csak egyféle olvasást adhat. Később ezen az oldalon minden nem üres listát engedélyezünk.

Resolution.image Resolution.lean 14

Ha csak egy olvasmány látható, akkor a kérdés a olvasmányról ugyanazt az eredményt adja, mint ha azt a tárgyra tennénk, amelyik a olvasmányt előállította.

Resolution.class\_only Resolution.lean 24

Minden látható elkerülhetetlen tulajdonság megléte olyan, mintha egy jelenetben mindenki ugyanazt olvasná, mint ez a tárgy.

Resolution.recovers Resolution.lean 39

Ha az adatok bármely két személyt megkülönböztetnek, az adatok alapján végzett vizsgálatok ugyanolyan erősek, mint az egyének közvetlen vizsgálata.

Resolution.blurred Resolution.lean 49

Két ember mindig ugyanaz a színű jelvényt viselve jelenik meg. Mindkettő szín szerint alkalmas, de egyiküknek sincs minden elkerülhetetlen tulajdonsága az egyéneknek.

Resolution.bare Resolution.lean 64

Engedje meg minden nem üres listát. Ha valaki a listán egy vagyont birtokol, akkor pontosan azt jelenti, hogy mindenki birtokolja.

Resolution.everybody Resolution.lean 74

Amikor minden nem üres lista engedélyezett, minden objektumnak megvan az elkerülhetetlen tulajdonsága.

Resolution. unavoidable\_person Resolution.lean 76

Ha minden nem üres lista engedélyezett, akkor valaki soha nem hiányzik pontosan akkor, amikor nincs senki más.

Resolution.no\_name Resolution.lean 85

Ha legalább egy jelenetet ellenőrizni kell, akkor az a tulajdonság, amit minden egyes átalakítás nem változtat meg, ami valakinek minden jelenetben megvan, mindenkinek kell, hogy legyen.

## 62

**A feltétel, hogy soha ne legyek távol**

Itt A függ B-től csak azt jelenti, hogy B jelen van, amikor A is. Amikor a megjelenések száma szigorúan növekszik, az új személy legalább egy extra jelenetben jelenik meg.

Support.chain Support.lean 19

Ha A nem létezhet B nélkül, és B nem létezhet C nélkül, akkor A nem létezhet C- nélkül.

Support.profiles Support.lean 22

Két ember függ egymástól, amikor a feljegyzések pont akkor egyeznek, jelenetről jelenetre.

Support.ground Support.lean 29

Minden jelenetben van valaki, és mindenki azoktól függ, akik jelen vannak minden jelenetben.

Support.prevailing Support.lean 36

Ha minden párnak megvan a közös függősége, azok az emberek, akiknek a megjelenése nem bővíthető, pontosan azok, akikre mindenki függ.

Support.climb\_from Support.lean 44

Ha minden tárgy megjelenése szigorúan meg lehet bővíteni, akkor bármely tárgytól kezdve végtelen emelkedő láncot építhetünk.

Support.either Support.lean 50

Ha minden párnak megvan a közös függősége, vagy valaki soha nem hagyja ki a jelenetet, vagy a kiválasztott tárggyal kezdhetünk, és a megjelenések sorát örökre kibővíthetjük.

Support.criterion Support.lean 62

Ha van egy jelölt, nincs üres jelenet és nincs végtelen bővítés, valaki mindig jelen van pontosan akkor, amikor minden párnak közös a függősége.

Support.one\_profile Support.lean 73

Ha valaki mindig jelen van, akkor az összes ilyen ember csak egy megjelenési mintát oszt meg.

Support.individuals Support.lean 80

Ha valaki mindig jelen van, az egyediség megköveteli, hogy a csoport bármely két tagja azonos legyen.

Support.collapse Support.lean 89

Tegyük fel, hogy valaki sosem hagy ki egy jelenetet. A jelenlétük garantálja mindenki jelenlétét, pontosan akkor, amikor mindenki mindig jelen van.

## 63

**A közös függőség vizsgálata költsége**

Az első két eredmény azt kérdezi, hogy mely listák tartják fenn az összes függőséget. Aztán kontrapéldákat adunk és modellt építünk, ahol bármilyen számú ember osztozik egy feljegyzésen.

Scenes.generated Scenes.lean 13

Az új listák, amelyek megőrzik a "ha A jelen van, B is jelen van" formájú szabályokat, pontosan azok, amelyek a jelenetek közös tagjai és az így kapott csoportok kombinációja által készülnek.

Scenes.robust Scenes.lean 25

Minden jelenetben valaki van, bárki, aki mindig jelen van, megjelenik minden nem üres új listán, amely megőrzi az eredeti függőségeket.

Scenes.unbounded Scenes.lean 34

Minden jelenetben a küszöb feletti számok jelennek meg. Minden párnak megvan a közös függősége, mégis a megjelenések halmaza örökké nőhet, és senki sem mindig jelen van.

Scenes.separated Scenes.lean 49

Hagyj két embert, hogy egyedül jelenjenek meg. A végtelen növekedés lehetetlen, de nincs közös függőség.

Scenes.common Scenes.lean 63

Válasszon ki egy nem üres csoportot, és tartsa őket jelen az egészben. Adjunk hozzá egy alkalmi látogatót. Mindkét kiegészítő feltétel továbbra is érvényes.

Scenes.exact\_copies Scenes.lean 83

Ezekben a példákban az emberek mindig jelen vannak, egy az egyhez, a kiválasztott csoporthoz, bármi is volt ez a csoport.

## 64

**Miért két bevitel egy harmadik személyt?**

Minden alkalommal egy személyt kell visszahozniuk ugyanabból a csoportból. A bemenetek cseréje megőrzi a választ, és mindenki átnevezi az egytől az egyig, és ennek megfelelően átnevezi a választ. Az operáció nem választ ki előre senkit.

Pairing.neither Pairing.lean 22

Ha a sorrend és a nevek nem nyújtanak előnyöket a szabály szerint, két különböző bemenet cseréje azt mutatja, hogy egyik bemenet sem lehet a válasz.

Pairing.no\_fourth Pairing.lean 34

Ha a válasz a két bemenettel kívül van, minden jelöltnek a kívülüknek meg kell egyeznie a válasszal.

Pairing.trio Pairing.lean 41

Két különböző bemenettel együtt a kimenettel már felsorolja a szabályoknak megfelelő teljes csoportot.

Pairing.size Pairing.lean 50

Két különböző objektum és egy olyan művelet, amely így tartja tiszteletben a cserét és a névváltoztatást, pontosan három objektum van.

Pairing.diagonal Pairing.lean 54

Ha kétszer is ugyanazt a tárgyat írjuk be, az egyetlen lehetséges eredmény maga a tárgy.

Pairing.value Pairing.lean 61

Egyforma bemenetek esetén adja meg a bemenetet. Különböző bemenetek esetén adja vissza az egyetlen maradt személyt.

Pairing.determined Pairing.lean 66

Ugyanazon csoporton legfeljebb egy egyszeri értékű művelet képes mindkét követelményt teljesíteni.

Pairing.recovers Pairing.lean 74

Párosítsunk egy bemenetet az első válasszal, és visszaszerzünk a másik eredeti bemenetet.

Pairing.nonassoc Pairing.lean 81

Több embernél a zárójelök megváltoztatása egy művelet sorozatban megváltoztathatja a választ, megváltoztatva azt, hogy melyik párt használjuk először.

Pairing.no\_anchor Pairing.lean 89

Még ha a névváltoztatás meg is tartja a teljes műveleti listát, akkor is elküldhetünk valakit, akit előre megnevezünk.

## 65

**Három emberből egy műveletre visszafelé dolgozunk**

Most pedig dolgozz visszafelé. Több emberrel, amiért szükség van erre a műveletre, logikusan egyenértékű azzal, hogy három emberre van szükség.

Cardinal.transport Cardinal.lean 9

Ha három különböző ember alkotja az egész csoportot, akkor is az, ha az egy-egy-névváltozás után.

Cardinal.any\_pair Cardinal.lean 19

Ha pontosan hárman vannak, válasszon két különböző embert. A harmadikat mindig meg tudjuk adni.

Cardinal.answer Cardinal.lean 25

Három emberrel a szabály vissza a bemenet, ha a két egyetért, máskülönben vissza a fennmaradó személy mindig egyedi választ.

Cardinal.construct Cardinal.lean 38

Egy pontosan három fős csoport mindig elfogadja a különleges műveletet, ami figyelmen kívül hagyja a rendet és nem részesíti előnyben a neveket.

Cardinal.exact\_three Cardinal.lean 59

Ha több ember van, egy ilyen művelet létrejöttét pontosan három ember létének feleljük meg.

Cardinal.unrestricted Cardinal.lean 62

Még az üres csoportot is bele kell foglalni. Egy ilyen egyedi művelet akkor létezik, ha legfeljebb egy, vagy pontosan három tag van.

Cardinal.few\_names Cardinal.lean 74

Használd a üres, nem és igen -t, hogy egy példát építs pontosan három lehetőséggel.

Cardinal.not\_two Cardinal.lean 78

Egyetlen egyszabású művelet sem teljesíti mindkét követelményt egy kéttagú csoporton.

Cardinal.independent Cardinal.lean 85

Két emberrel mindkét követelményt külön-külön kielégíthetjük, de egyetlen művelet sem kielégíti mindkettőt.

Cardinal.actual\_model Cardinal.lean 89

Egy konkrét modellben közös függőségek vannak, nincs végtelen növekedés, három ember mindig jelen van, és egy ilyen jellegű egyedi művelet.

Cardinal.single\_profile Cardinal.lean 100

Ha mindig több ember van jelen, és a művelet létezik, akkor egy megjelenési mintát kapunk, amit három ember oszt meg. Az emberek megkülönböztetve maradnak.

## 66

**Mi van, ha visszaküldünk egy listát?**

Egy lista több személyt is tartalmazhat. A két bemeneti elem tetszőleges átnevezéséhez és cseréjéhez szükséges követelményeket meg kell tartani. A végén csak egy választás kell.

Options.inclusive Options.lean 14

Ha mindkét bemenetet listázhatjuk a válaszként, nem adhatunk előnyöket sem a neveknek, sem a sorrendnek egy bármilyen méretű csoportban.

Options.inputs Options.lean 19

Egy adott pár esetében a csereügyleteket és a névváltást figyelembe vevő listának mindkét bemenetet, vagy egyiket sem kell tartalmaznia.

Options.outsiders Options.lean 25

Ugyanazon bemeneti pár esetében a listának a többi személyt is tartalmaznia kell, vagy egyiküket sem.

Options.four Options.lean 31

Minden pár tehát csak négy listát engedélyez, senki, a két bemenet, mindenki más vagy mindenki.

Options.single Options.lean 57

Ha a fair listában minden bevételi párban pontosan egy személy van, akkor egy egyszeri értékű műveletet tudunk visszaállítani, amely mindkét szabálynak megfelel.

Options.no\_input\_only Options.lean 66

Több emberrel a művelet nem választhatja mindig a választ a két bemenettel.

Options.no\_enlarging Options.lean 71

Ha már több ember van, és ez az egyoldalú választási művelet lehetséges, egy új objektum hozzáadása lehetetlenné teszi ugyanazokat a követelményeket.

## 67

**Tudjuk megadni a három ember nevét?**

Ha tudjuk, hogy ki tölti be a két szerep mindegyikét, ez nem csupán az első szerep előre történő azonosításához vezet. A páros művelet önmagában nem tudja megadni a második azonosítót.

Names.labels Names.lean 13

Három személyből álló sorrendet három különböző szimbólummal egytől egyig össze tudjuk egyeztetni.

Names.match\_three Names.lean 35

Ha egy teljes sorrendben van három listánk, csak egy módja van annak, hogy sorrendben párosítsuk őket.

Names.two\_anchors Names.lean 45

Ha két különböző név egyez a háromból álló két csoportban, a harmadik név és az egész összehasonlító tábla rögzítve van.

Names.one\_anchor Names.lean 59

Ha csak az első nevet találjuk meg, akkor két különböző módja van, hogy megkeressük a többieket.

Names.operation\_natural Names.lean 67

A szabályoknak megfelelő csoportok közötti bármely egy-egyre párosítás automatikusan megőrzi a műveletet.

Names.order\_matters Names.lean 75

Még akkor is, ha a műveletet meg kell őrizni, az első személy rögzítése két párosítást hagy, amelyek nem értenek egyet a másodikkal kapcsolatban.

## 68

**Gondoskodni magunkról és mindenki másról**

A további feltétel ugyanazt a eredményt igényli, akár csoportosítjuk az embereket, mielőtt listát készítenénk, vagy először készítjük a listát, majd egyesítjük a csoportokat. A listán való szerepelés egy példa a kapcsolatra.

Scope.renames Scope.lean 20

Ha a listák elkészítése minden egyes csoportok egyesítésének módjával összhangban van, akkor a nevek egyszerű megváltoztatása is megőrzi a szabályt.

Scope.test Scope.lean 25

Tedd az érintett személyt egy csoportba, és a többieket egy másikba. Ez a lista tagságát csak két csoport segítségével vizsgálja.

Scope.other Scope.lean 38

Ha a vizsgált személy eltér a listát készítőtől, minden csoport ugyanazt a megítélést adja, mint egy két személyes teszt.

Scope.two\_to\_one Scope.lean 43

Ha más személyt is lehet kiválasztani, akkor az adott személyt a listát készítővel össze kell foglalni, és a saját csoportját is fel kell venni a listára.

Scope.self Scope.lean 54

A két személyről szóló példa megmutatja, hogy valaki magára is vonatkozik-e. Még egy egyéni csoport is ugyanazt a döntést követi.

Scope.universal Scope.lean 70

Ha a listák mindig egyeznek az egyesülés után, ha valaki mást választasz, akkor az a szabály, hogy minden csoportban mindenki legyen.

Scope.classification Scope.lean 78

Pontosan háromféle szabály működik minden egyesülésnél. Ne válassz senkit, válassz csak magadat, vagy válassz mindenkit.

Scope.selfish Scope.lean 100

Ha csak magunkat soroljuk fel, minden csoportosítási tesztet átmentünk, és még mindig valaki kimarad egy kettős csoportból.

Scope.others\_fail Scope.lean 104

A listán szereplő személyek csak más személyek, nem ad előnyöket a nevek, de egyesítése nevek megváltoztathatja, hogy mely csoportok kerülnek kiválasztásra.

## 69

**Bármely számú meghívót kiadó személy**

Lehet, hogy végtelen sok bevitel pozíciója van, vagy egy sem. Egy személy több helyen is elhelyezkedhet. Még ha az emberek száma is változik, a csoportosítás előtt és után a listáknak meg kell egyezniük.

Lists.unnamed Lists.lean 20

Vegyen két tárgyat, ami nem ad néveket. Ha az egyiket választják, a másikat is.

Lists.extra\_copies Lists.lean 29

A külön címkével ellátott vizsgálat során, ha egy további tárgyat választanak, akkor a további tárgyak bármely számát is meg kell választani.

Lists.generic Lists.lean 40

Hogy ellenőrizze, melyik bemeneti pozíció kerül másolásra, egy névtelen személy összehasonlítás céljából olyan jól működik, mint bármely szám.

Lists.formula Lists.lean 58

A listát két tény alapján lehet rekonstruálni. Van köztük egy névtelen személy? Melyik bevitel pozícióját másoljuk?

Lists.classification Lists.lean 78

Az emberek listázásának egy módja, amely minden csoporthoz igazodik, vagy mindig mindenkit kiválaszt, vagy csak a pozíciók egy meghatározott csoportját másolja.

Lists.no\_accidental\_extra Lists.lean 96

A szabály kiválaszt valakit, akit soha nem neveztek meg legalább egy esetben, pontosan akkor, amikor mindig mindenkit kiválaszt.

Lists.unique\_positions Lists.lean 107

Ha a szabály mindig egy rögzített bevételi pozíciókat másol, akkor az adott beállítás egyedi.

## 70

**Mindenki válaszainak összefoglalása**

Az azonos típusú jelentés megismétlése nem változtatja meg a határozatot. Az igen-vagy nem szavazásnak tiszteletben kell tartania a nem üres csoport egyhangú megállapodását is.

Judgment.range\_test Judgment.lean 13

A határozat nem veszi figyelembe a ismételt jelentéseket, ha csak attól függ, hogy melyik jelentés jelent meg.

Judgment.mixed Judgment.lean 40

Ha valaki igenre, valaki nemre szavaz, az egyesítés ismétlésével az ügy egy igenre és egy nemre csökken.

Judgment.signs Judgment.lean 54

Az egyhangú jóváhagyás és az egyhangú ellenzék elutasítása már a küszöböt helyezte valahol egy igen és mindenki igennel való szavazása között.

Judgment.classification Judgment.lean 68

Ha egy igen és egy nem megy, egy igen elég. Ha veszítenek, csak egyhangú igennel megy.

Judgment.alternatives Judgment.lean 85

A két feltétel minden nem üres csoportban csak e két döntési módot hagyja fenn.

Judgment.some\_rule Judgment.lean 92

Minden alkalommal, amikor valaki igen mond, tiszteletben tartja mind a konszenzust, mind a megosztási ismétlődést. Egy szavazat mindkét irányban.

Judgment.all\_rule Judgment.lean 103

Ha azt kívánjuk, hogy mindenki igent mondjon, akkor mindkét követelésnek megfelel. Egy szavazat mindkét irányban veszít.

Judgment. reversal\_impossible Judgment.lean 114

Nem követelhetjük meg, hogy az összes válasz megforduljon, amikor az összes egyedi válasz megfordul, és egyidejűleg szabadon egyesíti az ismételt jelentéseket.

## 71

**Egy személyt keresünk a válaszokban.**

Itt megengedünk minden igaz-hamis kérdést egy tárgyról. A "Legalább egy tart-e?" kérdésben a választási lehetőségek listája bármilyen hosszúságú lehet.

Answer.order Answer.lean 18

A "legalább egy" kérdésre adott következetes válasz megköveteli, hogy elfogadjuk, bármi is következik az általunk elfogadott állításból.

Answer.pinpoint Answer.lean 33

Elfogadja „az A” és tiszteletben tartja a negációt és az implikációt. Minden válasz akkor egyezik azzal, hogy közvetlenül az A tulajdonságairól kérdezik.

Answer.identifiable Answer.lean 43

Ha egy teljes válaszcsomag A és B egyaránt, akkor ugyanaz a tárgy kell, hogy legyen.

Answer.exact\_point Answer.lean 46

A tagadás és a következtetés szabályai szerint, egy bizonyos kérdésre adott igen, amely csak egy személyt nevez meg, egyenértékű azzal, hogy egyedi módon azonosítja a képviselt egyént.

Answer.coverage Answer.lean 54

A tagadással és az önkényes "legalább egy" kérdésekkel való összhang az egyénről szóló legalább egy kérdésre igenre kényszerít.

Answer.representation Answer.lean 64

A válaszhoz kapcsolódó két követelmény teljesítése egyenértékű azzal, hogy pontosan egy olyan tárgyat találunk, amelynek tulajdonságai minden válaszhoz megfelelnek.

Answer.no\_privilege Answer.lean 75

Ha azt is megköveteljük, hogy a nevek felcserélése egyetlen választ se változtasson meg, pontosan egy elemnek kell lennie. A megfordítás is igaz.

Answer.diagonal Answer.lean 89

Minden tárgyhoz csak egy igen-vagy-nem kérdést rendeljünk. Kérdezzen minden egyes kérdést a saját tárgyáról, és fordítsa meg a választ. Ez egy hiányzó kérdést ad a listából.

## 72

**Átírás és belső számozás**

Az első négy eredmény az igen-vagy-nem válaszokat önkényes felmérésekre kiterjeszti. A következő hétben megnézzük, hány kérdést tudunk beleilleszteni egy táblába, ami minden objektumnak egy kérdésszámot ad.

Readout.recode\_iff Readout.lean 13

Az olvasások továbbításának módja pontosan tiszteletben tartja az összes későbbi átalakítást, amikor minden egyes fogadó pont mindig egy rögzített forrásból veszi az értékét.

Readout.reports Readout.lean 26

Az igen-vagy-nem válaszokat továbbító módszer tiszteletben tartja a tagadást és minden "legalább egy" kérdést pontosan akkor, ha egyedi forráslistából származik.

Readout.extend Readout.lean 39

Az igen vagy nem válaszokat tartalmazó ilyen szabály kizárólag a konverziót tiszteletben tartó, mindenféle olvasatra vonatkozó szabályra terjed ki.

Readout.reverse\_comp Readout.lean 63

A jelentés A-tól B-ig, majd C-ig megy. Ha vissza akarjuk követni az eredetét, kezdjük C-nél, átmegyünk B-n és A-nál végzünk.

Inside.fixed Inside.lean 13

Minden kérdésnek legyen saját tárgya, és változtassa meg a válaszokat ugyanazon szabály szerint. Ha a kapott kérdés is szerepel a táblázatban, a szabálynak legalább egy választ változatlanul kell hagynia.

Inside.smaller Inside.lean 18

Ha egy szabály minden választ megváltoztat, akkor a kérdés, amit a táblázat saját bejegyzéseiből építünk, az adott szabály segítségével hiányzik.

Inside.two\_answers Inside.lean 24

Két különböző válasz esetén egy kérdésszám nem terjedhet ki minden kérdésre.

Inside.capacity Inside.lean 35

A számolható tárgyak miatt egy ilyen belső táblázat pontosan felsorolja az összes kérdést, ha minden lehetséges válasz azonos.

Inside.cannot\_close Inside.lean 44

Tegyük fel, hogy egy belső táblázat felsorolja a kérdéseket egy zárva lévő osztályban. Az a kérdés, amelyre minden bejegyzésről a saját számáról kérdezik, szintén nem tartozik ebbe az osztályba.

Inside.self\_allowed Inside.lean 53

Mindenki megkérdezheti, hogy "Én vagyok az?" A nehézség abból fakad, hogy minden lehetséges kérdést bele akarunk illeszkedni a táblába.

Inside.outside Inside.lean 56

A kérdések maguk külső címkékként szolgáljanak, és minden kérdésnek legyen egy címkéje.

## 73

**Rögzítjük minden cselekvést**

A szabály minden olyan rendszerre vonatkozik, amelynek van kiindulópontja és cselekvési módja. A műveleteket megőrző fordításnak meg kell őriznie az eredményt. A kód szerint a legutóbbi cselekedet az első helyen van a listán.

Word.commutes Word.lean 25

Ha egy fordítás megőrzi, hogy az egyes műveletek mit tesznek, akkor a műveletek bármelyik sorrendjét követő fordítás is megegyező eredményt ad.

Word.universal Word.lean 31

Küldje az üres rekordot a kiindulási pontba, és tartsa tiszteletben az egyes lépéseket. Ez határozza meg, hogyan kell minden szekvenciát állapotaira fordítani.

Word.remembers Word.lean 39

A gépen, amely csak a cselekvéseket rögzíti, az üres rekord bármelyik sorrendjét követve, az a sorrendet fájlban hagyja.

Word.read Word.lean 44

Ha egy általános módszer egyszerűen végrehajt egy cselekvési sorozatot, akkor a felvevőn történő kipróbálás egyszerre felfedi a sorozatot.

Word.action Word.lean 47

Egy szabály, amely minden fordítást megőrző műveletet tiszteletben tart, egyenértékű egy egyedi, rögzített véges művelet-sorozat végrehajtásával.

Word.every\_word Word.lean 58

Minden előre rögzített véges sorozat valóban következetesen működik a gépeken.

Word.rename Word.lean 64

A regisztrátoron a műveletek átnevezése és az így kapott sorrend a bejegyzésről a bejegyzésre történő átnevezés után történik.

Word.only\_silence Word.lean 69

Legalább kétféle cselekvés esetén egy közös szabály, amely tiszteletben tartja a fordításokat, és nem támogatja a cselekvés nevet, csak az üres sorozatot végezheti.

Word.no\_labels Word.lean 82

Ha egyáltalán nincs másfajta cselekvés, a következetes módszer egyszerűen a kiindulóponthoz vezet.

## 74

**Bármilyen számú nap egy meghatározott tempóban**

Az első öt eredmény azt kérdezi, hogy az idő kiválasztásának egyetlen módja mindenhol működhet-e. A következő öt megjavítja a gépet és a kiindulópontot. Az értékek csak a teljes állapotoktól függnek, de változhatunk a tesztben.

Policy.clock Policy.lean 13

Próbáld meg egyszer egy természetes számokat számoló órát. Ez a szabály minden olyan szabályhoz megadja az egyedi, rögzített lépésszámot, amely tiszteletben tartja az összes lépéseket megőrző fordítást.

Policy.all\_numbers Policy.lean 23

A lépések minden rögzített, nem negatív egész száma megfelel ennek az egységességi követelménynek.

Policy.not\_forced Policy.lean 27

Mondj egy lépésszámot! Egy másik következetes szabály más számú lépést is igényelhet.

Policy.double Policy.lean 36

Átállni az egy-kettő összeadásától. A nulláról kezdve és ugyanazon számú lépéssel most kétszeres eredményre jutunk.

Policy.neutral\_pace Policy.lean 43

Ha még két lépés egyesítésének is meg kell őriznie az eredményét, akkor csak a kiindulópontot adja vissza.

Trace.test Trace.lean 20

Egy rögzített vizsgálat teljes rekordot eredményezhet, ha és csak akkor, ha az adott teljes állapot minden látogatása ugyanazt a választ adja.

Trace.unrestricted Trace.lean 30

Egy út minden egyes nap egy másik teljes állapotban történő látogatása esetén támogathatja az olvasások bármelyik rekordját.

Trace.single Trace.lean 43

A szabály és az útvonal alapján a korábbi megfigyelések pontosan akkor határozzák meg az értékeket, amikor már megfigyeltük az adott nap állapotát.

Trace.future Trace.lean 63

Miután a k résen keresztül megfigyeljük, pontosan tudjuk, hogy mikor tér vissza a következő rés a teljes állapotba, amit korábban láttunk.

Trace.reachable\_known Trace.lean 79

Két teszt ugyanazt a teljes rekordot adja, pontosan akkor, amikor minden egyes államba igazából bejártak.

## 75

**Egy lépéssel haladunk előre az időben.**

Ugyanazt a szabályt többször is alkalmazni lehet. A ismétlés azt jelenti, hogy egy teljes állapot ismét bekövetkezik. A kezdethez való visszatérés azt jelenti, hogy az állapot a nulla résen van.

Step.add Step.lean 17

Egy lépést megtesznek, aztán még egyet. Ugyanazt a pontot érjük el, mint amikor a kezdetektől egyenesen megcsináltuk a lépések számát.

Step.move Step.lean 22

Két azonos teljes állapotból ugyanazon számú további lépés megtétele ugyanolyan eredményt ad.

Step.push Step.lean 26

Egy fordítás, amely megőrzi az egyik lépést, megőrzi a kezdetektől számtalan egymást követő lépés eredményét is.

Step.count Step.lean 32

Kezdd nulláról és minden alkalommal egy-egyet adsz hozzá. Az olvasás megegyezik a megtett lépések számával.

Step.injective Step.lean 37

Ha egy lépés soha nem egyesíti a különböző állapotokat, akkor a lépések véges száma sem egyesíti őket.

Step.forward Step.lean 42

Ha egy teljes állapot ismétlődik, akkor minden, később elérett állapot is ismétlődik.

Step.no\_early\_repeat Step.lean 50

Ha a k résen lévő állapot soha nem tér vissza, akkor sem az a rés, sem bármely korábbi rés nem fordulhat vissza később.

Step.cycle Step.lean 58

Ha egy lépés soha nem egyesíti az állapotokat, az útvonalon bárhol történő ismétlés egyenértékű a kiindulási állapot visszatérésével.

Step.far Step.lean 68

Ha a kiindulási állapot egyszer visszatér, akkor minden határidőn túl visszatér.

Step.rare Step.lean 77

Amikor egy lépés soha nem egyesíti az állapotokat, a választott időben soha nem visszatérő állapot pontosan azt jelenti, hogy az egész út mentes az ismétlésektől.

## 76

**Újra megjelenik és újra eltűnik.**

Kezdjük az igen, majd a nemmel az 1 és a k részek között. Ha egy eredmény megköveteli, hogy a feljegyzés lehetséges legyen, ezt a feltételt egyértelműen meg kell adni.

Again.earliest Again.lean 24

Egy kezdeti igen és k nem válasz egy sorban, egyik k rés sem lehet a kezdő állapot.

Again.minimal Again.lean 31

Amíg a kezdő állapot távol marad az megszakítás alatt, a igen csak a kezdő állapotban reprodukálja a rekordot.

Again.admissible Again.lean 33

A kezdeti igen, amelyet k nem válasz követ, akkor lehetséges, amikor a gép a meghúzódás során elkerüli a kezdő állapotot.

Again.at\_time Again.lean 38

A feljegyzések alapján minden engedélyezett teszt igent mond egy bizonyos időpontban, pontosan akkor, amikor a gép visszatér a kezdő állapotba.

Again.infinitely Again.lean 47

Ha a kezdő állapot igent mond és visszatér, akkor lesz egy későbbi igen, bármennyire is várunk.

Again.weak Again.lean 52

A megszakítás lehetséges feljegyzése esetén minden engedélyezett vizsgálatnak pontosan akkor kell ismét igent mondania, amikor a kezdő állapot megismétlődik.

Again.often\_iff Again.lean 60

Ugyanezen feltételezés alapján az újabb igenre vonatkozó feltételek a későbbi, határidőn túl történő igenre vonatkozó feltételeket is biztosítják.

Again.after\_loss Again.lean 65

Minden olyan vizsgálat, amely igen-nel kezdődik, és egy lépést sem ad, pontosan akkor kell ismét igent mondania, amikor a kiindulási állapot megismétlődik.

Again.relapse Again.lean 75

Ha a megszakítás legalább egy időtartamig tart, és a kezdeti állapot megismétlődik, a nem válasz minden határidőn túl megismétlődik.

Again.incompatible Again.lean 85

Ha egy nem nemet jelenthet minden határidőn túl, nincs olyan idő, amelyről a válasz örökké igen marad.

Again.no\_law Again.lean 90

Egy szabály és a pozitív hosszúság lehetséges megszakítása önmagában nem kényszeríthet minden rögzített tesztet, hogy végül örökre igent mondjon.

Again.split Again.lean 97

Vagy minden engedélyezett teszt ismétlődően igennel zárul, anélkül, hogy az igen maradna, vagy valamely engedélyezett teszt soha többé nem mond igent.

## 77

**A megszakítás utolsó napján fennálló állapot**

Az 1-től a k-ig a nemet, és azután az örök igent. A pozitív k esetében a legutóbbi no állapot határozza meg, hogy ez az olvasás lehetséges-e.

Restoration.unpack Restoration.lean 14

Egy naptár, amely igen-vel kezdődik, több szünetet tart, és aztán igen-nek marad, egyaránt megszakad, és végül folytatódik.

Restoration.forbid Restoration.lean 21

Ha egy állandó igen végül is követte az megszakítást, a teljes állapot a végső rés soha nem térhet vissza.

Restoration.optimistic Restoration.lean 32

Ha az utolsó állapot soha nem tér vissza, akkor kizárja a megszakítás alatt meglátogatott összes államot. Aztán minden egyes rés a következőtől kezdve igen.

Restoration.pessimistic Restoration.lean 44

Ugyanezen feltétel mellett, ha csak a kezdő állapotot számítjuk igennek, akkor a naptárban csak egy igennel van a nullás résen.

Restoration.criterion Restoration.lean 54

Legalább egy egymást követő nem után a meghatározott napon a végleges helyreállítás akkor lehetséges, amikor a megszakítás végső állapota soha többé nem fordul elő.

Restoration.eventual Restoration.lean 60

Ha egy olvasás végül véglegesen helyreáll a megszakítás után, van egy olvasás, amely véglegesen helyreáll, amint a megszakítás véget ér.

Restoration.alternatives Restoration.lean 67

Ha a folyamat végleges helyreállítása lehetséges, ugyanaz a szabály lehetővé teszi a további olvasást, amely a megszakítás után soha többé nem mond igen.

Restoration. never\_compelled Restoration.lean 76

A lehetséges megszakítás esetén a szabály önmagában nem képes minden olvasást azonnal és tartósan helyreállítani.

Restoration.all\_lengths Restoration.lean 81

Ha egy lépés soha nem egyesíti az állapotokat, és egy rekord a tartós helyreállítás után lehetséges egy pozitív megszakítás, akkor minden rekord lehetséges.

Restoration.shorter Restoration.lean 85

Ha hosszabb megszakítás után lehetséges a tartós helyreállás, akkor a különböző mutatók rövidebb megszakítást is eredményezhetnek.

Restoration.boundary Restoration.lean 89

A nullás hosszúságú megszakítás esetén egyetlen állóképes pont állandó igent adhat. Nem kell többé az utolsó állam, hogy távol maradjon.

## 78

**Teljes állapotok számolása**

Csak a kiválasztott kiindulási ponttól ténylegesen elérhető különböző állapotokat számolja. Az azonos adatok különböző államokból érkeznek különböző napokon.

Size.count\_bound Size.lean 14

A különböző állapotok sorozatát tartalmazó listának legalább akkora hosszúnak kell lennie, mint a sor.

Size.segment Size.lean 28

Ha az út egy szakaszaiban az állapotok mind különbözőek, akkor az egész út számításának bármely felső határának legalább az út hosszának kell lennie.

Size.grow Size.lean 35

Az állam számának érvényes felső határa akkor is érvényes, ha megnöveljük.

Size.collision Size.lean 39

Ha legfeljebb n állapot érhető el, legalább két rés a nullától az n-ig már osztozik egy állapotban.

Size.forced\_cycle Size.lean 47

Véges számú elérhető állapot esetén, és egyetlen lépésben nincs egyesülés, a kiindulási állapotnak meg kell ismétlődnie.

Size.two\_signs Size.lean 51

Egy ilyen véges rendszerben, ha egyszer egy igen helyét ad egy nemnek, mindkét olvasás megismétlődik a jövőben.

Size.minimum Size.lean 57

A k egymást követő résszak megszakítása után a tartós helyreállításhoz legalább k plusz 2 teljes állapot szükséges.

Size.merging Size.lean 61

Ha véges számú elérhető állapot állandósult helyreállítást eredményez, a lépcsőfunkció nem lehet egy az egyhez az egész állapotterületen.

Size.autonomous\_cover Size.lean 68

Ha a j rés megismétli a korábbi állapotot, azután nem jelenik meg új állapot. Legfeljebb j állapotot látunk.

Size.exact\_cap Size.lean 81

Egy n-es határ minden elérhető állapotot lefedi, ha és csak ha valamelyik állapot már megismétlődik az első n plusz 1 részekben.

## 79

**Mit tud nekünk a jövőről egy véges minta?**

Legyen k a soron következő nem válaszokat és m a soron következő igen válaszokat, amelyeket később láttunk. Hacsak nem mondunk mást, legalább egy igent láttunk az elszakítás után.

Window.from\_forever Window.lean 15

Ha a kezdeti válasz igen, és az összes szünet után igen, akkor az egész naptár megfelel a célmintának.

Window.across Window.lean 27

Miután észleltük a helyreállítást, a teljes állapot az megszakítás bármelyik részen eltér a mintában lévő minden későbbi állapottól.

Window.loop Window.lean 42

Ha a teljes állapot megismétlődik az igen válasz futása alatt a helyreállítás után, a válasz örökre igen marad.

Window.cost Window.lean 58

A k egymást követő nem válasz, amelyet m egymást követő igen válasz követ, a későbbi nemhez legalább k plusz m teljes állapot szükséges.

Window.guarantee Window.lean 66

A megfigyelhető helyreállítási időszak pozitív mértéke esetén a k plusz m alatt szigorúan meghatározott felső határ állandó helyreállítást biztosít.

Window.universal Window.lean 70

Ez a szigorú egyenlőtlenség minden olyan gépre érvényes, amit meghatároztunk. Nem kell vezeték-diagram egy adott géphez.

Window.three\_observations Window.lean 73

Legfeljebb négy államban, két nap nem, amit egy igen követ a harmadik naptól az ötödikig, garantálja, hogy azután is mindig igen.

## 80

**Egy forgó tárcás és egy megálló számláló**

Az egyik példa ismét sötétedik, közvetlenül a minta befejezése után. A másik azután is égve marad. Megmutatják, mennyi ideig kell nézni, és hány államban kell elkészíteni a felvételt.

Wheel.position Wheel.lean 14

A tárcás egyszerre egy pozícióval halad előre. Oszd meg a teljes lépésszámot a pozíciók számával, és a maradék megmondja, hol vagyunk.

Wheel.wheel\_size Wheel.lean 21

Egy pozitív számú pozícióval rendelkező tárcás látogatja meg őket. A fedélzetet lefedő határnak legalább a pozíciók számát kell megegyezni.

Wheel.sample Wheel.lean 32

Egy k plusz m pozícióval rendelkező tárcsával kezdetben igen, majd k nem válasz, majd m igen válasz.

Wheel.fails\_next Wheel.lean 48

A következő napon az utolsó ismert igen után ez a tárcsázó visszatér a nemre.

Wheel.sharp Wheel.lean 54

A pozitív k és m esetén a minta azóta minden engedélyezett gép esetében pontosan akkor garantálja a "igen"-t, amikor a felső határérték k plusz m alatt van.

Wheel.stops Wheel.lean 64

Egy másik számláló egyszerre egy pozícióval halad előre, és örökre megáll a k plusz 1 pozícióban.

Wheel.lasts Wheel.lean 71

Ez a megállás számláló teljes rekordot ad pontosan k sötét résből, amit a "igen örökre" követ.

Wheel.hold\_size Wheel.lean 78

A nulláról kezdve és a végén megállva csak k plusz 2 állapotot vesz igénybe az egész útvonalon.

Wheel.attainable Wheel.lean 81

Legalább egy sötét résszel, van egy példa a tartós helyreállításra pontosan akkor, ha legalább k plusz 2 állapotot engedünk meg.

Wheel.twin Wheel.lean 88

A tárcás és a megállásszámláló minden résen a megfigyelések végéig egybeesik. A következő részen az egyik sötétedik, a másik megvilágítva marad.

Wheel.threshold Wheel.lean 104

A négy állam határértéke mellett a harmadik és a negyedik nap nem elég. Az ötödik napig elég, hogy "igen"-t mond.

Oldalak · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Következő bejegyzés · 81](book-3-3.md#81)

[Olvasási útmutató](README.md) · [Olvasd együtt (5)](lessons.md) · [Bibliai részek (66)](scripture.md) · [Bibliai kérdések (265)](questions.md) · [Amit feltételezünk (144)](premises.md) · [Mit következtethetünk (49)](claims.md)
