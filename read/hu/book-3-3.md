# Credo · 3 · A lét belső szerkezete · 81–92

[Olvasási útmutató](README.md) · [Olvasd együtt (5)](lessons.md) · [Bibliai részek (66)](scripture.md) · [Bibliai kérdések (265)](questions.md) · [Amit feltételezünk (144)](premises.md) · [Mit következtethetünk (49)](claims.md)

Magyar · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Nyelvi index](../../LANGUAGES.md)

> Ezt a szöveget számítógép fordította, és hibákat tartalmazhat. Hasonlítsd össze ezt a fordítást az eredetivel, mielőtt tanítanál belőle. Az angol szöveg ott jelenik meg, ahol fordítás hiányzik.

Ez a olvasókiadás követi az eredeti oldalszámokat. Ellenőrizd az eredeti dokumentumot diagramok, képletek és kísérletek tekintetében.

Oldalak · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**A lehetetlen minták kizárása**

Elég erős előfeltevés lehet, hogy lehetetlen megfelelni. Azt is ellenőrizzük, hogy legalább egy gép képes ezeket az értékeket kiszámítani.

Evidence.sample\_of\_pattern Evidence.lean 11

Vegyél egy teljes naptárat, ami az enyém marad a gyógyulás után is. Minden véges rész kezdettől fogva megfelel a megfelelő megfigyelési követelményeknek.

Evidence.possible Evidence.lean 14

Pozitív k és m esetén a legkisebb határ, amely lehetővé teszi a mintát, k plusz az m és 2 kisebb értéke.

Evidence.useful Evidence.lean 28

Ahhoz, hogy a minta lehetséges legyen, és a tartós visszanyerés garantált legyen, a határértéknek legalább k plusz 2 és szigorúan kisebbnek kell lennie, mint k plusz m.

Evidence.least\_days Evidence.lean 33

Tegyük fel, hogy az ismert felső határ n legalább k plusz 2. A legrövidebb igen válasz, ami garanciát ad, pontosan n mínusz k plusz 1 nap.

Evidence.every\_cut Evidence.lean 48

Bármennyi egymást követő igen válasz is van, amíg k plusz m állapotok megengedettek, akkor is van egy ellentételezés a garanciának.

Evidence.four Evidence.lean 53

Négy államban mind a két, mind a három napos "igen" futam lehetséges. Csak a hosszabb garantálja a tartósságot.

## 82

**Egy egész számú óra, amit visszafelé futtathatunk.**

Az óra minden lépés után egy-egyet ad. A nullát rögzíti, és megőrzi mind a lépést, mind a kiindulási pontot. Csak az azonosító funkció marad. Még mindig megváltoztathatjuk a tesztet az óra olvasására.

Shift.reversible Shift.lean 16

Az egészszám-vonal minden lépésénél eggyel hozzáadás sosem egyesíti az állapotokat, és minden pozíciónak van elődje.

Shift.forwards Shift.lean 19

Kezdjük a nullával az egész számsoron és adjunk hozzá egyet minden nap. A nap száma akkor megfelel a teljes számnak.

Shift.unbounded Shift.lean 26

Az egész számú óra mindig friss állapotban van. Nincs véges határ, ami lefedné a elérhető állapotát.

Shift.commutant Shift.lean 32

Minden olyan függvény az egész számú órától önmagához, amely megőrzi a lépését, az egész vonalat egy meghatározott távolsággal elmozdítja.

Shift.rigid Shift.lean 55

Ha a nullát is rögzítjük, akkor a váltás is nullának kell lennie. Minden pont ott marad, ahol van.

Shift.without\_origin Shift.lean 60

A kijelölt kiindulási pont nélkül, egy minden lépés megőrzésével módosítatlan tulajdonság ugyanazt a választ ad bármelyik két pontban.

Shift.template Shift.lean 70

Egy egész számú óra és egy rögzített teszt bármilyen választott hosszúságú megszakítást eredményezhet, amelyet állandó igen követ.

Shift.alternative Shift.lean 77

Egy másik teszt beleegyezik a végtelen múltban az utolsó megszakítás napjáig, és aztán soha többé nem mond igent.

Shift.any\_horizon Shift.lean 91

