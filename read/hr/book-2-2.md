# Credo · 2 · Od postojanja do Krista? · 41–72

[Vodič za čitanje](README.md) · [Čitajte zajedno (5)](lessons.md) · [Biblijski odlomci (66)](scripture.md) · [Biblijska pitanja (265)](questions.md) · [Što pretpostavljamo (144)](premises.md) · [Što možemo zaključiti (49)](claims.md)

Hrvatski · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Indeks jezika](../../LANGUAGES.md)

> Ovaj prijevod je napravio računalo i može sadržavati pogreške. Usporedite ovaj prijevod s originalom prije nego što podučavate iz njega. Tekst na engleskom jeziku pojavljuje se tamo gdje nedostaje prijevod.

Ovo čitateljsko izdanje slijedi izvorne brojeve stranica. Provjerite original za dijagrame, formule i eksperimente.

Stranice · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Kako ćemo reći "barem toliko"?**

Prvo se pobrinite da možemo prebrojati potrebni broj predmeta. Zatim povežite manja pitanja u tabelu s odgovorima po brojevima.

Equality.fill\_depth Spectrum.lean 43

Tražeći uzastopno više različitih objekata dodaje se isti broj ugnežđenih kvantifikatora.

Equality.makes\_space Spectrum.lean 50

Kad jednom pronađemo određeni broj različitih objekata, ni jedan kraći popis ih ne može sve sadržavati.

Equality.fill\_correct Spectrum.lean 64

S obzirom na neke različite predmete u ruci, možemo pronaći potreban broj svježih točno kada je ukupni kapacitet dovoljan.

Equality.atLeast\_correct Spectrum.lean 85

Rečenica koju smo napisali za "barem ovoliko" stvarno izražava donju granicu brojanja.

Equality.capacity Spectrum.lean 88

Soba s određenim brojem mjesta može smjestiti grupu točno kada ljudi nisu brojniji od mjesta.

Equality.sharp Spectrum.lean 98

Da biste testirali postoji li barem još jedan objekt, zaustavljanje jednog kratkog daje pogrešan odgovor. Uopće ne možemo spustiti granicu na provjeru.

Equality.word\_ok Spectrum.lean 109

Pisanje programa da ili ne kao logičke rečenice čuva njegov odgovor.

Equality.yes\_branch Spectrum.lean 112

Kada je uvjet istinit, trebamo samo prvi od dva odgovora.

Equality.no\_branch Spectrum.lean 117

Kada uslov ne uspije, trebamo samo drugi odgovor.

## 42

**Koja pitanja su izvan samog jezika?**

Koristimo samo logiku prvog reda, jednakost i varijable bez daljnjeg značenja. Dodavanje imena, boja ili odnosa zahtijeva novu studiju.

Equality.profile\_correct Spectrum.lean 126

Pretvorite odgovore za svaki broj u niz pitanja. Za svaki broj iznad izabrane granice, ponovno koristite konačni odgovor.

Equality.profile\_depth Spectrum.lean 140

Pitanja o brojanju ostaju unutar izabrane granice gniježđenja.

Equality.sizes\_only Spectrum.lean 153

U jeziku s jednakosti samo, svaka rečenica bez otvorenih varijabli može biti zamijenjena kombinacijom praga na brojanju. To djeluje u konačnim i beskonačnim područjima.

Equality.spectra Spectrum.lean 165

Popisajte vrijednosti istinitosti za svaku veličinu počevši od nule. Rečenice koje koriste samo jednakost izražavaju točno one liste koje se na kraju prestanu mijenjati.

Equality.formula\_fixed Spectrum.lean 189

Sa samo jednim mjesta preostala identificirati predmet i bez dodatnih imena ili rodbine, preimenovanje sve čuva presudu.

Equality. formulas\_cannot\_name Spectrum.lean 193

Ako formula ove vrste bira točno jedan objekt, ne može biti dva različita objekta za početak.

Equality.no\_parity Spectrum.lean 197

Nijedna rečenica koja koristi samo jednakost ne može testirati je li veličina parna za svaku pozitivnu konačnu veličinu.

Equality.nat\_room Spectrum.lean 205

Koliko god mjesta navedemo, postoji dovoljno različitih prirodnih brojeva da ih popunimo.

Equality.no\_finiteness Spectrum.lean 209

Svaka rečenica koja koristi jednadžbu koja vrijedi u svakom konačnom nepraznom području također vrijedi u beskonačnom području svih prirodnih brojeva.

## 43

**Postoje ovdje i postoje svugdje**

Neophodnost je uvijek u odnosu na mogućnosti koje priznajemo. Pronaći nešto ovdje ne daje nam pravo pretpostaviti svaki slučaj je neprazna.

Possibility.unavoidable Possibility.lean 21

Kada svaka stvar mora doći sa svim što joj je potrebno, slučaj je neprazan upravo kada je prisutan zajednički izvor.

Possibility.necessary\_iff Possibility.lean 25

Kada se poštuju sve ovisnosti, zajednički izvor je prisutan u svakom slučaju točno kada je svaki slučaj neprazan.

Possibility. one\_necessary\_source Possibility.lean 30

Kombinuj tri pravila za zajednički izvor sa dva uvjeta na svakom svijetu. Svaki svijet je neprazan i sadrži sve što članovi trebaju. Onda je jedan jedinstveni izvor prisutan svugdje.

Possibility. path\_characterization Possibility.lean 42

Svaki popis koji poštuje ovisnosti i uključuje A mora uključivati B točno kada možemo pratiti ovisnosti od A do B.

Possibility. robust\_necessity Possibility.lean 46

Među svim nepraznim popisima koji poštuju ovisnosti, samo je zajednički izvor neophodan za svaki popis.

Possibility. no\_modal\_shortcut Possibility.lean 59

Čak i s nečim ovdje i jedinstvenim izvorom u dijagramu, dozvoljavajući jednu praznu listu isključuje bilo što što je prisutno svugdje.

Possibility.shifting Possibility.lean 69

A i B se izmjenjuju. Netko je uvijek prisutan, ali nitko nije uvijek prisutan.

Possibility. common\_by\_omission Possibility.lean 82

Pretpostavimo da nijedna lista nije prazna, možemo kombinirati odsutnosti iz bilo koje dvije liste, a jedna lista je konačna. Barem jedna osoba nikad nije odsutna.

Possibility.endless\_loss Possibility.lean 106

Nastavite podići početnu točku liste cijelih brojeva. Svaka lista je neprazna i možemo je suziti. Na kraju svaki cijeli broj ispada.

Possibility. indistinguishable\_doubles Possibility.lean 114

Dvije osobe se uvijek mogu pojaviti zajedno čak i kad se sva pravila drže. Samo stalna prisutnost ostavlja jedinstvenost otvorenu.

## 44

**Ako su ljudi prisutni zajedno, zašto njihov broj još uvijek nije siguran?**

Sužavanje liste koliko god je moguće pokazuje samo da je svatko koji je ostao uvijek prisutan. Još uvijek moramo pitati možemo li ih razlikovati.

Presence.minimum Presence.lean 23

Ako možemo kombinirati odsutnosti i imati jednu konačnu listu, neka lista sadrži točno ljude koji su uvijek prisutni.

Presence.iff\_minimum Presence.lean 49

S obzirom na jednu konačnu listu, možemo kombinirati bilo koje dva seta odsutnosti točno kada postoji popis koji sadrži sve i samo ljude koji su uvijek prisutni.

Presence.unique\_pattern Presence.lean 55

Uvjeti na popisu osiguravaju da je uvijek prisutna barem jedna osoba. Svi ti ljudi dijele jedan obrazac izgleda.

Presence.unique\_bearer Presence.lean 61

Zahtijevati popis koji razdvaja svaki par različitih ljudi daje nam daljnje jamstvo da je uvijek prisutna samo jedna osoba.

Presence.joint\_room Presence.lean 72

U primjeru gdje je jedna osoba neobvezna, a sve ostale su uvijek prisutne, možemo zadržati odsutnosti iz dva popisa odjednom.

Presence.necessary\_room Presence.lean 80

U ovom primjeru svi osim opcionalne osobe su uvijek prisutni.

Presence.mem\_enum Presence.lean 92

Krajnji popis brojeva koje generiramo zapravo uključuje svaki broj u određenom rasponu.

