# Credo · 2 · A létezésből Krisztusba? · 41–72

[Olvasási útmutató](README.md) · [Olvasd együtt (5)](lessons.md) · [Bibliai részek (66)](scripture.md) · [Bibliai kérdések (265)](questions.md) · [Amit feltételezünk (144)](premises.md) · [Mit következtethetünk (49)](claims.md)

Magyar · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Nyelvi index](../../LANGUAGES.md)

> Ezt a szöveget számítógép fordította, és hibákat tartalmazhat. Hasonlítsd össze ezt a fordítást az eredetivel, mielőtt tanítanál belőle. Az angol szöveg ott jelenik meg, ahol fordítás hiányzik.

Ez a olvasókiadás követi az eredeti oldalszámokat. Ellenőrizd az eredeti dokumentumot diagramok, képletek és kísérletek tekintetében.

Oldalak · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Hogy mondjuk, hogy "legalább ennyi"?**

Először győződjön meg róla, hogy számoljuk meg a tárgyak számát. Ezután a kisebb kérdéseket egyesítve számok szerint válaszd össze a táblázatot.

Equality.fill\_depth Spectrum.lean 43

Ha sorrendben kérünk több egyértelmű objektumot, ugyanannyi beágyazott kvantifikátor kerül hozzá.

Equality.makes\_space Spectrum.lean 50

Ha egyszer egy adott számú különböző tárgyat találunk, egy rövidebb lista sem tartalmazhatja mindegyiket.

Equality.fill\_correct Spectrum.lean 64

Néhány különböző tárgyat kéznél tartva, pontosan akkor találhatjuk meg a szükséges számú friss tárgyat, amikor a teljes kapacitás elegendő.

Equality.atLeast\_correct Spectrum.lean 85

A mondat, amit a "legalább ennyi" kifejezésre írtunk, tényleg kifejezi a számolás alsó határát.

Equality.capacity Spectrum.lean 88

Egy meghatározott számú ülőhelyű szoba pontosan akkor foglalhat helyet egy csoportnak, ha az emberek száma nem haladja meg a helyeket.

Equality.sharp Spectrum.lean 98

Ha azt akarjuk tesztelni, hogy van-e még legalább egy tárgy, akkor ha egy tárgyat rövidre állítunk, akkor rossz választ kapunk. Általában nem engedhetjük le a határértéket a csekkre.

Equality.word\_ok Spectrum.lean 109

Ha egy programot igen vagy nem logikus mondatként írunk, akkor megtartjuk a választ.

Equality.yes\_branch Spectrum.lean 112

Ha a feltétel érvényes, csak az első válaszra van szükségünk.

Equality.no\_branch Spectrum.lean 117

Ha a feltétel nem teljesül, csak a második választ kell választanunk.

## 42

**Milyen kérdések vannak a nyelvön túl?**

Csak elsőrendű logikát használunk, egyenlőséget és változókat, amelyek nem tartalmaznak semmit. A nevek, színek vagy rokonságok hozzáadása új tanulmányt igényel.

Equality.profile\_correct Spectrum.lean 126

Minden számlálás után válaszait kérdései sorba állítsuk. A kiválasztott határérték felett végzett minden számlálásnál ismételd a végső választ.

Equality.profile\_depth Spectrum.lean 140

A számlálási kérdések a fészkelés kiválasztott határán belül maradnak.

Equality.sizes\_only Spectrum.lean 153

Egy olyan nyelven, ahol csak egyenlőség van, minden olyan mondat, ahol nincsenek nyitott változók, helyettesíthető a számlálás küszöbértékeinek kombinációjával. Ez véges és végtelen területeken működik.

Equality.spectra Spectrum.lean 165

Minden méret igaz értékét nulláról kezdve sorolja fel. Az egyenlőséget használó mondatok pontosan azokat a listákat fejezik ki, amelyek végül nem változnak.

Equality.formula\_fixed Spectrum.lean 189

Mivel csak egy hely maradt egy tárgy azonosítására, és nincs több név vagy rokonság, a névváltoztatás mindent megőrz az ítélet.

Equality. formulas\_cannot\_name Spectrum.lean 193

Ha egy ilyen képlet pontosan egy tárgyat választ ki, akkor nem lehet két különböző tárgyat kezdeni.

Equality.no\_parity Spectrum.lean 197

Egyetlen mondat, amely csak az egyenlőséget használja, nem tudja tesztelni, hogy a méret páros-e minden pozitív véges méretnél.

Equality.nat\_room Spectrum.lean 205

Bármennyi helyet is jelölünk, elég különböző természetes szám van, hogy kitöltsük őket.

Equality.no\_finiteness Spectrum.lean 209

Bármely mondat, amely csak az egyenlőséget használja, és minden véges, nem üres tartományban érvényes, az összes természetes szám végtelen tartományában is érvényes.

## 43

**Itt és mindenhol.**

A szükséglet mindig viszonylagos a lehetőségekhez, amiket elfogadunk. Itt valamit találni nem ad nekünk jogot feltételezni, hogy minden eset tisztán van.

Possibility.unavoidable Possibility.lean 21

Amikor minden dolognak meg kell jönnie mindennel, amire szüksége van, egy ügy nem üres pontosan akkor, amikor a közös forrás jelen van.

Possibility.necessary\_iff Possibility.lean 25

Ha minden függőséget betartanak, a közös forrás minden esetben pontosan akkor jelen van, amikor minden egyes eset nem üres.

Possibility. one\_necessary\_source Possibility.lean 30

Össze kell kapnunk a három szabályt, hogy közös forrás legyen, és minden egyes világban két feltétellel. Minden világ nem üres, és tartalmazza, amit a tagjai igényelnek. Akkor egy egyedi forrás van mindenhol jelen.

Possibility. path\_characterization Possibility.lean 42

Minden lista, amely tiszteletben tartja a függőségeket és tartalmazza az A-t, pontosan tartalmazza a B-t, amikor követhetjük a függőségeket az A-tól a B-ig.

Possibility. robust\_necessity Possibility.lean 46

A függőségeket tiszteletben tartó nem üres listák közül a közös forrás egyedül elengedhetetlen minden listához.

Possibility. no\_modal\_shortcut Possibility.lean 59

Még ha van is itt valami, és a diagramban egy egyedi forrás, egy üres lista kizárja, hogy bármi is jelen legyen mindenhol.

Possibility.shifting Possibility.lean 69

A és B váltakozik. Valaki mindig jelen van, de senki sem mindig.

Possibility. common\_by\_omission Possibility.lean 82

Tegyük fel, hogy nincs üres lista, kombinálhatjuk a hiányzókat bármelyik két listából, és az egyik lista véges. Legalább egy ember sosem hiányzik.

Possibility.endless\_loss Possibility.lean 106

Továbbra is emelje fel a teljes számok listájának kezdőpontját. Minden lista nem üres, és folyamatosan szűkítjük a választékot. Végül minden egész szám kiesik.

Possibility. indistinguishable\_doubles Possibility.lean 114

Két ember mindig együtt jelenhet meg, még akkor is, ha minden szabály érvényes. A folyamatos jelenlét egyedülállóvá teszi.

## 44

**Ha az emberek együtt vannak jelen, miért van még mindig bizonytalan számuk?**

A lehető legkisebb listával csak azt mutatjuk, hogy mindenki, aki maradt, mindig jelen van. Még mindig azt kell kérdeznünk, hogy bármelyik kettőt meg lehet-e különböztetni.

Presence.minimum Presence.lean 23

Ha összekapcsoljuk a hiányokat, és egy véges listánk lesz, akkor egy lista tartalmazza pontosan azokat az embereket, akik mindig jelen vannak.

Presence.iff\_minimum Presence.lean 49

Egy véges listát adva, bármelyik két hiányzó csoportot pontosan akkor kombinálhatjuk, ha létezik egy lista, amely tartalmazza mindenkit és csak a mindig jelenlévő embereket.

Presence.unique\_pattern Presence.lean 55

A listákban szereplő feltételek biztosítják, hogy legalább egy személy mindig jelen legyen. Mindegyik ilyen ember egyfajta megjelenésmódot mutat.

Presence.unique\_bearer Presence.lean 61

A listák megkövetelem, hogy minden párt elkülönítsenek egymástól, ami további garanciát ad arra, hogy mindig csak egy személy van jelen.

Presence.joint\_room Presence.lean 72

A példában, ahol egy személy opcionális, és minden más mindig jelen van, egyszerre meg tudjuk őrizni a hiányzókat két listából.

Presence.necessary\_room Presence.lean 80

Ebben a példában az opcionális személy kivételével mindenki mindig jelen van.

Presence.mem\_enum Presence.lean 92

A számok véges listája, amit generálunk, tényleg tartalmaz minden számot a megadott tartományban.

Presence.any\_size Presence.lean 103

Bármely pozitív egész szám lehet a mindig jelenlévő emberek pontos száma. Még ha a listák is változnak, ezek az emberek egy közös megjelenési mintát mutatnak.