Válasszon egy utolsó megfigyelési napot. Mindig átválthatunk egy olyan tesztre, ami egész nap megfelel, és azután azonnal eltűnik.

Shift.unforced Shift.lean 103

Állítsd be az egész számú órát és a kiindulási pontot. Csak a teszt megváltoztatásával bármelyik naptár nulláról kezdődhet.

## 83

**Titkos információk a kezdetektől**

Ugyanaz a fordítható lépés és ugyanaz a rögzített vizsgálat. Ezúttal a kiindulási állapot egy olyan kapcsolót tartalmaz, amit a korábbi mérések még nem fedtek fel.

Hidden.orbit Hidden.lean 18

Egy olyan állapotban, amely kapcsolót tartalmaz, egy lépés csak az időt változtatja meg. A kapcsoló ott marad.

Hidden.reversible Hidden.lean 20

Még ha a kapcsoló is teljes állapotban van, akkor is visszakövethetjük minden lépést.

Hidden.state\_at Hidden.lean 25

Kezdjük a kapcsolóval egy pozícióban. Bármilyen számú nap elteltével elérjük a megfelelő dátumot, a kapcsoló változatlanul.

Hidden.twin Hidden.lean 33

Mindkét kapcsoló beállítása a múltban az utolsó megszakítás napján át egyezik. Az egyikük utána örökre igent mond, a másik pedig soha többé nem mond igent.

Hidden.both\_gaps Hidden.lean 50

Mindkét kiindulópont valóban illik az eredeti igenhez és a következő megszakításhoz. A feltételezések megegyeznek.

Hidden.two\_outcomes Hidden.lean 54

Ugyanazon szabály és teszt alapján az egyik kiindulási pont végül örökre igent mond, míg a másik soha nem mond még egy igent.

Hidden.same\_full\_state Hidden.lean 61

Ha a teljes állapotok két alkalommal valóban megegyeznek, akkor az egyenlő számú további lépés után mért értékek is megegyeznek.

Hidden.externally\_distinct Hidden.lean 67

Egy fordítás sem tudja megőrizni mind a napi lépést, mind az olvasást, miközben az első kiindulópontot a másodikra helyezi.

## 84

**A két út kombinációjának alsó határa**

Egy naptár állandóan időben helyreáll. Egy másik a vágáson át beleegyezik, de később nem tud egyezni. Számold össze a két út által meglátogatott különböző államokat.

Diverge.mismatch Diverge.lean 16

Ha két rekord egy gépen ugyanúgy kezdődik, egy korábbi sötét rés nem oszthatja meg állapotát egy későbbi megfigyelett résszel a másik úton. Az első pozíció esetén figyeljünk a következő olvasatra is.

Diverge.bad\_segment Diverge.lean 34

A későbbiekben elbukó úton minden állapotnak nullától az utolsó ismert igenig, kivéve, külön kell lennie.

Diverge.aligned Diverge.lean 41

Ha az útvonalak egy időben találkoznak, vagy a meghibásodó út túl hamar csatlakozik a másik útvonal állandó szakaszához, akkor nem tudnak a szükséges mértékben elválni.

Diverge.apart Diverge.lean 53

Az első k plusz 2 állapotok egyike sem osztható meg a másik k plusz m állapotokkal.

Diverge.cost Diverge.lean 63

Összeadjuk a két szétválasztott állapotot. Egy gépen legalább kétszer kell lennie k plusz m plusz 2 állapotnak.

## 85

**Egy gép képes két jövőre?**

Ugyanaz a vonal egy végpontjával, két kiindulópontjával és egy sor értékével. Ha legalább egy jelet látunk a gyógyulásról, az számít.

Common.offset Common.lean 17

Két mutató ugyanazon az egyenes vonalon haladjon. A vezető mutató a k plusz m résen kezdődik és az utolsó résen áll meg.

Common.persistent Common.lean 27

A vezető kiindulási ponttól pontosan k sötét réset kapunk, amelyet állandó fény követ.

Common.early Common.lean 36

A lemaradó kiindulási ponttól az értékek megfelelhetnek az első útvonalnak a mintában, feltéve, hogy már észleltünk némi helyreállítást.