Presence.any\_size Presence.lean 103

Svaki pozitivan cijeli broj može biti točan broj ljudi koji su uvijek prisutni. Čak i ako su popisi različiti, ti ljudi mogu dijeliti jedan obrazac izgleda.

## 45

**Kako pojedinačne ovisnosti formiraju put?**

Ovdje pratimo strelice od rezultata natrag do uvjeta. Završetak svake staze, ponovno spajanje grana i povezivanje dijagrama svaki rješavaju drugačiji problem.

Path.one Dependence.lean 20

Jedna izravna ovisnost je već put zavisnosti.

Path.append Dependence.lean 22

Ako možete doći do A i onda ići od A do B, spajanje dva puta vodi do B.

Path.along Dependence.lean 27

Svojstvo sačuvano duž svake ivice sačuvano je sve do drugog kraja bilo kojeg konačnog puta.

Ground.pinned Dependence.lean 56

Pronaći natrag iz točke bez preduvjeta vodi nas samo do same te točke.

Ground.bound Dependence.lean 61

Ako se svaka pretraga završi, možemo doći iz bilo koje točke do jedne bez dodatnih preduvjeta.

Ground.normal Dependence.lean 72

Ako svaka povratna potraga završi i svaka rascjepka se može ponovno spojiti, dostižemo samo jednu krajnju početnu točku sa određenog mjesta.

Ground.transport Dependence.lean 90

Ako se svaka potraga prema unatrag završi i grane se mogu ponovno spojiti, dvije točke povezane kada ignoriramo smjerove strelica vode natrag do iste krajnje početne točke.

Ground.one\_source Dependence.lean 100

Neprazna mreža, završetak svake potrage unazad, grane koje se mogu ponovno spojiti i povezan dijagram zajedno jamče jedinstven zajednički izvor.

Forks.without\_contact Forks.lean 11

Održite završetak i pravilo za viljuške, ali dopustite dvije izolovane točke. Možemo izgubiti zajednički izvor.

Forks.without\_join Forks.lean 28

Održi povezanost i prekid, ali neka jedna stvar zavisi od dva nepovezana stanja. Opet možemo izgubiti zajednički izvor.

## 46

**Isključuje li postojanje izvora beskonačno vraćanje unatrag?**

Mogućnost da se na kraju stigne na isto mjesto razlikuje se od toga da svaki put dođe do kraja.

Ground.near\_forward Dependence.lean 106

Svaki put koji možemo slijediti duž strelica ostaje otvoren nakon što izbrisamo smjernice.

Ground.near\_backward Dependence.lean 111

Izbriši uputstva i možemo slijediti put uzduž strelica u obrnuto.

Ground.conditions Dependence.lean 116

Uz zajednički izvor nema izoliranih dijelova. Grane svake vilice mogu se susresti na izvoru.

Ground.exact Dependence.lean 122

U nepraznoj mreži gdje se svaka pretraga prema unatrag završava, imati jedinstveni zajednički izvor jednako je da ste povezani sa svakom rascjepkom koja se može ponovno pridružiti.

Ground.unique\_primitive Dependence.lean 126

Kada imamo zajednički izvor bez preduvjeta, nema druge nezavisne početne točke na dijagramu.

Ground.rank Dependence.lean 129

Ako se razina označena prirodnim brojem smanjuje s svakim korakom unazad, potraga se mora završiti.

Forks.without\_stop Forks.lean 51

Svaki broj ovisi o većem broju. Dijagram je povezan i grane se mogu susresti, ali nikad ne dostignemo početnu točku.

Forks. termination\_not\_required Forks.lean 76

Na svakom koraku možemo ići ravno do nule ili nastaviti ići do većih brojeva. Još uvijek postoji jedinstveni zajednički izvor, ali neki putevi nikad ne završe.

## 47

**Što možemo naučiti iz tih zapisa?**

Da bi se mogao pronaći odgovor, potrebno je samo dopisivanje. Ostaje otvoreno da li je itko naučio da ga koristi ili može kontrolirati ishod.

Info.readable\_iff Information.lean 35

Možemo tražiti odgovor samo iz signala točno kada je odgovor isti u bilo kojoj dvije situacije koje daju taj signal.

Info.complete\_iff Information.lean 45

Signali su odgovor na svako pitanje o ispitivanjima ako i samo ako različita ispitivanja uvijek daju različite signale.

Info.propagate Information.lean 54

Pretpostavimo da postoji jedan zajednički izvor, svaka pretraga prema unatrag završava i ulazi određuju rezultate nizvodno. Identični zapisi na izvoru onda daju identične zapise u cijeloj mreži.

Info.source\_criterion Information.lean 63

U ovoj determinističkoj mreži izvor može razlikovati sva ispitivanja točno kada ih zapisi cijele mreže zajedno mogu razlikovati.

Info.first\_difference Information.lean 71

Ako se mreža mijenja i ulazi određuju rezultate nizvodno, samo se izvor može mijenjati, dok svi njegovi izravni ulazi ostaju fiksni.

Info.frozen Information.lean 83

Kada ulazi određuju rezultate nizvodno i svaka potraga za pozadini završi, fiksiranje zajedničkog izvora fiksira cijelu mrežu.

Info.powers Information.lean 87

Ako signal razlikuje svaki slučaj, biti u mogućnosti postaviti ga na bilo koju moguću vrijednost jednako je mogućnosti ostvariti bilo koji mogući opis slučaja.

Info.signal\_not\_control Information.lean 96

Isti prikaz razlikuje dvije situacije. Jedan kontroler može odabrati oboje, a drugi može odabrati samo jedan. Vidjeti razliku ne daje nikakvu garanciju kontrole.

Info.internal\_limit Information.lean 106

Ako svaka država može kodirati samo jedno pitanje, na popisu će nedostajati barem jedno pitanje za da ili ne o državama.

Info.two\_laws Information.lean 118

Dvije točke s jednom jednosmjernom ovisnošću ispunjavaju sva tri uvjeta. Putovi se završavaju, grane se mogu ponovno spojiti i dijagram je povezan.

Info.need\_local\_law Information.lean 129

Dopustite da se tačka nizvodno sama promijeni. Izvor može ostati fiksna dok kombinirani zapisi još uvijek reći dva slučaja odvojeno.

## 48

**Kako možemo povezati dva imena?**

Prvo zahtijevaju dosljedne tragove. Pročitajte sve veze u oba smjera i slijedite ih jednu po jednu.

Names.rev Names.lean 25

Ako lanac tragova iste osobe vodi od A do B, vodi i od B do A.

Names.trans Names.lean 30

Ako dokazi povezuju A i B kao istu osobu, i povezuju B i C na taj način, povezuju A i C.

Names.same Names.lean 32

Ako je svaki trag istog čovjeka pouzdan, lanac tih tragova još uvijek identificira jednu osobu.

Names.conflict Names.lean 40

Ako pouzdani zapis kaže da se imena iz dvije različite skupine odnose na različite ljude, ljudi iz tih skupina moraju biti različiti.

Names.card Names.lean 48

Dva imena su povezana istovjetnim vezama točno kada su popisi imena dostupni iz svakog istovjetni.

Names.faithful Names.lean 55

Bez sukoba, možemo dodati različitu osobu svakoj povezanoj grupi imena i zadovoljiti sve tragove.

Names.consistent Names.lean 59

Pridjeljivanje svih imena ljudima je moguće upravo kada nijedan par koji se eksplicitno naziva različitim nije također povezan vezama iste osobe.

Names.equality Names.lean 65

Uz dosljedne tragove i ne ograničava broj ljudi, dva imena moraju se odnositi na istu osobu samo ako je lanac istih osoba tragovi ih povezuje.

## 49

**Kada možemo isključiti drugu osobu?**

Možemo li spojiti dva imena? Usporedi s sličnim pitanjem u mreži. Ako svi moraju proći kroz jednu osobu, da li to isključuje druge uspješne timove?

Names.fuse Names.lean 71

Kad zamijenimo Bs broj s As, oboje imaju isti broj.

Names.changed Names.lean 73

Kada spojimo samo dvije grupe brojeva, svi prethodno različiti brojevi koji postaju jednaki moraju doći iz te dvije grupe.

Names.can\_merge Names.lean 82