## 45

**Hogyan alakul ki egy út az egyéni függőségekből?**

Itt követjük a nyilakat az eredményektől a feltételekig. Minden út végét, a szálak újraegyesítését és a diagram összekapcsolását egy másik probléma kezelésére használják.

Path.one Dependence.lean 20

Egyetlen közvetlen függőség már egy függőség útja.

Path.append Dependence.lean 22

Ha eljutsz A-ig, és aztán eljutsz A-tól B-ig, a két út összekapcsolása B-hez vezet.

Path.along Dependence.lean 27

Az egyes szélek mentén megőrzött tulajdonságok a véges út másik végéig megőrződnek.

Ground.pinned Dependence.lean 56

Ha egy pontból visszamenőleg követjük azt, amelynek nincs előfeltétele, csak azon pontra vezetünk vissza.

Ground.bound Dependence.lean 61

Ha minden visszamenőleges keresés véget ér, akkor bármelyik pontból eljuthatunk a másikba további előfeltételek nélkül.

Ground.normal Dependence.lean 72

Ha minden visszamenőleges keresés véget ér, és minden elválasztás újra összekapcsolódhat, akkor csak egy végső kiindulóponthoz jutunk egy adott helyről.

Ground.transport Dependence.lean 90

Ha minden visszamenőleges keresés véget ér, és a ágaink újra összekapcsolódhatnak, akkor két pont, amely összekapcsolódik, ha figyelmen kívül hagyjuk a nyíl irányokat, ugyanabba a végső kiindulópontba vezet.

Ground.one\_source Dependence.lean 100

Egy nem üres hálózat, minden visszamenőleges keresés befejezése, ágak, amelyek újra csatlakozhatnak, és egy összekapcsolt diagram együttesen garantálja az egyetlen közös forrást.

Forks.without\_contact Forks.lean 11

Tartsa meg a végét és a villák szabályát, de hagyjon két elszigetelt pontot. Elveszíthetjük a közös forrást.

Forks.without\_join Forks.lean 28

Tartsuk a kapcsolatot és a befejezést, de hagyjuk, hogy egy dolog két nem kapcsolódó feltétel függvénye legyen. Megint elveszíthetjük a közös forrást.

## 46

**A forrás kizárja a visszakövetést?**

Az, hogy egyszerre eljutunk egy helyre, nem ugyanaz, mint hogy minden útnak vége van.

Ground.near\_forward Dependence.lean 106

Bármelyik útvonal, amit követhetünk a nyilak mentén, nyitva marad, miután kitöröljük az irányt.

Ground.near\_backward Dependence.lean 111

Töröljük el az irányt, és követhetjük a nyilat is.

Ground.conditions Dependence.lean 116

Egy közös forrásnál nincs különálló rész. Minden villáság ágai a forrásnál találkozhatnak.

Ground.exact Dependence.lean 122

Egy nem üres hálózatban, ahol minden visszamenőleges keresés véget ér, ha van egy egyedi közös forrás, az egyenértékű azzal, hogy minden egyes villával összekapcsolva csatlakozhat.

Ground.unique\_primitive Dependence.lean 126

Ha egyszer közös forrásunk van, előfeltételek nélkül, nincs második független kiindulási pont a diagramban.

Ground.rank Dependence.lean 129

Ha a természetes számmal jelölt szint minden visszalépéssel szigorúan csökken, a keresést be kell fejezni.

Forks.without\_stop Forks.lean 51

Minden szám egy nagyobb számtól függ. A diagram összekapcsolódik, és a ágaink találkozhatnak, de sosem érünk el egy kiindulópontot.

Forks. termination\_not\_required Forks.lean 76

Minden lépésnél egyenesen a nullára, vagy tovább a nagyobb számokhoz juthatunk. Még mindig létezik egy közös forrás, de vannak utak, amik soha nem végződnek.

## 47

**Mit tanulhatunk a feljegyzésekből?**

Egy választ keresni képes lenni csak egy megfelelést igényel. Nyitva hagyja, hogy valaki megtanulta-e használni, vagy képes-e irányítani az eredményt.

Info.readable\_iff Information.lean 35

Egy válasz csak egy jelből kereshető, amikor a válasz ugyanaz bármelyik helyzetben, amelyik a jelet adta.

Info.complete\_iff Information.lean 45

A jelzés minden igen-vagy-nem kérdésre válaszol a vizsgálatokról, ha és csak akkor, ha a különböző vizsgálatok mindig különböző jeleket adnak.

Info.propagate Information.lean 54

Tegyük fel, hogy van egy közös forrás, minden visszamenőleges keresés véget ér, és a bemenetek meghatározzák a lejjebb lévő eredményeket. A forrásnál azonos rekordok az egész hálózatban azonos rekordokat adnak.

Info.source\_criterion Information.lean 63

Ebben a determinisztikus hálózatban a forrás pontosan meg tudja különböztetni az összes vizsgálatot, amikor az egész hálózat nyilvántartásai együttesen meg tudják különböztetni őket.

Info.first\_difference Information.lean 71

Ha a hálózat változik, és a bevételek meghatározzák a lejjebb lévő eredményeket, csak a forrás változhat, míg az összes közvetlen bevitel rögzített marad.

Info.frozen Information.lean 83

Amikor a bemenetek meghatározzák a lejjebbre irányuló eredményeket, és minden visszamenőleges keresés véget ér, a közös forrás rögzítése az egész hálózatot rögzíti.

Info.powers Information.lean 87

Ha a jel minden esetet megkülönböztet, akkor az, hogy bármilyen lehetséges értékre lehet beállítani, egyenértékű azzal, hogy képes lehet az eset bármely elérhető leírásának megvalósítására.

Info.signal\_not\_control Information.lean 96

Ugyanaz a kijelző két helyzetet különböztet meg. Egy vezérlő mindkettőt kiválaszthat, egy másik csak egyet. A különbségek nem garantálják a kontrollt.

Info.internal\_limit Information.lean 106

Ha minden állam csak egy kérdést tud kódolni, akkor legalább egy igen-vagy-nem kérdés hiányzik az államokról a listából.

Info.two\_laws Information.lean 118

Két pont egyetlen egyirányú függőséggel mindhárom feltételt teljesíti. Az útvonalak véget érnek, a ágaik újra összekapcsolódnak, és a diagram összekapcsolódik.

Info.need\_local\_law Information.lean 129

Hagyjuk, hogy egy lefelé haladó pont önmagában változzon. A forrás megmaradhat, amíg a kombinált feljegyzések még mindig megkülönböztetik a két esetet.

## 48

**Hogy kapcsolhatnánk össze két nevet?**

Először konzisztens utalásokat követeljünk. Olvass el minden egyes azonos személy-kapcsolatot bármelyik irányban, és kövesd a kapcsolatokat egymás után egy lánc mentén.

Names.rev Names.lean 25

Ha egy lánc ugyanazon személyből származó nyomok vezetnek A-tól B-ig, akkor B-től A-ig is vezetnek.

Names.trans Names.lean 30

Ha a bizonyíték összekapcsolja A-t B-vel, mint ugyanazt a személyt, és így összekapcsolja B-t C-vel, akkor összekapcsolja az A-t C-vel.

Names.same Names.lean 32

Ha minden nyom megbízható, a nyomok láncolata azonosítja az egy személyt.

Names.conflict Names.lean 40

Ha egy megbízható feljegyzés szerint két különböző csoport nevét különböző emberekre utalják, akkor a csoportok tagjai különböznek egymástól.

Names.card Names.lean 48

Két név ugyanazon személy által kapcsolódik össze pontosan akkor, ha a mindkét oldalról elérhető névjegyzékek azonosak.

Names.faithful Names.lean 55

Összeférhetetlenség nélkül, egy másik személyt rendelhetünk el minden egyes névcsoporthoz, és minden nyomot meg tudjuk elégíteni.

Names.consistent Names.lean 59

Minden névnek az emberekhez való hozzárendelése akkor lehetséges, amikor egyetlen párt sem neveznek kifejezetten különbözőnek, és ugyanazon személy kapcsolatai is összekapcsolják őket.

Names.equality Names.lean 65

A következetes nyomok és a személyek számának korlátai nélkül, két név csak akkor utalhat ugyanazon személyre, ha egy lánc ugyanazon személy nyomok összeköti őket.

## 49

**Mikor zárhatjuk ki egy másik személyt?**

Össze tudjuk kapcsolni a két nevet? Hasonló kérdést a hálózaton. Ha mindenki egy személyen keresztül megy, az kizárja a többi sikeres csapatot?

Names.fuse Names.lean 71

Ha a B számát A-val helyettesítjük, mindkettőnek ugyanaz a száma.

Names.changed Names.lean 73

Amikor két számcsoportot egyesítünk, minden korábban különböző szám, ami egyenlővé válik, abból a két csoportból kell származnia.

Names.can\_merge Names.lean 82