Common.extinguished Common.lean 45

Egy szög az utolsó megfigyelés után, a végső mutató megint nemet ad.

Common.witness Common.lean 53

Ugyanazon szabály és értelmezés alapján, ez a két kiindulási pont valóban megadja a szükséges nézeteltérést.

Common.budget Common.lean 62

Egy sor, amin kétszer k plusz m plusz 2 állapot van, mindkét útnak van helye.

Common.sharp Common.lean 72

Miután megfigyeljük a helyreállítást, egy megosztott gép pontosan akkor hozhatja létre ezt a nézeteltérést, ha legalább kétszer k plusz m plusz 2 állapotban van.

Common.against\_known Common.lean 78

Tegyük fel, hogy tudjuk, hogy egy kiindulási pont tartós helyreállítást eredményez, és az államok száma a nézeteltérés küszöbénél csökken. A mintához igazodó másik kiindulási pontnak is be kell illeszkednie az egész naptárba.

Common.seven\_or\_eight Common.lean 85

Két nap nem, majd két nap igen, hét közös állam nem tud mindkét jövőt befogadni. Nyolc lehet.

## 86

**Ha még nem láttunk egyetlen felépülést**

Az m egyenlő nullával külön kell kezelni. Az előző oldalon a konstrukcióhoz pozitív m kell.

Before.disjoint Before.lean 9

Mielőtt észlelnénk a helyreállítást, a másik út első két része sem oszthatja meg az első k plusz 2 állapotot, amit a állandó út igényel.

Before.cost Before.lean 32

Számold össze a két kiindulási pontot. Ez az érthetetlenség legalább k plusz 4 teljes állapotot igényel.

Before.on\_time Before.lean 62

A másik példában a nulláról kezdve időben eljutunk a végponthoz, és ott hagyunk.

Before.waits Before.lean 72

A második mutató a k plusz 2 résen kezdődik, és először egy speciális várakozási résbe mozog.

Before.range Before.lean 77

Ha a második mutató nem szabadul fel, az első lépés után a várakozási résen marad.

Before.later Before.lean 87

Ha elengedik, a második mutató egy lépéssel később csatlakozik az eredeti útvonalhoz a végponthoz.

Before.different Before.lean 98

A két beállítás a második mutató számára vagy nem ad több igent, vagy egy nappal később tér vissza, mint tervezték.

Before.witness Before.lean 110

Mindkét példa a nézeteltérés, egy nap késéssel és egyáltalán nem visszatér, csak k plusz 4 államot használ.

Before.zero\_boundary Before.lean 139

Mielőtt bármiféle helyreállítást látunk, a pontos alsó határ egy modell számára, ahol nem egyeznek meg, k plusz 4.

Before.all\_lengths Before.lean 147

Az első új igen előtt az alsó határ a k plusz 4. Miután új igenet látunk, kétszeres k plusz m plusz 2 lesz.

## 87

**Minden olvasás mostantól**

Egy gépen van egy kiindulópont, egy lépés és egy teszt az olvasásához. Két állapot megkülönböztethető, ha különböző értékeket adnak egy jövőbeli napon.

Observer.suffix Observer.lean 27

A rögzítés újra kezdődik az n lépés után elért állapotban. Az eredeti feljegyzés n-es résszel kezdődő részét olvassuk el.

Observer.shift Observer.lean 32

Lépj egy lépést egy adott állapotból, és kezdj el olvasni. Ez pont az első bejegyzést hagyja el az eredeti feljegyzésből.

Observer.preserves Observer.lean 38

A lépéseket és az olvasásokat megőrző fordítás minden jövőbeli olvasást is megőrz minden állapotból.

Observer.agreement Observer.lean 44

Hasonlítsuk össze a kiindulási pontokat is, és a teljes naptár a fordítás előtt és után is egyezik.

Observer.route Observer.lean 48

A kezdet és a lépés megőrzése a két fél által minden nap meglátogatott teljes államokhoz igazodik.

Observer.one\_route Observer.lean 52

Ha minden állapot kezdettől elérhető, akkor legfeljebb egy fordítás képes megőrizni a kiindulópontot, a lépést és az olvasásokat.