Ako nema dokaza da su dvije grupe imenovale različite ljude, tretiranje ih kao jednu osobu i dalje odgovara svakom poznatom stanju.

Names.inequality Names.lean 92

Uz dosljedne tragove, dva imena moraju se odnositi na različite ljude ako i samo ako barem jedan trag između dvije grupe kaže da su ljudi različiti.

Names.undecided Names.lean 98

Bez nijednog lanca ni dokaza o različitim ljudima, možemo dogovoriti jedan slučaj sa jednom osobom i drugi sa dvije.

Names.elimination Names.lean 104

Ako je lista stvarno uključuje sve i smo isključili sve druge kandidate, možemo identificirati jedan koji ostaje.

Network.aligns Network.lean 10

U testnoj mreži osoba koja odlučuje da li tim pokriva sve rute je ta osoba kroz koju mora proći svaka ruta do javnog terminala.

Network.one Network.lean 24

Označite i oba terminala kao ljude. Još uvijek postoji samo jedna osoba kroz koju svi putevi moraju proći.

Network.both\_teams Network.lean 36

Da jedna osoba može pokriti sve rute. I ostali mogu uspjeti pokrivanjem oba terminala.

Network.weaker Network.lean 44

Čak i sa samo jednom osobom na svakoj ruti, obje ekipe u diviziji mogu uspjeti. Dva zahtjeva razlikuju se po snazi.

## 50

**Koje točke mora proći svaki put?**

Navedite koje točke možemo koristiti duž puta. Ako postoji put kroz tu regiju, možemo proučiti koje točke svaka ruta treba.

Route.start Routes.lean 19

U regiji koja omogućuje potpunu rutu mora se uključiti i početna točka.

Route.last Routes.lean 24

Regija koja omogućuje potpunu rutu mora također uključivati i njezino odredište.

Route.relax Routes.lean 29

Proširite region i sve prethodno otvorene rute ostaju otvorene.

Route.prepend Routes.lean 34

Dodajte jedan korak ispred i uključite novu polaznu točku u regiji da biste napravili dužu rutu.

Route.append Routes.lean 38

Dvije staze koje se susreću na kraju u istoj regiji također čine put u toj regiji.

Route.plain Routes.lean 43

Uklonite ograničenja na točkama duž puta i sve prethodno otvorene rute ostaju otvorene.

Route.paths Routes.lean 48

Ako postoji put, možemo ga slijediti kada je svaka točka dozvoljena.

Route.tails Routes.lean 53

Iz svake točke uz dopuštenu rutu možemo nastaviti prema izvornom odredištu.

Route.trim Routes.lean 58

Uklanjanje točaka koje nisu dostupne s prethodnog polazišta čuva ovaj dio rute kroz trenutnu polazištu.

RouteOrder.closed Routes.lean 71

Ako se vraćanje korak po korak mora završiti, vraćanje barem korak po korak ne može trajati zauvijek.

RouteOrder.lower\_of\_ne Routes.lean 80

Doći iz točke A u drugu točku B zahtijeva barem jedan korak.

RouteOrder.no\_loop Routes.lean 85

Ako se svaka potraga za starim vremenom završi, nijedan pozitivan broj koraka ne može nas vratiti na isto mjesto.

## 51

**U kojem redoslijedu moramo proći kroz te točke?**

Prati poruku od primatelja do izvora. Ako svaki put natrag iz B prolazi kroz C, onda je C bliži izvoru nego B ili je B sam.

RouteOrder.antisym Routes.lean 89

Pretpostavimo da se svaka pretraga mora zaustaviti. Ako možemo pratiti A natrag do B i B natrag do A, oni moraju biti isti položaj.

RouteOrder.minimal Routes.lean 95

Kada se svaka pretraga prema unatrag završi, svaki neprazan skup kandidatskih točaka ima barem jednu od kojih ne možemo pratiti natrag do drugog kandidata.

RouteOrder.self Routes.lean 108

Svaka ruta koja počinje u jednoj točki uključuje tu točku.

RouteOrder.endpt Routes.lean 109

Sve rute do određenog odredišta uključuju to odredište.

RouteOrder.transfer Routes.lean 111

Ako se potrebna točka razlikuje od početne točke, ona ostaje neizbježna nakon bilo kojeg prvog koraka.

RouteOrder.below Routes.lean 114

Ako možemo doći do izvora, možemo doći do svake točke koja leži na svim putevima do njega.

RouteOrder.comesAfter Routes.lean 117

Svaki put do izvora prolazi kroz A. Svaki put od A do izvora prolazi kroz B. Dakle, izvorni put mora proći kroz B.

RouteOrder.if\_children Routes.lean 120

Prije nego što dođemo do izvora, ako je tačka neizbježna nakon svakog mogućeg prvog koraka, ona je već neizbježna.

RouteOrder.compare Routes.lean 127

Točke na svakom putu od određenog mjesta do izvora imaju redoslijed. Barem jedna od bilo koje dvije leži na svakom putu od druge do izvora.

RouteOrder.nearest Routes.lean 142

Iz bilo koje neprazne grupe zajedničkih neizbježnih točaka možemo odabrati onu koja je najbliža izvoru. Svi ostali moraju proći kroz njega da bi došli do izvora.

## 52

**Kada sastanci u paru podrazumijevaju da je jedna osoba prisutna u cijelom?**

Broji samo one točke koje su unaprijed označene kao ljudi. Trase mogu dijeliti stroj bez dijeljenja jedne osobe.

Bottleneck.flip Bottleneck.lean 25

Ako rute iz A i B dijele neizbježnu točku, zamjena A i B čuva tu činjenicu.

Bottleneck.backwards Bottleneck.lean 29

Ako se oznake na dvije staze ne preklapaju, zamjena staza ih ostavlja nespojene.

Bottleneck.consolidate Bottleneck.lean 35

Pretpostavimo da svaki mogući sljedeći korak unazad na ovoj strani dijeli neizbježnu osobu s drugom stranom. Možemo naći jednu osobu koju obje strane već moraju proći.

Bottleneck.advance Bottleneck.lean 48

Ako strane nemaju neizbježnu osobu zajedničku, strana koja još uvijek nedostaje izvoru može napraviti barem jedan korak unatrag i zadržati to imanje.

Bottleneck.lift Bottleneck.lean 55

Pretpostavimo da dvije rute dijele bez ljudi. Ako tačka koju želimo dodati ne dijeli nikoga s drugom rutom, možemo sigurno dodati taj korak.

Bottleneck.base Bottleneck.lean 63

Kada je jedan kraj već izvor i dvije strane ne dijele neizbježnu osobu, možemo izravno odabrati dvije rute koje ne dijele ljude.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Ako se svaka pretraga završi, dvije strane bez neizbježne osobe zajedničke imaju potpune rute koje ne dijele ljude uopće.

Bottleneck.pair\_iff Bottleneck.lean 92

Svaki par ruta praćen od dva primaoca dijeli osobu točno kada postoji jedna osoba ni jedna strana ne može izbjeći.

Bottleneck.common Bottleneck.lean 113

S obzirom na izvor i primatelja, pretpostavimo da se svaka pretraga završava i svaki par potpunih ruta dijeli osobu. Među ljudima na svakoj ruti, točno jedan je najbliži izvoru.

Bottleneck.from\_gate Bottleneck.lean 130

Ako je jedna osoba na svakoj ruti, bilo koje dvije rute će se, naravno, susresti s tom osobom.

Bottleneck.criterion Bottleneck.lean 133

Pod uvjetima naše mreže, testiranje da li svaki par ruta dijeli osobu je ekvivalentno testiranju jedinstvenog zajedničkog glasnika najbližeg izvoru.

Bottleneck.failure Bottleneck.lean 139

Ako nema osobe na svakoj rutu kroz mrežu, možemo odabrati dvije rute koje ne dijele ljude.

## 53

**Prati razlike u onome što primamo natrag do pošiljatelja**

Sastavi sve poruke primaoca zajedno. Ako ulazi određuju izlaze, razlika u izlazu vodi natrag do razlike uzvodno.

Transmission.trace\_change Transmission.lean 22

U mreži gdje ulazi određuju rezultate nizvodno, različiti zapisi kod primaoca nam omogućuju da pratimo put razlike sve do izvora.