Ha nincs nyom, hogy a két csoport különböző embereket említsen, akkor is egy személyként kezelni minden ismert feltételt.

Names.inequality Names.lean 92

Egyenletes nyomok esetén két névnek különböző emberre kell vonatkoznia, ha és csak akkor, ha a két csoport között legalább egy nyom azt mondja, hogy az emberek különbözőek.

Names.undecided Names.lean 98

Mivel nincs egyetlen lánc, és nincs bizonyíték különböző emberekre, egy ügyet egy emberrel, egy másikat kettővel rendezhetünk.

Names.elimination Names.lean 104

Ha a lista tényleg mindenkit tartalmaz, és kizártuk az összes többi jelöltet, akkor azonosíthatjuk a maradékot.

Network.aligns Network.lean 10

A teszthálózatban az a személy, aki eldönti, hogy a csapat lefedi-e az összes útvonalat, ugyanaz a személy, aki a nyilvános terminálba vezető útvonalakon keresztül kell haladnia.

Network.one Network.lean 24

Jelölje meg mindkét terminált emberként. Még mindig csak egy személy van, aki által minden útvonalon át kell mennie.

Network.both\_teams Network.lean 36

Egyetlen ember képes átjárni az összes utat. A többiek is sikeresek lehetnek, ha mindkét terminált lefedik.

Network.weaker Network.lean 44

Még ha csak egy ember is van minden úton, mindkét csapat sikeres lehet. A két követelmény erőssége eltérő.

## 50

**Milyen pontokon kell áthaladnia minden útvonalnak?**

Meg kell határozni, hogy mely pontokat használhatunk az út mentén. Ha létezik egy útvonal ezen a területen, akkor tanulmányozhatjuk, hogy mely pontokra van szükség minden útvonalon.

Route.start Routes.lean 19

A teljes útvonalra alkalmas régiónak tartalmaznia kell a kiindulási pontot is.

Route.last Routes.lean 24

Egy teljes útvonalra alkalmas régiónak a célállomást is tartalmaznia kell.

Route.relax Routes.lean 29

Ha kiterjesztik a területet, minden eddig nyitott útvonal nyitva marad.

Route.prepend Routes.lean 34

Adj hozzá egy lépést az elején, és vedd bele a régió új kiindulópontját, hogy hosszabb legyen az út.

Route.append Routes.lean 38

Két út, amely ugyanazon a régióban végig találkozik, szintén útvonalat alkot abban a régióban.

Route.plain Routes.lean 43

Ha eltörlik a korlátozásokat az út mentén, minden eddig nyitott útvonal nyitva marad.

Route.paths Routes.lean 48

Ha létezik egy út, akkor követhetjük, ha minden pontot megengednek.

Route.tails Routes.lean 53

Minden egyes pontból egy engedélyezett útvonal mentén folytathatjuk az eredeti célállomás felé.

Route.trim Routes.lean 58

A korábbi kiindulási helyről elérhetetlen pontok eltávolítása megőrzi az útvonalnak ezt a részét a jelenlegi kiindulási ponttal.

RouteOrder.closed Routes.lean 71

Ha a lépésről lépésre visszakövetkezésnek véget kell vetni, akkor legalább egy lépésről lépésre visszavezetés sem folytatható örökké.

RouteOrder.lower\_of\_ne Routes.lean 80

A A pontból a B pontba jutni legalább egy lépést igényel.

RouteOrder.no\_loop Routes.lean 85

Ha minden visszamenőleges keresés véget ér, akkor nincs pozitív számú lépés, ami visszavezetne minket ugyanabba a helyre.

## 51

**Milyen sorrendben kell átmennünk ezen pontokon?**

Kövessük az üzenetet a címzetttől a forrásig. Ha minden útvonal vissza B-től átmegy C-n, akkor C közelebb van a forráshoz, mint B, vagy maga B.

RouteOrder.antisym Routes.lean 89

Tegyük fel, hogy minden visszamenőleges keresésnek le kell állnia. Ha az A-t vissza tudjuk nyomozni B-hez, és a B-t vissza A-hoz, akkor ugyanazon a helyzeten kell lenniük.

RouteOrder.minimal Routes.lean 95

Amikor minden visszamenőleges keresés véget ér, minden nem üres jelöltpont-halmaz legalább egy olyan pontot tartalmaz, amelyből nem tudunk visszavezetni egyetlen másik jelölthez sem.

RouteOrder.self Routes.lean 108

Minden útvonal, amely egy pontból indul, magában foglalja azt a pontot.

RouteOrder.endpt Routes.lean 109

Minden útvonal egy adott célállomásra az adott célállomást is tartalmazza.

RouteOrder.transfer Routes.lean 111

Ha a szükséges pont eltér a kiindulási ponttól, az első lépés után is elkerülhetetlen.

RouteOrder.below Routes.lean 114

Ha eljutunk a forráshoz, akkor eljutunk minden ponthoz, ami az összes útvonalon van.

RouteOrder.comesAfter Routes.lean 117

Minden út az A-tól a forrásig átmegy A-n. Minden út az A-től a forrásig áthalad B-n. Tehát az eredeti útnak is B-n kell átmennie.

RouteOrder.if\_children Routes.lean 120

Mielőtt eljutunk a forráshoz, ha egy pont elkerülhetetlen minden lehetséges első lépés után, akkor már elkerülhetetlen.

RouteOrder.compare Routes.lean 127

A pontok minden útvonalon egy adott helyről a forrásra vannak sorrendben. Legalább egy bármelyik kettő közül, a másiktól a forrásig minden úton található.

RouteOrder.nearest Routes.lean 142

Bármely nem üres csoportból, melyben közös elkerülhetetlen pontok vannak, kiválaszthatjuk azt, amelyik a forráshoz a legközelebb van. Mindenkinek át kell mennie rajta, hogy elérje a forrást.

## 52

**Mikor van szükség arra, hogy a páros összejövetelek során csak egy személy legyen jelen?**

Csak az előre jelölt embereket számolja. Az útvonalak egy gépet oszthatnak meg anélkül, hogy egy embert is megosztanának.

Bottleneck.flip Bottleneck.lean 25

Ha az A és B útvonalak egy elkerülhetetlen pontot osztanak, az A és B cseréje megőrzi ezt a tényt.

Bottleneck.backwards Bottleneck.lean 29

Ha a két útvonalon lévő jelek nem átfednek egymást, akkor az útvonalak cseréje nem kapcsolódik össze.

Bottleneck.consolidate Bottleneck.lean 35

Tegyük fel, hogy minden lehetséges következő lépés visszafelé ezen az oldalon egy elkerülhetetlen személyt oszt meg a másik oldalon. Találunk valakit, akit mindkét félnek már át kell mennie.

Bottleneck.advance Bottleneck.lean 48

Ha a feleknek nincs közös elkerülhetetlen személyük, akkor a forrásból még hiányzó fél legalább egy lépést hátrálhat és megtarthatja azt a tulajdont.

Bottleneck.lift Bottleneck.lean 55

Tegyük fel, hogy két útvonal nem osztozik az emberek között. Ha a pont, amit hozzá akarunk adni, nem osztja meg a mással, akkor biztonságosan hozzáadhatjuk a lépést.

Bottleneck.base Bottleneck.lean 63

Ha az egyik vég már a forrás, és a két oldal nem osztozik elkerülhetetlen személyben, akkor közvetlenül két olyan utat választhatunk, amelyek nem osztoznak emberben.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Ha minden visszamenőleges keresés véget ér, két félnek, akiknek nincs közös személyük, teljes útvonalai vannak, és egyáltalán nincsenek közös embereik.

Bottleneck.pair\_iff Bottleneck.lean 92

Minden útvonalpár, amit a két címzett visszavezetett, egy személyt oszt meg, pontosan akkor, amikor van egy személy, akit egyik oldal sem tud elkerülni.

Bottleneck.common Bottleneck.lean 113

Ha megadjuk a forrást és a címzettet, tegyük fel, hogy minden visszamenőleges keresés véget ér, és minden teljes útvonal párja egy személyt oszt meg. Minden útvonalon pontosan egy ember van a forráshoz legközelebb.

Bottleneck.from\_gate Bottleneck.lean 130

Ha minden útvonalon egy ember van, akkor bármelyik két útvonal természetesen találkozik vele.

Bottleneck.criterion Bottleneck.lean 133

A hálózatunkban az, hogy minden útvonalpár azonos személyt használ-e, olyan, mint a forráshoz legközelebb lévő egyedi közös hírvivő.

Bottleneck.failure Bottleneck.lean 139

Ha nincs ember a hálózaton keresztül minden útvonalon, akkor kiválaszthatunk két olyan utat, amelyekben nincsenek emberek.

## 53

**A különbözőségek nyomon követése a küldőhöz vissza**

Össze kell gyűjteni az összes címzett üzenetét. Ha a bemenetek meghatározzák a kimeneteket, a kimenetek közötti különbség visszavezet a felfelé lévő különbséghez.