Observer.into\_reduced Observer.lean 58

Tegyük fel, hogy mindkét oldalon minden állapot elérhető, és a jövő megkülönbözteti a befogadó oldalon lévő állapotokat. Az azonos feljegyzések egyedülálló fordítást adnak, amely az egész rendszert lefedi.

## 88

**Hogyan lehet eltávolítani azokat a különbségeket, amelyeket nem látunk?**

Minden egyes állapotot helyettesítsünk egy teljes jövőbeli rekordgal, ami ott kezdődik. A különböző feljegyzések megadják a szükséges megkülönböztethető állapotok minimális számát, bár néhány belső állapot rejtve maradhat.

Minimal.reconstruction Minimal.lean 10

Két gép, aminek minden redundáns állapota eltávolított, pontosan ugyanazt a rekordot adja, amikor az egész struktúrájuk egyedi egyezésre talál.

Minimal.path Minimal.lean 34

A naptár többi részét vegyék államokként. N lépés után a n résszel kezdődik a rész.

Minimal.actual Minimal.lean 44

A maradék részekből egy gép épül, amely napról napra felolvassa az eredeti naptárat.

Minimal.reduced Minimal.lean 50

Mindegyik rész elérhető, és bármely két különböző rész valamikor eltérő olvasást ad.

Minimal.compress Minimal.lean 62

Ha az eredeti gép minden állapota elérhető, van egy egyedi módja annak, hogy a gépre térképezzük, csak megkülönböztethető folytonosságokat tartva.

Minimal.tails Minimal.lean 67

A csökkentett gépnek legfeljebb n állapota van pontosan akkor, amikor az első n plusz 1 folytatások közül kettő egyezik.

Minimal.lower Minimal.lean 74

Az azonos naptárat előállító gép elérhető állapotainak minden felső határának meg kell fednie a csökkentett gép állapotainak számát.

Minimal.exact\_memory Minimal.lean 79

Képesek vagyunk előállítani a naptár legfeljebb n állapotban? Csak ellenőriznünk kell, hogy a lehetséges folytatásokból épített szabványos gép illik-e a határon belül.

Minimal.price Minimal.lean 86

A k pozitív k szorzó sötét rés után történő tartós helyreállításhoz a csökkentett gépre pontosan k plusz 2 állapot szükséges.

Minimal.invisible Minimal.lean 95

Ugyanaz a naptár véges sorban jöhet, vagy egy egész számú órából, ami új pozíciókat látogat el örökre.

## 89

**Milyen nyomot adhat nekünk a naptár a személyazonosságra?**

Az első helyzetet már függetlenül azonosították. A második keresés során különbséget tegyünk a csak egy véges mintát vizsgáló tesztelés és az előre ismert, hogy valaki illik az egész naptárba.

Identify.source Identify.lean 14

Ha az első személy ismert egyezésének rögzítettnek kell maradnia, a különálló második pozíció forrásának más képzett személynek kell lennie.

Identify.one\_match Identify.lean 19

Három a két oldalon, és az első már azonosított, az egész meccs egyedülálló, pontosan akkor, amikor csak az egyik a másik kettő minősül.

Identify.detect Identify.lean 48

Ha minden útvonal kevesebb állapotot használ, mint a megfigyelési küszöbérték, akkor a mintát áthaladó egy jelölt egyenértékű egy egyedi egyezéssel, amely megfelel a teljes naptárnak.

Identify.known\_source Identify.lean 56

Tegyük fel, hogy már tudjuk, hogy egy személy illik az egész naptárba, és a kettőnek együtt túl kevés állása van, hogy elrejtsék a nézeteltérést. Csak az a személy adja át a mintát.

Identify.zero\_known Identify.lean 63

Ha még nem látjuk a gyógyulást, de pontosan tudjuk, hogy egy személy megfelel, a k plusz 4 állapot alatti kombinált szám is lehetővé teszi, hogy azonosítsuk azt a személyt a mintából.

Recognition.fits Recognition.lean 16

Adja meg a két jelöltnek ugyanazon rendszerben a kiindulási pontokat. Most használhatjuk a kombinált határokat két útvonalra a három személyes példában.

Recognition.distinguishes Recognition.lean 25