Transmission. carries\_difference Transmission.lean 40

Ako se u evidenciji na daljnjem stupnju proizvodnje razlikuju dva ispitivanja, u evidenciji na svakom neizbježnom mjestu moraju se i oni razlikovati.

Transmission.clarity Transmission.lean 46

Ako primljeni zapisi razlikuju sve slučajeve, zapisi na bilo kojoj postaji zajednički za svaku rutu također ih razlikuju.

Transmission.source\_clear Transmission.lean 54

Ako primljeni zapisi razlikuju sve slučajeve, zapisi na izvoru također ih razlikuju.

Transmission.read\_together Transmission.lean 58

U tim uvjetima izvor i zajednički post mogu odgovoriti na iste 'da ili ne' pitanja o ispitima iz svog zapisa.

Transmission.source Transmission.lean 91

U uvjetima pune mreže postoji jedinstveni zajednički izvor. Prisutan je u svakom slučaju i njegovi zapisi razlikuju sva suđenja.

Transmission.channel Transmission.lean 97

Za takav izvor postoji točno jedan najbliži ljudski post zajednički za svaku rutu. Ona zauzima drugačije mjesto od izvora i razlikuje jednako mnoge iskušenja.

Transmission.combined Transmission.lean 104

Donošenje dva argumenata u jednu mrežu identificira jedinstveni zajednički izvor i zajednički post koji je najbliži njemu.

Transmission.no\_visibility Transmission.lean 111

Ako niže zapisi ne mogu razlikovati sva ispitivanja, možemo dati primjer gdje izvor razlikuje ispitivanja koja neizbježna post ne može.

## 54

**Kombinacija popisa od beskonačno mnogo ljudi**

Počnite sa općom matematičkom metodom. Dodajte jednu osobu u isto vrijeme i dopustite da se kombinira bilo koji lanac ugnežđenih lista.

Chain.le\_self Chain.lean 26

Svi na listi pripadaju toj listi.

Chain.antisym Chain.lean 28

Ako su dvije liste međusobno povezane, onda su na njima isti ljudi.

Chain.trans Chain.lean 31

Svi na listi A su na listi B. Svi na listi B su na listi C. Dakle, svi na listi A su na C.

Chain.member Chain.lean 34

Kombinuj ljude s nekoliko lista i svaki originalni popis je sadržan u kombiniranom.

Chain.extend Chain.lean 50

Dodavanje odabrane osobe zadržava sve već na listi.

Chain.compareWith Chain.lean 52

Uporedite bilo koju fazu s fazom koja ispunjava pravilo za dodavanje jedne osobe u isto vrijeme. Druga faza ili se uklapa u nju ili već sadrži svoj sljedeći korak.

Chain.tight Chain.lean 72

Svaka etapa koju napravimo prema specifikaciji ispunjava pravilo za dodavanje jedne osobe u isto vrijeme.

Chain.tower Chain.lean 102

Sastavovi uzgojeni na određeni način mogu se uspoređivati. Od bilo kojih dva, jedan mora obuhvatiti drugi.

Chain.top Chain.lean 108

Odaberite novog kad god netko nedostaje i dopustite da se kombiniraju ugnežđene liste. Možemo na kraju uključiti sve.

Chain.induction Chain.lean 120

Pretpostavimo da se neka svojstvo drži za praznu listu, preživi dodavanje bilo koje osobe i preživi kombiniranje ugnežđenih lista. Onda se drži za popis svih.

## 55

**Koliko su tri pravila glasanja zajedno?**

Više glasova za ne može nauditi. Preokretanje svakog glasa preokreće rezultat. Brojanje redova i stupova daje isti odgovor na svakoj kvadratnoj tablici.

Selection.endpoints Selection.lean 31

Ako više glasova za ne može nauditi i preokretanje svih glasova preokreće ishod, jednoglasno odbijanje gubi i jednoglasno odobrenje pobjeđuje.

Selection.exclusive Selection.lean 36

Prema tim dvama pravilima, dva tima bez zajedničkih članova ne mogu svaki od njih donijeti prijedlog na vlastiti način.

Selection.no\_split Selection.lean 40

Kada sva tri pravila glasa važe, dva tima koja izgube odvojeno također gube zajedno.

Selection.chain\_limit Selection.lean 68

Uzmi lanac ugnežđenih poraženih timova bilo koje dužine. Tri pravila jamče da čak i kombinirani tim gubi.

Selection.single Selection.lean 86

Čak i s beskonačno mnogo glasača, tri pravila osiguravaju da netko može donijeti prijedlog sa jednim glasom.

Selection.individual Selection.lean 95

Pretpostavimo da više glasova za ne može nauditi i preokretanje svakog glasa preokreće rezultat. Ako jedna osoba može pobijediti sama, prijedlog mora izgubiti bez te osobe.

Selection.identity Selection.lean 106

Ako rezultat svakog glasanja uvijek odgovara glasu A i glasu B, A i B moraju biti ista osoba.

Selection.exactly\_one Selection.lean 109

Zajedno, ova tri pravila daju jedinstvenog birača. Rezultat se uvijek slaže s odgovorom te osobe.

Selection.point\_laws Selection.lean 114

Odabir jednog glasača koji odlučuje unaprijed i uzimajući odgovor te osobe kao rezultat stvarno zadovoljava sva tri pravila.

Selection.as\_point Selection.lean 117

Ako se pravilo slaže s glasom jedne osobe u svakom glasovanju, to je ista funkcija kao da se glasovi čitaju izravno.

Selection.characterization Selection.lean 122

Svi tri uvjeta glasanja zajedno su jednaki tome da imate točno jednog glasača čiji glas uvijek određuje rezultat.

Selection.no\_anonymous Selection.lean 132

S dva različita čovjeka, ne možemo održati sva tri uvjeta i također inzistirati da zamjena bilo kojih dva glasa nikad ne mijenja rezultat.

## 56

**Što se može promijeniti ako odbacimo jedno pravilo?**

Provjerite tri uvjeta na malim primjerima. Zatim ga osobno pitajte o tome da li će pomoći svima zajedno i da li će pomoći svakoj osobi pojedinačno.

Choices.more\_mono Choices.lean 19

Kad većina od tri već odobrava, još jedan glas za ne može uzrokovati gubitak.

Choices.more\_dual Choices.lean 25

Preokrenite sva tri glasanja i većinski rezultat se također preokreće.

Choices.table\_result Choices.lean 33

Na istom trostrukom stolu, onaj koji prvi dobije većinu u redu, pobjeđuje, a onaj koji prvi dobije više u stupcu, gubi.

Choices.without\_exchange Choices.lean 36

Većinski glasovanje među trojicom ispunjava prva dva pravila. Bez pravila redova i stupova, jedna osoba ne mora odlučiti o ishodu.

Choices.without\_dual Choices.lean 46

Neka jedan glas za bude dovoljan. Više glasova za ne može nauditi i redovi i stupovi se slažu, ali preokretanje svih glasova može zadržati rezultat nepromijenjen. Nijedan glasač ne mora odlučiti.

Choices.without\_mono Choices.lean 62

Uvijek uzmite suprotno od određenog glasa. To poštuje preokret i redoslijed brojanja, ali još glasova može povrijediti. Pravilo ne kopira ničiji glas.

Choices.common Choices.lean 82

Pretpostavimo da uspjeh za sve zajedno slijedi tri pravila i da nijedan pojedinac nema dva nezavisna uspješna tima. Jedna i ista osoba odlučuje o uspjehu za svakog korisnika.

Choices. joint\_can\_hide\_backups Choices.lean 99

Čak i kad uspjeh svih ovisi o jednoj osobi, određeni korisnik može imati druge pomoćnike. U nastavku se navodi "svi zajedno" i "svaka osoba" odvojeno.

## 57

**Koga susrećemo na svakom putu?**

Tim uspijeva kada se na svakoj potpuni putanji susretne barem jedan član tima.

Cuts.increasing Cuts.lean 23

Kada tim pokrije sve rute prenosa, dodavanje ljudi održava sve rute pokrivene.

Cuts.presence Cuts.lean 28

S obzirom na primatelja i dostupni izvor, netko može pokriti svaki put sama točno kada je ta osoba na svakom putu.

Cuts.all\_or\_none Cuts.lean 40