Transmission.trace\_change Transmission.lean 22

Egy olyan hálózatban, ahol a bemenetek határozzák meg a lejjebb eső eredményeket, a különböző rekordok a címzettnél lehetővé teszik számunkra, hogy a különbségek útját a forrásig nyomon kövessük.

Transmission. carries\_difference Transmission.lean 40

Ha a lejjebbre irányuló nyilvántartásokban két vizsgálat különbözik egymástól, akkor az összes elkerülhetetlen állomás nyilvántartásában is meg kell különböztetni őket.

Transmission.clarity Transmission.lean 46

Ha a kapott nyilvántartások megkülönböztetik az összes esetet, akkor az egyes útvonalakra jellemző bármelyik állomás nyilvántartása is megkülönbözteti az összeset.

Transmission.source\_clear Transmission.lean 54

Ha a kapott feljegyzések megkülönböztetik az összes esetet, a forrásnál lévő feljegyzés is megkülönbözteti őket.

Transmission.read\_together Transmission.lean 58

Ilyen körülmények között a forrás és a megosztott poszt ugyanazokra az igen-vagy-nem kérdésekre válaszolhat a vizsgálatokról a nyilvántartásukból.

Transmission.source Transmission.lean 91

A teljes hálózat feltételei mellett egyetlen közös forrás létezik. Minden esetben jelen van, és a feljegyzései megkülönböztetik az összes tárgyalást.

Transmission.channel Transmission.lean 97

Egy ilyen forráshoz pontosan egy legközelebbi emberi állomás van, ami közös minden útvonalon. A forrásnál eltérő helyet foglal el, és ugyanolyan sok próbát különböztet meg.

Transmission.combined Transmission.lean 104

A két érv egy hálózatba való beillesztése azonosítja mind az egyedi közös forrást, mind a hozzá legközelebb eső megosztott posztot.

Transmission.no\_visibility Transmission.lean 111

Ha a lejjebb lévő nyilvántartások nem képesek megkülönböztetni az összes vizsgálatot, akkor adhatunk egy példát, ahol a forrás megkülönbözteti a vizsgálatokat, amelyeket az elkerülhetetlen poszt nem tud megkülönböztetni.

## 54

**Végtelen sok ember listájának összevonása**

Kezdjük egy általános matematikai módszerrel. Egyszerre csak egy személyt adjunk hozzá, és engedjük, hogy a beágyazott listák bármely láncolata kombinálódjon.

Chain.le\_self Chain.lean 26

Mindenki, aki a listán van, a listához tartozik.

Chain.antisym Chain.lean 28

Ha két lista tartalmazza a másikat, akkor ugyanazokat a személyeket sorolják fel.

Chain.trans Chain.lean 31

Mindenki az A listán van a B listán. Mindenki a B listán a C listán. Tehát mindenki az A listán a C listában van.

Chain.member Chain.lean 34

Össze kell kapni a listákból a neveket, és az eredeti listák is benne lesznek a listákban.

Chain.extend Chain.lean 50

Ha valaki kiválasztott, mindenki a listán marad.

Chain.compareWith Chain.lean 52

Hasonlítsunk össze bármelyik szakaszt egy olyan szakasszal, amely megfelel az egy személyre egy időben történő hozzáadás szabályainak. A másik szakasz vagy belefér, vagy már tartalmazza a következő lépést.

Chain.tight Chain.lean 72

Minden egyes szintet úgy építünk, ahogy azt a szabály előírja, hogy egyszerre csak egy személyt kell hozzáadni.

Chain.tower Chain.lean 102

A meghatározott módon termesztett listák összehasonlíthatók. Bármelyik kettő közül az egyiknek meg kell tartalmaznia a másikat.

Chain.top Chain.lean 108

Válasszon új személyt, ha valaki hiányzik, és engedje meg, hogy a beágyazott listákat egyesítsék. Végül mindenkit bevonhatunk.

Chain.induction Chain.lean 120

Tegyük fel, hogy egy tulajdonság érvényes az üres listára, túlél bármilyen személy hozzáadását, és túlél a beágyazott listák kombinálását. Akkor mindenki listája is így van.

## 55

**Mennyit jelent együttesen három szavazási szabály?**

Több igen szavazat nem árthat. Minden szavazat visszafordítása visszafordítja az eredményt. A sorok és oszlopok elsősorban számolása minden négyzetes táblázaton ugyanazt a választ adja.

Selection.endpoints Selection.lean 31

Ha több igennel szavazás nem árt, és az összes szavazat visszafordítása visszafordítja az eredményt, az egyhangú elutasítás elveszti, és az egyhangú jóváhagyás nyer.

Selection.exclusive Selection.lean 36

E két szabály szerint két olyan csapat, amelynek nincsenek közös tagjai, nem hozhatja el a javaslatot saját maga.

Selection.no\_split Selection.lean 40

Ha mindhárom szavazási szabály érvényes, akkor két csapat, amelyik külön veszít, együtt is veszít.

Selection.chain\_limit Selection.lean 68

Vegyük egy láncot, melyben a vesztes csapatok bármilyen hosszúságúak. A három szabály garantálja, hogy a kombinált csapat is veszít.

Selection.single Selection.lean 86

Még ha végtelen sok szavazó van is, a három szabály biztosítja, hogy valaki egyetlen szavazattal is elfogadja a javaslatot.

Selection.individual Selection.lean 95

Tegyük fel, hogy több igen szavazat nem árt, és minden szavazat visszafordítása visszafordítja az eredményt. Ha egy személy egyedül nyer, a javaslatnak az illető nélkül is veszítenie kell.

Selection.identity Selection.lean 106

Ha minden szavazás eredménye mindig megegyezik A és B szavazatával, akkor A és B ugyanaz a személy.

Selection.exactly\_one Selection.lean 109

A három szabály együttesen egy egyedi döntő szavazót ad. Az eredmény mindig egyezik a válaszával.

Selection.point\_laws Selection.lean 114

Ha előre egy döntő szavazót választunk és az adott személy válaszát tekintjük eredménnyé, ez valóban teljesíti a három szabálynak megfelelően.

Selection.as\_point Selection.lean 117

Ha egy szabály egy szavazatban egy személy szavazatával egyezik meg, akkor ugyanaz a funkció, mint közvetlenül olvasni a szavazatot.

Selection.characterization Selection.lean 122

A három szavazási feltétel együttesen egyenértékű azzal, hogy pontosan egy szavazó van, akinek szavazata mindig meghatározza az eredményt.

Selection.no\_anonymous Selection.lean 132

Két különböző emberrel nem tudjuk mindhárom feltételt betartani, és azt is ragaszkodni, hogy két szavazat cseréje sosem változtatja meg az eredményt.

## 56

**Mi változhat, ha egy szabályt eldobunk?**

A három feltételt kis példák alapján ellenőrizzük. Ezután külön-külön kérdezzétek meg, hogy együtt segíthetünk-e mindenkinek, és hogy külön-külön segíthetünk-e az egyes embereknek.

Choices.more\_mono Choices.lean 19

Ha három szavazat többsége már jóváhagyta, egy újabb igennel nem okozhat veszteséget.

Choices.more\_dual Choices.lean 25

Ha mindhárom szavazatot megfordítjuk, akkor a többségi eredmény is megfordult.

Choices.table\_result Choices.lean 33

Ugyanazon háromfős négyzetasztalon, aki elsőnek szerezte a soros többséget, nyer, aki elsőnek szedett a soros többségét, veszít.

Choices.without\_exchange Choices.lean 36

A három tag közötti többségi szavazás megfelel az első két szabálynak. A sor-oszlop szabály nélkül, egy embernek nem kell eldönteni a végeredményt.

Choices.without\_dual Choices.lean 46

Egy igen szavazat elég legyen. Több igen szavazat nem árt, és sorok és oszlopok egyetértenek, de az összes szavazat visszafordítása megváltoztathatja az eredményt. Egyetlen szavazónak sem kell eldöntenie.

Choices.without\_mono Choices.lean 62

Mindig a szavazás ellentétét válaszd. Ez tiszteletben tartja a fordítást és a szavazatok számlálásának sorrendjét, de még több igen szavazat is árthat. A szabály nem másolja senki szavazatát.

Choices.common Choices.lean 82

Tegyük fel, hogy a mindenki számára való siker a három szabályt követi, és egyetlen egyéni kedvezményezettnek sincs két egymástól független sikeres csapata. Az egyes kedvezményezettek sikerét egy és ugyanaz a személy határozza meg.

Choices. joint\_can\_hide\_backups Choices.lean 99

Még akkor is, ha mindenki közös sikere egy személytől függ, egy adott kedvezményezettnek más segítői is lehetnek. A "mindenki együtt" és az "egyetlen személy" jelölést jelölje meg.

## 57

**Kivel találkozunk minden úton?**

Egy csapat akkor sikeres, ha minden teljes útvonal megfelel legalább egy tagnak.

Cuts.increasing Cuts.lean 23