Egy pár különböző úton pontosan egy személy illik az egész naptárba, de a véges minta nem tudja azonosítani ezt a személyt.

Recognition.sharp Recognition.lean 39

Ha pontosan tudjuk, hogy egy személy illik a teljes rekordhoz, a pontos állapotkötés, amely véges megfigyelések által garantálja az azonosítást, attól függ, hogy már láttuk-e az első helyreállítást.

Recognition.demo\_small Recognition.lean 58

A bemutató során a pályán bármely személy kiindulási pontja legfeljebb négy teljes állapotot lát.

Recognition.demo\_sample Recognition.lean 68

Csak az egyik a másik két ember a demonstrációban nemet mond az első két napban, és igen a harmadik naptól az ötödikig.

Recognition. demo\_identifies Recognition.lean 75

Ebben a példában, az első személy és egy különálló második pozíció esetén a véges minta meghatározza a mérkőzések egyedi érvényes táblázatát.

## 90

**Az eredeti művelet az előző kötetben és a 8. számlán**

Az alábbi összehasonlítások az első két könyvet külön importálják. Itt összehasonlítjuk a könyvben szereplő egyértékű műveletet a korábbi generáló rendszerrel, és megkérdezzük, hogy a művelet egyedül képes-e három nevet rendezni.

Calibration.number Comparison.lean 14

A két könyv „három embert” pontosan másképp fejezi ki. Az egyes részek ellenőrzése azt mutatja, hogy a kifejezések egyenértékűek.

Calibration.generation Comparison.lean 23

A korábbi könyvben szereplő tükröződő és generáló feltételek elegendőek ahhoz, hogy a párosítási művelet megfeleljen a könyv cserére és önkényes átnevezésre vonatkozó követelményeinek.

Calibration.all\_choices Comparison.lean 37

Vegyük a műveletet ebben a könyvben, és válasszunk ki két különböző embert, mint kiindulópontot és a megfelelőjét. Képesek vagyunk egy olyan rendszert készíteni, ami megfelel a korábbi generációs feltételeknek.

Calibration.forget\_origin Comparison.lean 50

Több emberrel, tegyük félre a korábbi kiindulási pontot és a gondolkodást. A maradék művelet feltételei pontosan a mi két szabályunk.

Calibration.built\_in Comparison.lean 60

A korábbi értelmezés definíciója szerint magában foglalja a termelési feltételeket is. A működés automatikusan megfelel az új szabályoknak.

Calibration.eight Comparison.lean 63

Az előző könyv 8. pontja azt mondja, hogy az Atya, Jézus és a Szentlélek különbözőek, és együttesen mindhárom személynek felelnek meg.

Calibration.named\_points Comparison.lean 67

A 8. pontban megadott szerepek alapján az eredeti művelet alkalmazása az Atya és Jézusra a maradék személyt adja.

Calibration.every\_eighth Comparison.lean 76

Ha megmondjuk, melyik két személy az új modellben egyezik az Atyával és Jézussal, a harmadik egyezés és az egész asztal egyedi.

Calibration.no\_second Comparison.lean 82

Csak az apát azonosítja, és két találat megőrzi az egész műveletet. Az egyik egy adott személyt hasonlít Jézushoz, a másik pedig nem.

## 91

**A napi értékek a 17. pontban**

Csak hasonlítsuk össze a korábbi modellben lévő oszlopot, amely a halál napjától számolja fel az emberi életet. Az értelmezés már azt is megköveteli, hogy az élet folytatódjon a felépülés után.

Calibration.Days.clock Comparison.lean 100

A halál napját számolja első napnak. Hozzáadunk egy kezdeti igen-t a régi feljegyzéshez, és egy igen-t a harmadik naptól kezdve, hogy az új mintát kapjuk.

Calibration. Days.projection Comparison.lean 115

A korábbi kötet 17. pontjával és mind a 31 pontot tartalmazó mintával összhangban lévő oszlopban az első igen hozzáadása a harmadik napon pontosan megkezdődő igen válaszokat ad megszakítás nélkül.

Calibration. Days.admissible Comparison.lean 121