Ako tim ne uspije, preostali ljudi moraju uspjeti. Ovaj uvjet je ekvivalentan zahtjevu da svaki par ruta dijeli osobu.

Cuts.sole Cuts.lean 61

Svi osim određene osobe ne uspijevaju čak i zajedno točno kada postoji ruta koja se ne susreće s drugim glasnikom.

Cuts.exact\_person Cuts.lean 76

Uspjeh tima ovisi samo o tome da li se određena osoba priključi točno kada se svaka ruta susreće s tom osobom i barem jedna ruta susreće samo s tom osobom.

Cuts.dual\_point Cuts.lean 89

U mreži s korijenom gdje se praćenje unatrag uvijek završava, točno jedna strana svake podjele uspijeva ako i samo ako je netko na svakoj ruti i jedina je osoba na barem jednoj ruti.

Cuts.coincide Cuts.lean 103

Za ova pravila o pokrivanju ruta, ako točno jedna strana uspije u svakoj diviziji, sva tri uvjeta glasanja već vrijede.

Cuts.no\_second Cuts.lean 111

Ako jedna strana uspije u svakoj podjeli, dvije različite osobe ne mogu pokriti sve rute.

## 58

**Sposobnost i spremnost pomoći**

Postoje dva načina da se koristi vaučer. Prvo odredite što se može učiniti i koliko to košta. Onda usporedi izbore pod različitim načinima ocjenjivanja.

Gift.singles Gift.lean 23

Ako imena ne utječu na rezultat, bilo koja dva ishoda koja su u korist samo jedne osobe trebala bi imati jednake rezultate.

Gift.strict\_iff Gift.lean 31

Pretpostavimo da svi pojedinačni primatelji broje jednako i da pomaže još jedna osoba uvijek poboljšava rezultat. Alternativa je bolje pomoći samo jednoj osobi, kad pomaže barem dvije.

Gift.capacity Gift.lean 57

Prema pravilima glasanja, ako svaka osoba nema nezavisni rezervni tim, točno jedan sudionik može donijeti uspjeh svima i potreban je svakom uspješnom timu.

Gift.outcome Gift.lean 74

Ako ključni sudionik može koristiti svima i odluči odustati od svog dijela, upravo drugi ljudi imaju koristi.

Gift.offered Gift.lean 78

Pod ovim pretpostavkama o sposobnosti i ocjenjivanju, postoji jedinstvena ključna osoba koja može prenijeti svoju korist drugima. Rezultat se poboljšava kada barem dvoje drugih ima koristi.

Gift.still\_more Gift.lean 90

Davanje određenoj osobi dodatnih bodova može još uvijek održati pravilo da zadržavanje svih trenutnih primatelja i dodavanje još jednog poboljšava rezultat.

Gift.reversal Gift.lean 101

Za iste dvije upotrebe vaučera, dodjeljivanje dodatnog značaja samo sebi može preokrenuti prednost, a istovremeno i dalje vrednovati svakog dodatnog primatelja.

Roster.sample Roster.lean 10

Uz dovoljno različitih objekata na listi, možemo usporediti svaki od datog broja oznaka s različitim objektom.

Roster.expand Roster.lean 25

Ako možemo povezati svaku osobu u A s drugom osobom u B, onda B ima mjesta za barem jednako puno ljudi kao A.

Roster.capacity\_of Roster.lean 29

Ako se svi uklapaju u konačan skup odvojenih sjedala, postoji točan broj. Možemo popisati toliko ljudi i ništa više.

Roster.finite\_score Roster.lean 41

Za svaku konačnu populaciju postoji način ocjenjivanja koji ignoriše imena i nagrade pomažući još jednoj osobi, a zadržavajući sve prethodne primatelje.

Roster.test\_case Roster.lean 81

Daj trojici ljudi iste mogućnosti za isplatu vaučera. Dva načina vrednovanja dodatnog primaoca još uvijek se ne mogu složiti oko odricanja vaučera.

## 59

**Vrijeme poruke i životni vijek pošiljatelja**

Dva su ispitivanja imala identične ranije podatke i različite kasnije odgovore. Na neizbježnoj postaji osoba mora govoriti osobno dok je živa.

History.view\_iff History.lean 54

Dva zapisa se slažu do vremena kada se podudaraju u svakom trenutku u ili prije tog vremena.

History.causal History.lean 62

Ako ulazi do svakog vremena određuju rezultate do tog vremena, cijela povijest ulaza određuje cijeli rezultat.

History.lost\_signal History.lean 68

Na postaji rezerviranoj za živu osobu koja govori osobno, nikakva poruka ne izlazi u trenutku kada je ta osoba mrtva.

History.silent History.lean 74

Pretpostavimo da se raniji zapisi slažu, osoba ostaje mrtva tijekom kasnijeg intervala i nitko ne može poslati poruku umjesto nje. Zapisi na pošti još uvijek se slažu u oba suđenja.

History.living\_window History.lean 85

Ako se raniji podaci slažu, ali novi odgovori razlikuju, a razlika mora proći kroz post gdje samo živa osoba može govoriti osobno, ta osoba je bila živa barem jedan trenutak između.

History.actual\_again History.lean 94

Povežite potvrđenu smrt s kasnijim trenutkom kada je ista osoba živa. To daje slijed života nakon smrti.

History.same\_bearer History.lean 101

Pod uvjetima punog sustava, pretpostavimo da je ista neizbježna osoba stvarno umrla. Novi odgovor koji ispunjava uvjete za osobni govor ukazuje na to da je osoba bila živa u datom intervalu.

History.next\_slot History.lean 110

Ako se vremenski raspon smanji na samo sljedeći interval, predmetna se aktivnost odvija u tom intervalu.

History.fresh\_origin History.lean 117

U mreži gdje se točke nizvodno ne mogu promijeniti bez razloga ili vidjeti budućnost, razlika u novim odgovorima mora odražavati novu razliku na izvoru.

## 60

**Testiranje unaprijed snimljenih i uživo snimljenih odgovora**

Terminal se povezuje samo s jednim stubom. Promjena žica može ostaviti izlazne ne promijenjen, tako da zapisi sami mogu nas dovesti do identificirati pogrešnu osobu kao neizbježno.

Relay.src Relay.lean 34

Uz ožičenje u relejskom eksperimentu, svaka točka vodi natrag do istog izvora koji ne ovisi o drugoj točki.

Relay.graph Relay.lean 43

Ova žica ispunjava tri uvjeta. Prateći nazad krajeve, grane se mogu ponovno spojiti i cijeli dijagram je povezan.

Relay.gate Relay.lean 52

Poslanik povezan s terminalom nalazi se na svakoj potpuni rutsi.

Relay.short Relay.lean 63

Za svaki terminal možemo dati potpunu rutu sa samo tri točke, terminal, osoba povezana s njim i izvor.

Relay.unique\_gate Relay.lean 69

Slijedite najkraću put. Nijedan glasnik osim onog povezanog s terminalom ne može biti na svakoj ruti.

Relay.first Relay.lean 77

Ovaj glasnik je zajednički glasnik najbliži izvoru.

Relay.signal Relay.lean 91

Pošaljite signal u izabranom trenutku i zapis signala razlikuje dvije ulazne vrijednosti.

Relay.echo Relay.lean 96

Ako prijem ne može prethoditi slanju i dva dnevnika slanja se dogovore do određenog vremena, odgođena isporuka ne može stvoriti raniju razliku.

Relay.causalPast Relay.lean 106

Kada se poruka pošalje na ili prije prijema, ovaj relay eksperiment ne koristi ulaz prije nego što postoji.

Relay.laws Relay.lean 117

Ako se slanje događa prije prijema ili se događa zajedno, eksperiment s relajem ispunjava sve ovdje navedene uvjete mreže.

## 61

**Kako razlika u vremenu utječe na našu prosudbu?**

Koristite interval 0 za život prije smrti i interval 1 za smrt. Uporedite objašnjenja poruke primljene samo u intervalu 2.

Relay.original Relay.lean 128

Izvor u eksperimentu je prisutan u svakom slučaju i njegov zapis razlikuje sve slučajeve.

Relay.channel Relay.lean 131

Neizbježna poruka zauzima drugu točku od izvora i prenosi dovoljno informacija da se svaki slučaj razlikuje.