Ha egy csapat lefedi az összes átviteli utat, az emberek hozzáadása minden útvonalat lefedi.

Cuts.presence Cuts.lean 28

Ha van egy címzett és egy elérhető forrás, valaki minden útvonalat lefedhet egyedül, pontosan akkor, amikor az a személy minden útvonalon van.

Cuts.all\_or\_none Cuts.lean 40

Ha egy csapat kudarcot vall, a többieknek sikerülniük kell. Ez az állapot egyenértékű azzal, hogy minden útvonalpárnak egy személyt kell megosztania.

Cuts.sole Cuts.lean 61

Mindenki, kivéve egy adott személy, elbukik, amikor egy útvonal nem találkozik más hírvivővel.

Cuts.exact\_person Cuts.lean 76

Egy csapat sikere csak attól függ, hogy egy adott személy pontosan akkor csatlakozik-e, amikor minden útvonal találkozik azzal a személlyel, és legalább egy útvonal találkozik csak azzal a személlyél.

Cuts.dual\_point Cuts.lean 89

Egy olyan hálózatban, ahol a visszamenőleges nyomon követés mindig véget ér, minden egyes részleg pontosan egy oldalán van siker, ha és csak akkor, ha valaki minden útvonalon van, és legalább egy útvonalon csak ő az egyetlen személy.

Cuts.coincide Cuts.lean 103

Az útvonalak lefedésére vonatkozó szabályok szerint, ha minden egyes részben pontosan egy oldal nyer, akkor mindhárom szavazási feltétel érvényes.

Cuts.no\_second Cuts.lean 111

Ha minden egyes részlegben pontosan egy félnek sikerül, két különböző ember nem tud minden útvonalat egyedül lefedni.

## 58

**Képes és készséges a segítségnyújtás**

Kétféleképpen lehet használni a kuponokat. Először is határozza meg, hogy mi lehet tenni, és mennyibe kerül. Ezután hasonlítsuk össze a különböző pontszámok alapján választottakat.

Gift.singles Gift.lean 23

Ha a nevek nem befolyásolják a pontszámot, akkor bármely két olyan eredménynek, amely csak egy személy javát szolgálja, egyenlő pontszámot kell kapnia.

Gift.strict\_iff Gift.lean 31

Tegyük fel, hogy minden egyes kedvezményezett egyenlő, és egy másik ember segítése mindig javítja az eredményt. Egy alternatívát szigorúan csak egy ember segítése pontosan akkor, ha legalább kettőnek segít.

Gift.capacity Gift.lean 57

A szavazási szabályok szerint, ha mindenkinek nincs egy független tartalékcsapat, pontosan egy résztvevő képes egyedül sikert hozni mindenki számára, és minden sikeres csapatnak szüksége van rá.

Gift.outcome Gift.lean 74

Ha a kulcsfontosságú résztvevő egyedül is profitálhat mindenkiből, és feladja a saját részesedését, akkor pontosan a többiek profitálnak.

Gift.offered Gift.lean 78

A képességek és a pontszámok feltételezései szerint van egy különleges kulcsfontosságú személy, aki át tudja adni az előnyöket másoknak. Az eredmény szigorúan akkor javul, ha legalább két másik személy is részesül előnyben.

Gift.still\_more Gift.lean 90

Egy adott személyre többletpontokat adva továbbra is megtarthatjuk azt a szabályt, hogy az összes jelenlegi kedvezményezett megtartása és egy további hozzáadása javítja az eredményt.

Gift.reversal Gift.lean 101

A kupon ugyanazon két felhasználása esetén, ha csak önmagának adnak több súlyt, az megfordíthatja a preferenciát, miközben továbbra is értékeli az egyes további kedvezményezetteket.

Roster.sample Roster.lean 10

Ha elég sok különböző elem van a felsorolásban, az előírt számú sorszám mindegyikéhez más-más elemet rendelhetünk.

Roster.expand Roster.lean 25

Ha minden egyes személyt A-ban egy másik személyt B-ben találunk, akkor B-ben legalább annyi ember fér el, mint A-ban.

Roster.capacity\_of Roster.lean 29

Ha mindenki egy véges sor külön ülésszekrénybe fér, akkor van egy pontos szám. Ennyi embert tudunk felsorolni, de többet nem.

Roster.finite\_score Roster.lean 41

Bármely véges populáció esetében van egy olyan módszer, amely figyelmen kívül hagyja a neveket és jutalmakat, és segít egy másik személyt, miközben megtartja az összes korábbi kedvezményezettet.

Roster.test\_case Roster.lean 81

Adj három embernek ugyanazokat a lehetőségeket, hogy kiváltsák a kuponokat. Két módja annak, hogy értékelni egy további kedvezményezett még mindig nem értek egyet a utalvány feladása.

## 59

**Az üzenet időzítése és a küldő élettartama**

Két kísérlet azonos korábbi bevételekkel és különböző későbbi válaszokkal rendelkezik. A elkerülhetetlen állomáson a személynek személyesen kell beszélnie, amíg él.

History.view\_iff History.lean 54

Két feljegyzés egy időben egyezik, ha az adott időpontban vagy azelőtt minden pillanatban megegyeznek.

History.causal History.lean 62

Ha az egyes időkbe történő bemenetek az adott időkbe való eredményeket határozzák meg, az egész bemeneti történelem határozza meg az egész eredményt.

History.lost\_signal History.lean 68

Egy olyan posztnál, amit egy élő személy számára tartogattak, nem adnak ki üzenetet, amikor az a személy halott.

History.silent History.lean 74

Tegyük fel, hogy a korábbi feljegyzések egyeznek, a személy halva marad a későbbi időközben, és senki sem tud üzenetet küldeni helyette. A postai feljegyzések mindkét tárgyaláson egyeznek.

History.living\_window History.lean 85

Ha a korábbi bevételek egyeznek, de az új válaszok eltérnek, és a különbségnek egy olyan poszton keresztül kell történnie, ahol csak egy élő személy beszélhet személyesen, az a személy legalább egy pillanatig élt.

History.actual\_again History.lean 94

Kapcsoljuk össze a halálát egy későbbi pillanattal, amikor ugyanaz a személy még él. Ez adja a halál utáni élet sorrendjét.

History.same\_bearer History.lean 101

A teljes hálózat körülményei között, tegyük fel, hogy ugyanaz az elkerülhetetlen személy tényleg meghalt. Egy új válasz, amely megfelel a személyes beszéd feltételeinek, azt sugallja, hogy a személy az adott időközön belül újra élt.

History.next\_slot History.lean 110

Ha az időtartam csak a következő időtartamra csökken, a kérdéses tevékenység ebben az időtartamban történik.

History.fresh\_origin History.lean 117

Egy olyan hálózatban, ahol a lejjebb eső pontok nem változhatnak ok nélkül, vagy nem látják a jövőt, az új válaszok különbségének tükröznie kell a forrás új különbségét.

## 60

**Előre felvett és élő válaszok tesztelése**

A terminál csak egy távirányítóoszlophoz kapcsolódik. A vezetékek megváltoztatása változatlanul hagyhatja a kimenetet, így a feljegyzések önmagukban is elvezethetnek minket a rossz személy elkerülhetetlen azonosításához.

Relay.src Relay.lean 34

A relé kísérletben minden pont ugyanazon forráshoz vezet, ami nem függ más pontoktól.

Relay.graph Relay.lean 43

Ez a vezeték három feltételt teljesít. A végeket visszafelé húzva, a ágaik újra összekapcsolódhatnak, és az egész diagram összekapcsolódik.

Relay.gate Relay.lean 52

A terminálhoz csatlakoztatott hírvivő minden teljes útvonalon található.

Relay.short Relay.lean 63

Minden terminál esetében teljes útvonalat adhatunk csak három pontból, a terminál, a hozzá csatlakozó személy és a forrás.

Relay.unique\_gate Relay.lean 69

Kövesd a legrövidebb utat. A terminálhoz csatlakoztatott üzenetküldő kivételével nem lehet más üzenetküldő minden útvonalon.

Relay.first Relay.lean 77

Ez a hírvivő a közönséges hírvivő, aki a legközelebb áll a forráshoz.

Relay.signal Relay.lean 91

A jelzés megválasztott időpontjában jelzést küld, és a jelzésfelvétel megkülönbözteti a két bemeneti értéket.

Relay.echo Relay.lean 96

Ha a kézbesítés nem megelőzheti a küldést, és két küldési napló egy adott időig egyezik meg, a késleltetett kézbesítés nem hozhat létre korábbi különbséget.

Relay.causalPast Relay.lean 106

Amikor egy üzenetet küldünk, vagy azelőtt, hogy megkapjuk, ez a relé kísérlet nem használ bevitelét, mielőtt létezik.

Relay.laws Relay.lean 117

Ha a küldés megelőzi a fogadást, vagy ha ezek együtt történnek, a relé kísérlet megfelel az itt felsorolt összes hálózati feltételnek.

## 61