Néhány rögzített teszt pontosan egyeztetheti a korábbi modell naptároszlopát a nulla nappal, amikor a második nap teljes állapota soha nem fordul elő.

Calibration.Days.same\_law Comparison.lean 128

Ha a két kezdeti "nem" nap lehetséges, a rögzített szabály még mindig nem kényszerítheti minden engedélyezett vizsgálatot a 17. ponthoz tartozó naptárba.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Ha egy lépés soha nem egyesíti az államokat, és a naptárban megtaláljuk a nulla napot és a 17. elemet, akkor nincs véges felső határ, amely lefedné az államokat.

Calibration. Days.hidden\_state Comparison.lean 139

Ugyanazon szabály és vizsgálat alapján két kapcsoló beállítása azonos korábbi rekordokat ad. Az egyik megfelel a 31 elemet tartalmazó modell naptárának. A másik még a 17. számú naptárban sem szerepel.

Calibration.Days.enough Comparison.lean 148

Legfeljebb négy állapotban, az ötös napon átadva a mintát, mind a 31 elem modelljét kapjuk, ami megfelel ennek az oszlopnak.

Calibration. Days.insufficient Comparison.lean 152

A négy pozíciójú, a harmadik és a negyedik napon égő lámpával rendelkező tárcát nem lehet a korábbi 17. pont egész naptárára elhelyezni.

Calibration. Days.arbitrary\_length Comparison.lean 160

Az állapotokhoz nem kötve, a megfigyelt igen válaszok bármely véges sorozata két folytatást tesz lehetővé. Az egyik megfelel a oszlopnak, a másik nem.

## 92

**Az identitás és a naptár összehasonlítása**

Még mindig csak egy azonosítót és egy naptárat hasonlítunk össze. A korábbi modell megfelel mind a 31 elemnek. A fenti két jellemzővel egyező egyéb adatokhoz még mindig szükség van független indokokra mind a 31 esetében.

Calibration.Joint.dated Comparison.lean 182

Egy bizonyos korábbi modell esetében, amely már megfelel a 17. pontnak, a könyvben szereplő naptárminták egyenértékűek a nulla napon történő igennel, és a halála után a megállapodás nap mint nap.

Calibration. Joint.coordinate Comparison.lean 188

Miután rögzítettük a korábbi naptári feltételeket, az első személy és a napi olvasások összehasonlítása egyenértékű az új projekt két pozíció összehasonlításához szükséges feltételével.

Calibration. Joint.identification Comparison.lean 195

Ha a korábbi modell megfelel mind a 31 elemnek, és minden út legfeljebb négy állapotot látogat meg, a mintát átadó egyedi jelölt pontosan egy módon ad meg az azonosítást az adott oszlop használatával.

Calibration. Joint.actual\_example Comparison.lean 201

A korábbi modellek közül, amiket összeállítottunk, az egyikben egyedi egyezés van az első személyi és egy naptáros oszlopon bemutatottunkkal.

Calibration. Joint.same\_record Comparison.lean 210

Változtassa meg a kiválasztott jelölt rejtett kapcsolóját. A második napon mindenki felvétele változatlan.

Calibration.Joint.detected Comparison.lean 222

Ha a három ember közül az egyik már az elsővel egyezik, egy másik személy kapcsolójának bekapcsolása egyedi egyeztetést adhat a korábbi modellben szereplő két információhoz.

Calibration.Joint.nobody Comparison.lean 236

A kapcsoló kiállításával a halál óta tartó naptár nem teljesíti a 17. pontot az előző könyvben minden egyes személyre, akit kiválaszthatunk.

Calibration. Joint.all\_structure Comparison.lean 241

A három személyes művelet, az első személy, a szabály, a teszt és az első két nap rögzítve maradjon. A harmadik napon a különbség az egyik oldalon csak egy páros, a másik oldalon pedig egy sem.

Oldalak · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Néhány feltételezés és a keresztény tanítás](book-4-1.md#1)

[Olvasási útmutató](README.md) · [Olvasd együtt (5)](lessons.md) · [Bibliai részek (66)](scripture.md) · [Bibliai kérdések (265)](questions.md) · [Amit feltételezünk (144)](premises.md) · [Mit következtethetünk (49)](claims.md)