Relay.chosen\_iff Relay.lean 135

Osoba je prvi neizbježni posrednik kojeg tražimo ako i samo ako veza zapravo prolazi kroz tu osobu.

Relay.timing Relay.lean 141

U ovom eksperimentu novi odgovor zahtijeva slanje nakon prvobitnog prekida i prijem do novog roka. Ti uvjeti su također dovoljni.

Relay.involved Relay.lean 170

Svaki ljudski post daje svoj izlaz u isto vrijeme. Zahtijevati da samo živi govore je stoga ekvivalentno zahtjevu da svi ti ljudi budu živi kada šalju.

Cases.died Cases.lean 26

Na oba kalendara osoba koju smo izabrali je bila živa ranije i mrtva prvog dana.

Cases.recovered Cases.lean 30

Na tim kalendarima prekidač za kasniji povratak u život točno određuje hoće li izabrana osoba ponovno živjeti.

Cases.still Cases.lean 39

Na kalendaru bez povratka u život, ta osoba ostaje mrtva od prvog dana.

Cases.old Cases.lean 57

Zapis koji je unaprijed napravljen omogućuje osobi da kasnije ponovno živi ili da ostane mrtva zauvijek. Oba slučaja odgovaraju eksperimentu.

Cases.newTrial Cases.lean 62

Alternativa u kojoj osoba ponovno živi i daje novi odgovor u to vrijeme također ispunjava sve uvjete.

Cases.late\_but\_old Cases.lean 67

Nepostojanje kašnjenja u dostavljanju ranijeg zapisa čini ga novim odgovorom u smislu identičnih ranijih zapisa nakon kojih slijede različiti odgovori.

## 62

**Kako funkcionira unaprijed izabrani scenarij?**

Pošalji mi broj na početku. Automatski sustav ga koristi za odabir odgovora. Ova konstrukcija dopušta bilo koju preglednu tabelu i ostavlja otvorenu njezinu izvedivost u stvarnom svijetu.

Archive.coding Archive.lean 38

Stavite zajednički format marker na svakom javnom zapisu i mi još uvijek može reći koji originalni sadržaj je isti.

Archive.key\_read Archive.lean 42

Dajte svakom ispitu svoj broj. Čitanje ga jednom razlikuje iskušenja.

Archive.read Archive.lean 47

Ako su javni zapisi bili odvojeni od početka, primjena istog formata objavljivanja održava ih različitim.

Archive.key\_iff Archive.lean 51

U ovoj konstrukciji dva različita ispitivanja mogu imati identične povijest na izvoru ili ključnom postu samo prije slanja broja.

Archive.causal\_iff Archive.lean 67

Možemo objaviti sve podatke na vrijeme bez korištenja budućih informacija ranije, točno kada različita ispitivanja imaju identične rezultate prije nego što dođe broj.

Archive.laws Archive.lean 89

Kada su ispitivanja imala različite zapise i nije bilo razlike prije nego što je broj stigao, naš sustav ispunjava sve zahtjeve za mrežu.

Archive.role Archive.lean 99

Predodređeni sustav još uvijek ima valjan zajednički izvor i neizbježnu poštu koja prenosi sve karakteristične informacije.

Archive.active Archive.lean 105

Sve dok je svatko živ kad se broj preda, kasnija automatska publikacija poštuje pravilo da ljudi govore osobno samo dok su živi.

Archive.fresh\_iff Archive.lean 112

Uz točan vremenski redoslijed, nova razlika se pojavljuje točno kada broj izađe nakon prvobitnog prekida i javni zapisi se razlikuju prema novom roku.

## 63

**Koliko vremena nam treba za javni zapis?**

Bez neovisnog ograničenja o tome kada je skript izabran, možemo zadržati svaku javnu poruku potpuno jednaku i još uvijek dati suprotne rezultate za život.

Archive.recordable Archive.lean 147

Pretpostavimo da svaki ispit ima različit javni zapis. Ako na početku dajemo brojeve, možemo dostaviti te tačne zapise bez obzira da li osoba kasnije ponovno dođe u život ili ne.

Archive.no\_public\_test Archive.lean 155

Dopustite da se skript izabere unaprijed i čak i javni zapis bilo koje dužine može se uklopiti u dva suprotna kalendara života. Oboje prolaze mrežu provjere.

Archive.compatible\_live Archive.lean 163

Neki zapisi koji se razlikuju tek kasnije mogu također potjecati od osobe koja se vratila u život i odmah odgovara. To ispunjava uvjete za istinski novi odgovor.

Archive.remove\_duplicates Archive.lean 171

Sjedinstvene javne zapise tretirajte kao jedan izlaz. Svaki izvorni ispit još uvijek može vratiti svoj potpuni zapis.

Archive.nobody Archive.lean 184

U jednoj priči o dvoje ljudi, jedan umire i ostaje mrtav dok drugi ostaje živ. Nitko ne živi poslije smrti.

Archive.stronger\_target Archive.lean 194

Ako dozvolimo da se to unaprijed dogovori, čak ni zapis koji slijedi određenu osobnu putanju ne može jamčiti nikakvu snažnu tvrdnju da netko mora ponovno živjeti nakon smrti.

Archive.existence\_only Archive.lean 202

Ako tvrdnja zahtijeva da barem jedna osoba živi nakon smrti, samo postojanje nečega ne može ga utvrditi u svakom nepraznom području i svakom kalendaru života.

Archive.both\_signs Archive.lean 209

U istom nepraznom domenu možemo organizirati da netko živi nakon smrti ili da to nitko ne učini.

Archive.all\_logs Archive.lean 217

Ako dopustimo unaprijed odabir skripte i neograničene tablice za pretraživanje, svaki skup javnih zapisa omogućuje suprotne ishode za život. To uključuje i ponavljanje zapisa.

## 64

**Što ista poruka može isključiti?**

Popravljanje javnog zapisa razlikuje se od popravljanja cjelovitih zapisa u svakoj točki. Čak i to drugo može ostaviti nesigurnost u kasnijem životu.

Cases.fresh Cases.lean 70

Primjer odgovora na licu mjesta ispunjava zahtjev za identičnim ranijim zapisima i različitim novim odgovorima na drugi dan.

Cases.same\_visible\_history Cases.lean 73

Ranije snimanje i odgovor na licu mjesta mogu koristiti istu žica i dati identične zapise na svakom javnom terminalu u svakom trenutku.

Cases.output\_is\_sensitive Cases.lean 79

Čak su i odgovori koji točno odražavaju dva različita ulazna podataka možda unaprijed zabilježeni.

Cases.both Cases.lean 86

Popravite imena, rute i sve poruke u mreži. Još uvijek imamo jedan kalendar u kojem osoba živi opet i jedan u kojem osoba nikada ne radi.

Cases.even\_identified Cases.lean 94

Čak i ako ista osoba ispunjava uloge izvora i glasnika, raniji zapis još uvijek dopušta oba ishoda za život.

Cases.strong\_independence Cases.lean 100

Svi ovi strukturni uvjeti zajedno s potvrđenom smrću ne jamče ni kasniji povratak u život ni daljnje odsustvo života.

Cases.stronger Cases.lean 108

Ako jača tvrdnja zahtijeva da izabrana osoba ponovno živi nakon smrti, uvjeti koji dijele ovi eksperimenti ne mogu jamčiti ni to jaču tvrdnju.

Cases.from\_existence Cases.lean 113

U ovom modelu, goli činjenicu nepraznog domena sigurno ne može utvrditi tvrdnje koje čak i jači eksperimentalni uvjeti ne uspijevaju utvrditi.

Cases.next\_life Cases.lean 120

Pretpostavimo da samo ta osoba može osobno govoriti na pošti, osoba je mrtva prvog dana i istinski novi odgovor se pojavljuje drugog dana. Osoba je živa na drugi dan.

## 65

**U koji dan je osoba prvi put živ opet?**

U slučaju da se radi o automatskoj reakciji, jedna osoba ispunjava dvije uloge i iste zapise pod različitim žičama odvojeno. Datum još uvijek treba dokaze za oba ograničenja.

Cases.realized Cases.lean 128

Za navedeno uvjetno zaključivanje postoji konkretan matematički primjer koji možemo zapisati. Pretpostavke nisu u proturječju.