**Hogyan befolyásolja az időkülönbség a döntésünket?**

A 0 intervallumot a halál előtti életre, az 1-et a halálra használjuk. Összehasonlítsa a csak a 2. szakaszban kapott üzenet magyarázatát.

Relay.original Relay.lean 128

A kísérlet forrása minden esetben jelen van, és a feljegyzése megkülönbözteti az összes esetet.

Relay.channel Relay.lean 131

A elkerülhetetlen poszt a forrástól eltérő pontot foglalja el, és elegendő információt ad át, hogy megkülönböztesse az egyes eseteket.

Relay.chosen\_iff Relay.lean 135

Az első elkerülhetetlen közvetítő, akit keresünk, az egy személy, ha és csak ha a kapcsolat ténylegesen átmegy ezen a személyen.

Relay.timing Relay.lean 141

Ebben a kísérletben egy új válasz az eredeti határidő után kell küldeni és az új határidőn belül kell megkapni. Ezek a feltételek is elegendők.

Relay.involved Relay.lean 170

Minden emberi post egyszerre ad ki a kimenetét. Az, hogy csak az élők beszéljenek, egyenértékű azzal, hogy az összes ember életben legyen, amikor küldik.

Cases.died Cases.lean 26

Mindkét naptárban a kiválasztott személy korábban élt, és az első napon meghalt.

Cases.recovered Cases.lean 30

Ezen naptárak szerint a későbbi életre való visszatérés pontosabban meghatározza, hogy a kiválasztott személy újra él-e.

Cases.still Cases.lean 39

A naptár szerint, aki nem tér vissza az életbe, az az ember az első naptól fogva halott marad.

Cases.old Cases.lean 57

Egy előre elkészített felvétel lehetővé teszi, hogy az ember később újra éljen, vagy örökre halott maradjon. Mindkét eset illik a kísérlethez.

Cases.newTrial Cases.lean 62

Az a lehetőség, hogy az ember újra él, és új választ ad, szintén megfelel az összes feltételnek.

Cases.late\_but\_old Cases.lean 67

A korábbi felvétel kézbesítésének késleltetése nem teszi azt új válasszá, az azonos korábbi felvételek és a különböző válaszok értelemében.

## 62

**Hogyan működik egy előre kiválasztott forgatókönyv?**

Küldj egy számot a kezdetekhez. Egy automatikus rendszer választ választ választ. Ez az építés lehetővé teszi a keresési táblázatot, és nyitva hagyja a valós életképességét.

Archive.coding Archive.lean 38

Tegyünk egy közös formátumú jelölőt minden nyilvános rekordra, és még mindig meg tudjuk mondani, hogy melyik eredeti tartalom ugyanaz volt.

Archive.key\_read Archive.lean 42

Minden kísérlet külön számot kap. Elég ezt a számot egyszer leolvasni, és máris megkülönböztethetjük egymástól a kísérleteket.

Archive.read Archive.lean 47

Ha a nyilvános nyilvántartások eleinte különállóak voltak, akkor ugyanazon kiadási formátum alkalmazása megtartja őket.

Archive.key\_iff Archive.lean 51

Ebben a konstrukcióban két különböző vizsgálatnak azonos története lehet a forrásnál vagy a kulcsposton csak a szám elküldése előtt.

Archive.causal\_iff Archive.lean 67

Minden nyilvántartást időben ki lehet közzétenni anélkül, hogy korábban használnánk jövőbeli információt – pontosan akkor, amikor különböző próbák ugyanazokat az eredményeket adnak, mielőtt a szám megérkezik.

Archive.laws Archive.lean 89

Ha a vizsgálatok nyilvántartása egyértelmű, és a szám elérése előtt nem különbözik a többiektől, a rendszerünk megfelel a hálózat minden követelményének.

Archive.role Archive.lean 99

Az előre elrendezett rendszer még mindig rendelkezik egy érvényes közös forrással és egy elkerülhetetlen posztgal, amely továbbítja az összes megkülönböztető információt.

Archive.active Archive.lean 105

Amíg mindenki életben van, amikor átadják a számot, a későbbi automatikus közzététel tiszteletben tartja azt a szabályt, hogy az emberek csak akkor beszélnek személyesen, amikor életben vannak.

Archive.fresh\_iff Archive.lean 112

A helyes időrend mellett egy új különbség pontosan akkor jelenik meg, amikor a szám az eredeti határidő után kiugrik, és a nyilvános adatok az új határidővel eltérnek.

## 63

**Mennyi időre van szükségünk egy nyilvános nyilvántartáshoz?**

Ha nincs független korlát, hogy mikor választottuk ki a szöveget, minden nyilvános üzenet pontosan ugyanaz maradhat, és az életre szóló eredményeket is ellentétes módon adhatjuk.

Archive.recordable Archive.lean 147

Ha minden kísérlethez más nyilvános feljegyzés tartozik, és már az elején kioszthatjuk a sorszámokat, akkor a feljegyzéseket változtatás nélkül továbbíthatjuk, akár történik később helyreállítás, akár nem.

Archive.no\_public\_test Archive.lean 155

Hadd legyen előre megválasztva a szöveg, és akármilyen hosszúságú nyilvános feljegyzés is beleférhet két ellentétes életnaplóba. Mindkettő átmegy a hálózati ellenőrzéseken.

Archive.compatible\_live Archive.lean 163

Néhány feljegyzés, amely csak később eltér, szintén egy olyan személytől származik, aki visszatért az életbe, és azonnal válaszol. Ezek megfelelnek a valóban új válasz feltételeinek.

Archive.remove\_duplicates Archive.lean 171

Az azonos nyilvános nyilvántartásokat egyetlen kimenettel kell kezelni. Minden eredeti vizsgálat még mindig teljes egészében visszanyerhető.

Archive.nobody Archive.lean 184

Egy történetben két emberről van szó, az egyik meghal és halott marad, míg a másik életben marad. Senki sem él újra a halál után.

Archive.stronger\_target Archive.lean 194

Ha előre megengedjük a megrendezéseket, akkor még egy olyan feljegyzés sem biztosíthat semmilyen erősebb állítást, amely megköveteli, hogy valaki újra éljen a halál után.

Archive.existence\_only Archive.lean 202

Ha egy állítás megköveteli, hogy legalább egy személy újra éljen a halál után, a puszta létezés nem tudja azt minden nem üres tartományon és élet minden naptárán keresztül megállapítani.

Archive.both\_signs Archive.lean 209

Ugyanebben a nem üres térben el tudjuk intézni, hogy valaki újra éljen a halál után, vagy hogy senki ne éljen újra.

Archive.all\_logs Archive.lean 217

Ha előre megengedjük a választást a szövegek között, és a keresési táblázatok számát, a nyilvános nyilvántartások minden halmaza ellentétes eredményeket hoz létre az életünk során. Ez magában foglalja az ismételt feljegyzéseket is.

## 64

**Mit zárhat ki ugyanaz az üzenet?**

A nyilvános nyilvántartás rögzítése eltér a teljes nyilvántartás rögzítésétől minden egyes ponton. Még ez utóbbi is bizonytalanul hagyhatja a későbbi életet.

Cases.fresh Cases.lean 70

A helyszíni válasz példája megfelel a korábbi azonos nyilvántartások és a második napon különböző új válaszok követelményeinek.

Cases.same\_visible\_history Cases.lean 73

Egy korábbi felvétel és a helyszínen adott válasz ugyanazt a vezetéket használhatja, és minden nyilvános terminálon mindig azonos felvételeket adhat.

Cases.output\_is\_sensitive Cases.lean 79

Még azok a válaszok is, amelyek pontosan tükrözik a két különböző beadványt, előzetesen fel lehet jegyezni.

Cases.both Cases.lean 86

A neveket, az útvonalakat és az összes üzenetet a hálózatban. Még mindig van egy naptárunk, ahol az ember újra él, és egy másik, ahol az ember soha nem.

Cases.even\_identified Cases.lean 94

Még ha ugyanaz a személy tölti be a forrás és a hírnök szerepét is, a korábbi feljegyzés még mindig lehetővé teszi mindkét kimenetelét az életre.

Cases.strong\_independence Cases.lean 100

Ezek a szerkezeti feltételek, valamint a megerősített halál nem garantálják a későbbi életre térést, sem az élet további hiányát.

Cases.stronger Cases.lean 108

Ha egy erősebb állítás megköveteli, hogy a kiválasztott személy újra éljen a halál után, a kísérletek által megosztott feltételek sem garantálják ezt a erősebb állítást.

Cases.from\_existence Cases.lean 113

Ebben a modellben a nem üres tartomány puszta tényét biztosan nem lehet állításokat létrehozni, hogy még a erősebb kísérleti feltételek sem tudnak létrehozni.

Cases.next\_life Cases.lean 120

Tegyük fel, hogy csak ez a személy beszélhet személyesen a postai irodában, az első napon meghal, és a második napon egy igazán új válasz jelenik meg. A személy a második napon is életben van.