Cases.machine Cases.lean 131

Dopustite da stroj odgovori nakon što osoba umre, a čak i potpuno novi odgovor kasnije ne daje nikakvu garanciju da je osoba bila živa.

Cases.no\_identification Cases.lean 139

Sačuvaj cijeli eksperiment, smrt i novi odgovor. Jedna osoba može popuniti i izvor i post, ili ih dvije osobe mogu popuniti odvojeno.

Cases. same\_records\_different\_gate Cases.lean 148

Održi poruke na svakoj točki i promjeni samo ožičenje. Druga osoba može postati ona kroz koju svaki put mora proći.

Calendar.unique\_time Calendar.lean 19

Nakon jedne smrti, dva različita datuma ne mogu biti prvi dan povratka u život.

Calendar.interval Calendar.lean 22

Da bi se utvrdio prvi povratak na dan, isključite život u međuperiodu i potvrdite život do tog dana. Zajedno su i one dovoljne.

Calendar.third\_iff Calendar.lean 34

Brojite dan smrti kao prvi dan. Prvi povratak na treći dan znači da je osoba još uvijek mrtva na drugi dan i živa na treći dan.

Calendar.date Calendar.lean 48

Ako je osoba mrtva svakog ranijega dana u intervalu i novi odgovor koji zahtijeva da se ta osoba provjeri na rok, možemo identificirati prvi dan povratka u život.

Calendar.inclusive Calendar.lean 56

Kombinuj smrt, neprekidno odsustvo života na drugi dan, novi odgovor na treći dan i pravilo koje zahtijeva osobni odgovor u jednoj mreži. Dobivamo prvi povratak na treći dan i vrijeme života nakon smrti.

## 66

**Kako točno novi odgovor usmjerava dan?**

Držite odgovore fiksne i mijenjati samo kalendar života. Nađi one koji moraju pisati "živo" i one koji mogu ostati prazni.

Calendar.dies Calendar.lean 73

Koji god datum povratka izabramo za ovaj kalendar, dan jedan odgovara definiciji smrti.

Calendar.when Calendar.lean 76

Na kalendaru gdje se život nastavlja i nastavlja od određenog dana, to je zaista prvi dan povratka u život.

Calendar.test\_at Calendar.lean 84

Ako se osoba vrati do vremena slanja i šalje do vremena prijema, smrt, osobni govor i prijenos mogu ispuniti uvjete u ovom tipu eksperimenta.

Calendar.any\_time Calendar.lean 91

Održi novi odgovor i sve podatke o slanju fiksne. Prvi povratak u život može pasti na bilo koji dan nakon dana jedan do i uključujući dan odgovora.

Calendar.fixed\_data Calendar.lean 98

Isti odgovor u treći dan odgovara i povratku u drugi dan i prvom povratku u treći dan.

Calendar.actual\_third Calendar.lean 106

Jedan konkretni primjer je smrt prvog dana, nema života drugog dana, novi odgovor trećeg dana i prvi povratak tog dana. Ovi uvjeti mogu se održati zajedno.

Coverage.sound Coverage.lean 26

"Čovjek može govoriti samo dok je živ" zahtijeva da se svaki trenutak osobnog govora računa među trenutke života.

Coverage.range Coverage.lean 31

S obzirom na vrijeme za koje se zna da je živ i raspon mogućeg života, dopušteni kalendari leže točno između tih granica i uključuju svaki dan osobnog govora.

Coverage.extremes Coverage.lean 38

Kad god uvjeti imaju rješenje, i najmanji i najveći mogući skup dana u životu daju valjane kalendare.

Coverage.complete Coverage.lean 47

Bez obzira koliko smo imenovali datuma, provjeriti da li su potrebne države držati na svakom dopušteni kalendar trebamo samo provjeriti dva ekstremna kalendara.

## 67

**Koliko daleko možemo proširiti izvještaj o aktivnosti?**

Usporedite pitati o svakom intervalu s pitati mnogo puta ili čak beskonačno mnogo puta.

Coverage.forced Coverage.lean 57

Bez drugih zakona o životu, dan je zagarantiran da bude dan života točno kada postojeći zapis ili potvrđeni osobni govor to zahtijeva.

Coverage.excluded Coverage.lean 61

Kada se ograničenja uklapaju, osoba mora biti mrtva na dan kada je dozvoljeni raspon života isključuje.

Coverage.after\_iff Coverage.lean 65

Da bi se život osigurao barem jednom nakon određenog dana, zapis ili osobni govor mora natjerati barem jedan kasniji dan da bude dan života.

Coverage.finite\_limit Coverage.lean 74

Ako nezavisna jamstva i osobne poruke zaustave na konačan datum, uvijek možemo dodati kasniji dan bez života. Oduvijek život ostaje nedokazan.

Sequence.earlier Sequence.lean 15

Kada se rani zapisi dva suđenja slažu, možemo pomaknuti granicu ranije i kasnije razlike u odgovorima još uvijek ostaju.

Sequence.forever Sequence.lean 21

Smrt, nastavak odsustva života sljedećeg dana, potrebna osobna uloga i istinski novi odgovori svaki dan od trećeg dana nadalje, dovoljni su za uspostavljanje nastavka života dan za danom od trećeg dana.

Sequence.past Sequence.lean 46

Sustav koji šalje samo jedan signal u određenom trenutku u svakom ispitivanju može djelovati u potpunosti na temelju informacija koje su u svakom trenutku već dostupne.

Sequence.laws Sequence.lean 53

Ako su svi ispitivanja različita vremena signala, ovaj raspored jednog signala zadovoljava uvjete mreže.

Sequence.base Sequence.lean 67

Čak i sa jednim signalom po ispitivanju, možemo imati zajednički izvor i neizbježnu poštu koja prenosi sve informacije.

## 68

**Stalni tok odgovora i kontinuirani život**

Testiranje svakog dana od trećeg dana daje najjaču garanciju o vremenu. Da bismo identificirali osobu, još uvijek nam trebaju dva preklapajuća zapisa o dozvoli.

Sequence.voice Sequence.lean 74

Ovi suđenja ispunjavaju osobno govorno pravilo ako i samo ako je svaki govornik živ u svakom trenutku kada ta osoba može govoriti.

Sequence.ask Sequence.lean 84

Usporedite ispitivanje s ranijim signalom s ispitivanjem s kasnijim signalom. Možemo otkriti novu razliku kada se rani signal gasi.

Sequence.repeated Sequence.lean 100

Spremite testove tako da je signal moguć svaki dan od trećeg dana. Možemo testirati nove odgovore iz dana u dan.

Sequence.achieved Sequence.lean 106

Dajemo konkretni primjer ispunjavanja svih uvjeta mreže sa smrću na prvi dan, bez života na drugi dan i test za nove odgovore svaki dan od trećeg dana.

Sequence.intermittence Sequence.lean 120

Čak i beskonačno mnogo valjanih novih odgovora na dan tri, pet, sedam i tako dalje ostavljaju prostor za dan bez života između.

Identification.utterance Identification.lean 20

Kada se ispitivanja razlikuju samo jednim intervalem i identični raniji zapisi daju mjesta različitim novim odgovorima, neizbježna pošta zapravo šalje nešto u tom intervalu u barem jednom ispitivanju.

Identification. earlier\_source Identification.lean 38

U ovoj determinističkoj mreži, provjera da li se raniji zapisi slažu u cijeloj mreži jednaka je provjeri samo ranijih zapisa u zajedničkom izvoru.

Identification.listed Identification.lean 46

Ako samo osobe navedene u popisu mogu slati poruke, osoba na neizbježnoj poziciji u intervalu novog odgovora mora biti na popisu.

Identification.identify Identification.lean 54

Dva intervala daju nove odgovore. Ako ista osoba drži isti položaj cijelo vrijeme i samo jedan kandidat je na obje liste osoba koje ispunjavaju uvjete, možemo identificirati tu osobu.

## 69

**Kako dva testa mogu identificirati B?**

Nakon općeg argumenta za identifikaciju osobe, provjerite tri fiksna kandidata jedan po jedan. Popis nam govori tko je primjenjiv. Još uvijek moramo utvrditi tko je djelovao.

Identification.named\_date Identification.lean 63