## 65

**Mikor él újra az ember?**

A vizsgálat során egy személy két szerepet tölt be, és ugyanazok a nyilvántartások különböző vezetékek alatt külön-külön kerülnek elhelyezésre. A dátumnak mindkét határértékre bizonyítékra van szüksége.

Cases.realized Cases.lean 128

Írhatunk egy konkrét matematikai példát a fenti feltételes érvnek. Az előfeltevések összeillenek.

Cases.machine Cases.lean 131

Ha hagyjuk, hogy egy gép válaszoljon a halottak után, és még egy igazán új válasz is később, az nem garantálja, hogy az a személy újra élt.

Cases.no\_identification Cases.lean 139

Tartsd meg a teljes kísérletet, a halált és a későbbi új választ. Egy személy kitöltheti a forrást és a posztot, vagy két ember külön-külön.

Cases. same\_records\_different\_gate Cases.lean 148

Minden pontban tartsa az üzeneteket, és csak a vezetékeket változtassa meg. Egy másik személy lehet az, aki által minden útvonalnak át kell mennie.

Calendar.unique\_time Calendar.lean 19

Egy haláleset után két különböző dátum nem lehet az első nap, amikor újra életre kel.

Calendar.interval Calendar.lean 22

Az első visszatérés egy adott napon történő megállapítása érdekében, zárjuk ki az élet az időközben, és megerősítsük az élet azon a napon. Együtt ezek is elegendőek.

Calendar.third\_iff Calendar.lean 34

A halál napját számolja első napnak. Ha a harmadik napon jön vissza először, az pontosan azt jelenti, hogy a személy a második napon még halott, a harmadik napon pedig még él.

Calendar.date Calendar.lean 48

Ha a személy az időközben minden korábbi napban meghalt, és a határidőn belül új válasz érkezik, amely igazolja, hogy a személyt, akkor azonosíthatjuk az első napot, amikor újra életre kel.

Calendar.inclusive Calendar.lean 56

Össze kell kapcsolni a halált, a második napon a folyamatos élet hiánya, a harmadik napon az új válasz és a személyes válaszra vonatkozó szabályt egy hálózatban. A harmadik napon kapunk egy első visszatérést, és egy idő a halál utáni életre.

## 66

**Milyen pontosan mutatja be egy friss válasz a napot?**

Ne felejtsd el a válaszokat, és csak az életed naptárát változtasd meg. Találd meg azokat a bejegyzéseket, amelyekre "élő" kell, és azokat, amelyek üresen maradhatnak.

Calendar.dies Calendar.lean 73

Bármelyik visszatérési dátumot választjuk az első nap után, az első nap megfelel a halott meghatározásának.

Calendar.when Calendar.lean 76

Egy naptárban, ahol az élet egy adott naptól kezdődik, az az első nap, amikor újra életre kelünk.

Calendar.test\_at Calendar.lean 84

Ha a személy visszajön az átadás idejére, és az átvétel idejére küld, a halál, a személyes beszéd és az átadás egyaránt megfelelhet az ilyen típusú kísérlet feltételeinek.

Calendar.any\_time Calendar.lean 91

Az új válasz és az összes küldő adat rögzítve marad. Az első életre kelés bármelyik nap után, az első nap után, a válasz napjáig és azt is beleértve történhet.

Calendar.fixed\_data Calendar.lean 98

A harmadik napon ugyanaz a válasz illik a második napon történő visszaküldésre és a harmadik napon történő első visszaküldésre egyaránt.

Calendar.actual\_third Calendar.lean 106

Egy konkrét példa az első napon hal meg, a második napon nincs élet, a harmadik napon új válasz és az első visszatérés aznap. Ezek a feltételek együtt maradhatnak.

Coverage.sound Coverage.lean 26

"Az ember csak akkor beszélhet, ha él" pontosan azt kívánja, hogy a személyes beszéd minden pillanatát az élet pillanatainak számítsuk.

Coverage.range Coverage.lean 31

Tekintettel arra, hogy milyen időket élünk, és milyen hosszú lehet az élet, a megengedett naptárak pontosan ezen határok között vannak, és magukban foglalják a személyes beszéd minden napját.

Coverage.extremes Coverage.lean 38

Ha a feltételeknek van megoldása, a lehető legkisebb és legnagyobb élő napok adnak érvényes naptárakat.

Coverage.complete Coverage.lean 47

Bármennyi dátumot is nevezünk, hogy ellenőrizzük, hogy a szükséges államok minden engedélyezett naptárban tartják-e, csak a két szélsőséges naptárat kell ellenőriznünk.

## 67

**Mennyire tudjuk kiterjeszteni a tevékenységünk jelentését?**

Hasonlítsuk össze az egy intervallumról való kérdezést azzal, hogy sokszor vagy akár végtelenül sokszor kérdezzük.

Coverage.forced Coverage.lean 57

Mivel nincs más életre vonatkozó törvény, egy nap garantáltan az élet napja, pontosan akkor, amikor a meglévő feljegyzés vagy a megerősített személyes beszéd megköveteli.

Coverage.excluded Coverage.lean 61

Ha a korlátok összeillik, a személynek egy adott napon pontosan akkor kell meghalnia, amikor az élet megengedett tartama kizárja.

Coverage.after\_iff Coverage.lean 65

Ahhoz, hogy az élet legalább egyszer biztos legyen egy adott nap után, egy feljegyzésnek vagy személyes beszédnek legalább egy későbbi napot kell kényszerítenie arra, hogy az élet napja legyen.

Coverage.finite\_limit Coverage.lean 74

Ha a független garanciák és a személyes üzenetek egy véges időpontban megállnak, akkor mindig hozzáadhatunk egy későbbi napot élet nélkül. Az örök élet folytatása bizonyítás nélkül marad.

Sequence.earlier Sequence.lean 15

Ha a két tárgyalás korábbi feljegyzései teljes egészében megegyeznek, akkor a határvonalat korábban mozgathatjuk, és a későbbi válaszkülönbség még mindig fennmarad.

Sequence.forever Sequence.lean 21

A halál, a következő nap folytatódó élet hiánya, a szükséges személyes szerep és a valódi új válaszok minden nap a harmadik naptól kezdve elegendőek ahhoz, hogy a harmadik naptól a további élet nap mint napját megteremtsék.

Sequence.past Sequence.lean 46

Egy olyan rendszer, amely minden egyes vizsgálatban egy adott időben csak egy jelet küld, teljes egészében az adott pillanatban már rendelkezésre álló információkon működik.

Sequence.laws Sequence.lean 53

Ha az összes próba esetében eltérő a jelzés ideje, akkor ez az egyjelű jelzés megfelel a hálózati feltételeknek.

Sequence.base Sequence.lean 67

Még ha egy jelzés is van a kísérletre, akkor is lehet közös forrásunk és egy elkerülhetetlen poszt, ami továbbítja az összes információt.

## 68

**Egy folyamatos válaszáramlás és egy folyamatos élet**

A harmadik naptól kezdve minden nap történő tesztelés a legbiztosabb garanciát ad az időre vonatkozóan. Hogy azonosítsuk a személyt, még mindig szükségünk van két egymással átfedett engedélyre.

Sequence.voice Sequence.lean 74

Ezek a próbákat a személyes beszéd szabály betartja, ha és csak ha minden beszélő él minden pillanatban, amikor az a személy beszélhet.

Sequence.ask Sequence.lean 84

Hasonlítsuk össze a korábbi jelzéssel rendelkező kísérletet a későbbi jelzéssel rendelkezővel. Új különbséget észlelhetünk, amikor a korábbi jel kialszik.

Sequence.repeated Sequence.lean 100

A kísérleteket úgy rendezzük, hogy a harmadik naptól kezdve minden nap lehessen jelzést kapni. Ezután naponta új válaszokat tesztelhetünk.

Sequence.achieved Sequence.lean 106

Konkrét példát adunk, amely megfelel az összes hálózati feltételnek, és az első napon hal meg, a második napon nincs élet, a harmadik naptól kezdve pedig minden nap új válaszokra tesztelik.

Sequence.intermittence Sequence.lean 120

Még a végtelen sok érvényes új válasz a harmadik, ötödik, hetedik napon és így tovább is teret hagy egy napnak, élet nélkül.

Identification.utterance Identification.lean 20

Ha a kísérletek csak egy időközönként különböznek egymástól, és az azonos korábbi feljegyzések különböző új válaszoknak adnak helyet, az elkerülhetetlen postai küldés valójában valamit küld abban az időközben legalább egy kísérletben.

Identification. earlier\_source Identification.lean 38

Ebben a determinisztikus hálózatban a korábbi rekordok ellenőrzése a hálózaton át egyenértékű a korábbi rekordok ellenőrzésével a közös forrásnál.

Identification.listed Identification.lean 46

Ha csak a felsorolt személyek küldhetnek üzenetet, a listán szerepelnie kell az új válasz intervallumában elkerülhetetlenül beosztott személynek.