Koristite mrežu i dva odgovora kako biste identificirali zajednički položaj i osobu koja ga drži. Dodaj potvrđenu smrt, nema života na dan dva i osobno govorno pravilo da se utvrdi prvi povratak na dan tri.

Identification. named\_series Identification.lean 81

U slučaju da se primjenjuje metoda za utvrđivanje koncentracije u krvi, potrebno je provesti test za nove odgovore u svakom intervalu od trećeg dana. Zatim slijedi nastavak života za istu osobu identificiranu na obje liste.

Lists.overlap Lists.lean 38

Samo B može biti na popisima osoba koje ispunjavaju uvjete u oba intervala.

Lists.not\_single Lists.lean 41

Svaka lista ima dvije različite osobe koje ispunjavaju uvjete. Nijedna lista ne identificira jedinstvenog kandidata.

Lists.past Lists.lean 46

Eksperiment s tri osobe nikad ne koristi informacije koje dolaze tek kasnije.

Lists.laws Lists.lean 56

Ovaj poseban žični dijagram za tri osobe ispunjava sve uvjete za prijenos.

Lists.pin Lists.lean 69

U ovom uređaju, kad god ljudski stub pošalje signal, ožičenje identifikuje Bs stub i vrijeme dodijeljeno tom ispitivanju.

Lists.access Lists.lean 79

Svaka osobna izlaz iz uređaja ispunjava zahtjeve za prihvatljivost u trenutku kada se dogodi.

Lists.personal Lists.lean 84

S B-om na čelu, svaki ljudski izlazak iz uređaja se događa dok je osoba odgovorna živa.

Lists.before Lists.lean 89

U primjeru B je bio živ ranije, mrtav prvog dana i još uvijek mrtav drugog dana.

## 70

**Smenjivanje kao suprotni primjer ranijoj definiciji vremena**

Prvo pogledaj primjer s tri osobe, a onda usporedi kalendar života s prethodnom knjigom. U usporedbi se prethodna tumačenja odvojeno uzimaju u obzir.

Lists.repeated Lists.lean 92

U svakom razdoblju od trećeg dana dalje možemo naći dva suđenja s identičnim povijesima do te točke i različitim odgovorima nakon toga.

Lists.realized Lists.lean 110

U našem primjeru, pronalazimo jedinstvenu prvu neizbježnu poštu i identificiramo B kao njenog nositelja. Mi utvrditi da B prvi vraća u život na treći dan i ostaje živ na četvrti dan.

Lists.continued Lists.lean 116

Ista eksperimentna skupina od tri osobe ispunjava i uvjete za nastavak ispitivanja svaki dan. To je dokaz da je život nastavio od trećeg dana dalje.

Lists.relay Lists.lean 124

Neka A i C se izmjenjuju. Živ, ovlaštena osoba i dalje šalje svaku poruku, dok B može ostati mrtav cijelo vrijeme.

Comparison.exact17 Comparison.lean 28

Prema mišljenju iz prethodne knjige, stavka 17 je ekvivalentna prvom povratku u život u skladu s ljudskom prirodom na treći dan.

Comparison.transport17 Comparison.lean 36

Kad se osoba i dan smrti izričito poklapaju, točka 17 u prethodnoj knjizi i prvi povratak na treći dan u novom kalendaru, međusobno se podrazumijevaju.

Comparison.pattern17 Comparison.lean 41

Prethodna knjiga već zahtijeva život da nastavi. Kad se 17. stavka drži, to je stanje svakog dana nakon smrti.

Comparison.projection Comparison.lean 56

Usporedi samo kalendar života sa danom smrti. Svaki kalendar koji odgovara točki 17 može također obuhvatiti primjer iz prethodne knjige u kojoj se drži svih 31 stavka. Ovaj rezultat odnosi se samo na tu kolonu.

Comparison.instantiates Comparison.lean 68

Primjer s nastavkom života od trećeg dana odgovara vremenskoj stupcu modela u prethodnoj knjizi koja ispunjava sve 31 stavku.

## 71

**Usporedba s stavkom 17. prethodnog volumena**

Provjeri samo kalendar života od dana smrti. Još uvijek moramo izdvojiti druge uvjete iz prethodne knjige.

Comparison.never Comparison.lean 73

Kalendar bez povratka u život ne može se uklopiti u stavku 17 u prethodnoj knjizi.

Comparison.old\_independent Comparison.lean 77

Ista snimljena poruka i osoba mogu se uklopiti u dva kalendara. Jedan odgovara vremenskoj koloni u cijelom ranijem primjeru. Drugi ne ispunjava ni stavku 17.

Comparison. fresh\_independent Comparison.lean 87

Čak i kad je utvrđen novi odgovor i stvarni povratak u život nakon smrti, prvi datum može se mijenjati. Jedan kalendar ispunjava ranije vremenske uvjete, a drugi ih ne ispunjava.

Comparison.alternative Comparison.lean 102

Kad se sjednemo s osobom i vremenom, potvrdite odsustvo života na drugi dan i novi osobni odgovor na treći dan. Zatim slijedi tačka 17 u ranijem čitanju.

Comparison.nonvacuous Comparison.lean 111

Validni skup podataka stvarno ispunjava te dodatne zahtjeve zajedno. Zaključak se drži bez ikakve proturječnosti među uvjetima.

Comparison.complete\_time Comparison.lean 121

S novim odgovorima svaki dan i drugim zahtjevima, kalendar može biti potpuno usklađen s ranijim modelom. Prethodni primjer još uvijek opskrbljuje druge stupove.

Comparison.gaps\_matter Comparison.lean 132

Čak i s prvim povratom trećeg dana, kalendar s prazninama između izmjenjenih dana odgovora ne ispunjava raniji zahtjev kontinuiteta. Ne može se uklopiti u punu interpretaciju točke 17.

Comparison.read\_day Comparison.lean 143

Izaberite bilo koji početni datum i osobu. Uz istinitu podudarnost između kalendara, možemo provjeriti tvrdnju o prvom povratku preko njih.

## 72

**Vratimo se pretpostavci da nešto postoji.**

U bilo kojem nepraznom području možemo ispuniti dva suprotna kalendara života ako drugi matematički uvjeti ostave kalendar slobodan.

Comparison.named\_route Comparison.lean 150

Ostavit ćemo otvoreno koja je uloga odlučujuća. Iz mreže, dva popisa kvalifikacija i novog odgovora, izvlačimo tko preuzima zadatak i da se prvi oporavak događa trećeg dana. Identificiranje ove osobe s osobom iz prethodnog sveska zahtijeva zaseban argument.

Comparison.three\_people Comparison.lean 161

Primjer s tri osobe daje kalendar koji je u skladu s stavkom 17 u prethodnom svesku. Datumi se poravnaju. Još uvijek moramo utvrditi da li je osoba u eksperimentu povijesni Isus.

Comparison.no\_name\_rescues Comparison.lean 171

U primjeru gdje nitko ne živi poslije smrti, čak ni slobodno odabir imena i datuma poslije ne može nam dati podudaranje za stavku 17.

Comparison.necessary\_part Comparison.lean 186

Ako se kalendar života i smrti osobe uklapa u kompletan model iz prethodnog sveska, uklapa se i u stavku 17 tog modela.

Comparison.arbitrary\_name Comparison.lean 197

Izaberite bilo kojeg kandidata. Možemo napraviti dva kalendara slažu kroz dan dva. Nakon toga, jedan usklađuje kolonu vremena kod potpunog ranijeg primera, a drugi ne uspeva za svakoga u stavci 17.

Comparison.free\_background Comparison.lean 216

Svaka dodatna pozadina s nepraznim primjerom koji ostavlja kalendar života slobodan i dalje dopušta ta dva suprotna završetka.

Comparison. from\_bare\_existence Comparison.lean 224

Neprazna domena sama po sebi ne jamči da netko umre i vrati se kako to zahtijeva stavka 17. niti isključuje kalendar koji odgovara cijelom ranijem primjeru.

Stranice · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Unutrašnja struktura postojanja](book-3-1.md#1)

[Vodič za čitanje](README.md) · [Čitajte zajedno (5)](lessons.md) · [Biblijski odlomci (66)](scripture.md) · [Biblijska pitanja (265)](questions.md) · [Što pretpostavljamo (144)](premises.md) · [Što možemo zaključiti (49)](claims.md)