Identification.identify Identification.lean 54

Két intervallum új válaszokat ad. Ha ugyanaz a személy ugyanazt a pozíciót tölti be, és mindkét listán csak egy jelölt szerepel, akkor azonosíthatjuk azt a személyt.

## 69

**Hogy lehet két teszt B-t azonosítani?**

A személy azonosítására szolgáló általános érvelés után három rögzített jelöltet egyenként ellenőrizni kell. Egy lista megmondja, hogy kik jogosultak erre. Még mindig meg kell állapítanunk, hogy ki cselekedett.

Identification.named\_date Identification.lean 63

A hálózat és a két válasz segítségével azonosítsa a közös állást és a személyt, aki azt tartja. Adjuk hozzá a megerősített halált, a második napon nincs élet, és a személyes beszéd szabályát, hogy megállapítsuk, hogy a harmadik napon jön vissza.

Identification. named\_series Identification.lean 81

A harmadik naptól kezdődően minden egyes időszakban új válaszok vizsgálatát is előírni kell. Ezután ugyanazon személy továbbélése következik, akit a két listán azonosítottak.

Lists.overlap Lists.lean 38

Csak B lehet a jogosultak listáján mindkét időközönként.

Lists.not\_single Lists.lean 41

Minden listán két különböző jogosult személy van. Egyik lista sem azonosít egyetlen jelöltet.

Lists.past Lists.lean 46

A három személyes kísérletben sosem használunk olyan információt, ami csak később érkezik.

Lists.laws Lists.lean 56

Ez a három emberre alkalmas vezeték-terv minden feltételt teljesít az adás átviteléhez.

Lists.pin Lists.lean 69

Ebben az eszközben, amikor egy emberi állvány jelzést küld, a vezeték azonosítja a B állványt és az adott vizsgálathoz kijelölt időt.

Lists.access Lists.lean 79

Az eszköz minden személyes kimenete megfelel a jogosultsági követelményeknek az előfordulási időpontban.

Lists.personal Lists.lean 84

B-vel a parancsnokság alatt minden emberi kimenetel a készülékből akkor történik, amikor a felelős személy még él.

Lists.before Lists.lean 89

A példában B korábban élt, az első napon meghalt, a második napon pedig még mindig halott.

## 70

**A váltás a korábbi idő meghatározás ellentéte**

Először nézd meg a három személyre vonatkozó példát, majd hasonlítsd össze az élet naptárát az előző könyvvel. A összehasonlítás a korábbi értelmezéseket külön-külön tartalmazza.

Lists.repeated Lists.lean 92

A harmadik naptól kezdődő minden időközben két olyan tárgyalást találunk, amelyek története egészen addig azonos volt, és azután különböző válaszokkal.

Lists.realized Lists.lean 110

A példában, amit építettünk, találunk egy egyedi első elkerülhetetlen posztot, és B-t azonosítjuk a tulajdonosának. Megállapítottuk, hogy B először a harmadik napon tér vissza az életbe, és a negyedik napon életben marad.

Lists.continued Lists.lean 116

Ugyanez a három személyre kiterjedő kísérlet megfelel a teszt napi folytatásának feltételeinek is. Ez a harmadik naptól kezdve életfolyamatot biztosít.

Lists.relay Lists.lean 124

A és C vegyenek sorra. Egy élő, felhatalmazott személy még mindig elküld minden üzenetet, míg B egész idő alatt halott maradhat.

Comparison.exact17 Comparison.lean 28

Az előző könyvben elfogadott értelmezés szerint a 17. pont egyenértékű az első életre való visszatéréssel, az emberi természet szerint a harmadik napon.

Comparison.transport17 Comparison.lean 36

Ha a személyt és a halálozás napját egyértelműen összevetjük, a 17. pont az előző könyvben és az első visszatérés a harmadik napon az új naptárban, azt jelentik, hogy egymás.

Comparison.pattern17 Comparison.lean 41

Az előző könyv már megköveteli az élet folytatását. Ha a 17. pont érvényes, akkor minden nap a halál után.

Comparison.projection Comparison.lean 56

Csak hasonlítsuk össze az élet naptárát a halál napjával. Bármelyik naptár, amely megfelel a 17. tételeknek, az előző könyvből származó példányt is illeszthet, ahol mind a 31 tétel érvényes. Ez az eredmény csak az oszlopra vonatkozik.

Comparison.instantiates Comparison.lean 68

A harmadik naptól kezdődő folyamatos élettartamú példa megfelel az előző könyvben szereplő, mind a 31 elemet teljesítő modell időoszlopának.

## 71

**Összehasonlítás az előző kötet 17. számával**

Csak a halál napjától kezdve ellenőrizze az élet naptárát. Az előző könyvben szereplő egyéb feltételeket még mindig külön kell megadni.

Comparison.never Comparison.lean 73

A naptár, amelyik nem tér vissza az életbe, nem illeszkedik a 17. ponthoz az előző könyvben.

Comparison.old\_independent Comparison.lean 77

Ugyanaz a rögzített üzenet és személy két naptárba is belefér. Az egyik megfelel a korábbi teljes példa időoszlopának. A másik még a 17. pontot sem teljesíti.

Comparison. fresh\_independent Comparison.lean 87

Még ha egy új válasz és egy valódi életre való visszatérés is megállapítható, az első dátum változhat. Az egyik naptár megfelel a korábbi időfeltételeknek, a másik pedig nem.

Comparison.alternative Comparison.lean 102

Amint megegyezik a személy és az idő, megerősítse a második napon az élet hiányát, és egy új személyes választ a harmadik napon. A 17. pont következik a korábbi olvasat alatt.

Comparison.nonvacuous Comparison.lean 111

Egy érvényes adatkészlet valóban teljesíti ezeket a további követelményeket együtt. A következtetés a feltételek között semmilyen ellentmondás nélkül érvényes.

Comparison.complete\_time Comparison.lean 121

Minden nap új válaszokkal és a többi követelmény teljesítésével a naptár egy teljes régebbi modellbe illeszkedhet. A korábbi példa még mindig a többi oszlopot szolgálja.

Comparison.gaps\_matter Comparison.lean 132

A harmadik napon történő első visszajelzéssel is a válaszokat váltogató napok közötti résekkel rendelkező naptár nem felel meg a korábbi folytonosság követelményének. Nem illik a 17. pont teljes szövegéhez.

Comparison.read\_day Comparison.lean 143

Válasszon ki egy kezdő dátumot és egy személyt. Ha a naptárak igazából egyeznek, ellenőrizni tudjuk, hogy ki volt az első, aki átkereste őket.

## 72

**Vissza a feltételezéshez, hogy valami létezik**

Bármely nem üres tartományban betölthetünk két ellentétes életnaplót, ha a többi matematikai feltétel a naptárat szabadulja meg.

Comparison.named\_route Comparison.lean 150

Nyitva hagyjuk, hogy melyik szerepe döntő. A hálózatból, a két képesítési listából és az új válaszokból tudjuk, hogy ki vállalja a feladatot, és hogy az első helyreállítás a harmadik napon történik. Az előző kötetben szereplő személlyel azonosítani ezt a személyt, külön érveket igényel.

Comparison.three\_people Comparison.lean 161

A három személyre vonatkozó példa az előző kötet 17. pontjával összhangban álló naptárat ad. A dátumok sorakoznak. Még nem tudjuk megállapítani, hogy a kísérletben szereplő személy a történelmi Jézus.

Comparison.no\_name\_rescues Comparison.lean 171

Egy olyan példa esetében, ahol senki sem él újra a halál után, még a nevek és dátumok szabad választása sem tud egyeztetni a 17. ponthoz.

Comparison.necessary\_part Comparison.lean 186

Ha egy személy élet- és halálnaplója megfelel a korábbi kötet teljes mintájához, akkor a mintának a 17. pontjához is megfelel.

Comparison.arbitrary\_name Comparison.lean 197

Válasszon bármelyik jelöltet. Két naptárat össze tudunk egyeztetni a második napig. Ezután az egyik megfelel a teljes korábbi példa idős oszlopának, a másik pedig nem teljesíti a 17. tétel teljesítését.

Comparison.free\_background Comparison.lean 216

Bármely további háttér, egy nem üres példával, amely szabadon hagyja az élet naptárát, még mindig lehetővé teszi a két ellentétes befejezést.

Comparison. from\_bare\_existence Comparison.lean 224

Egy nem üres tartomány önmagában sem garantálja, hogy valaki meghal és visszatér, ahogy a 17. pont előírja, és nem zárja ki a teljes korábbi példához illeszkedő naptárat.

Oldalak · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[A lét belső szerkezete](book-3-1.md#1)

[Olvasási útmutató](README.md) · [Olvasd együtt (5)](lessons.md) · [Bibliai részek (66)](scripture.md) · [Bibliai kérdések (265)](questions.md) · [Amit feltételezünk (144)](premises.md) · [Mit következtethetünk (49)](claims.md)
