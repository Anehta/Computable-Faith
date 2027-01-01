# Credo · 3 · Unutrašnja struktura postojanja · 81–92

[Vodič za čitanje](README.md) · [Čitajte zajedno (5)](lessons.md) · [Biblijski odlomci (66)](scripture.md) · [Biblijska pitanja (265)](questions.md) · [Što pretpostavljamo (144)](premises.md) · [Što možemo zaključiti (49)](claims.md)

Hrvatski · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Indeks jezika](../../LANGUAGES.md)

> Ovaj prijevod je napravio računalo i može sadržavati pogreške. Usporedite ovaj prijevod s originalom prije nego što podučavate iz njega. Tekst na engleskom jeziku pojavljuje se tamo gdje nedostaje prijevod.

Ovo čitateljsko izdanje slijedi izvorne brojeve stranica. Provjerite original za dijagrame, formule i eksperimente.

Stranice · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Izbjegavanje nemogućih uzoraka**

Dovoljno snažne premise mogu biti nemoguće ispuniti. Također provjeravamo da li barem jedna mašina može dati ta očitanja.

Evidence.sample\_of\_pattern Evidence.lean 11

Uzmi bilo koji kompletan kalendar koji ostaje da zauvijek nakon oporavka. Svaki konačni dio od početka ispunjava odgovarajuće zahtjeve opažanja.

Evidence.possible Evidence.lean 14

Za pozitivne k i m najmanja granična vrijednost koja dopušta uzorak je k plus manja od m i 2.

Evidence.useful Evidence.lean 28

Za uzorak koji je moguć i za jamčenje trajnog dobivanja, granična vrijednost mora biti najmanje k plus 2 i strogo manja od k plus m.

Evidence.least\_days Evidence.lean 33

Pretpostavimo da je poznata gornja granica n najmanje k plus 2. Najkraći niz odgovora koji daju jamstvo je točno n minus k plus 1 dan.

Evidence.every\_cut Evidence.lean 48

Koliko god uzastopnih odgovora da vidimo, sve dok su k plus m stanja dopuštena, još uvijek imamo protivprizor za jamstvo.

Evidence.four Evidence.lean 53

S četiri države i dvodnevni i trodnevni niz da su mogući. Samo duži garantuje trajnost.

## 82

**Cijeli sat koji možemo pokrenuti unazad**

Sat dodaje po jedan za svaki korak. Održavanje nule i očuvanje koraka i početne točke. Ostaje samo funkcija identiteta. Još uvijek možemo promijeniti test za čitanje sata.

Shift.reversible Shift.lean 16

Dodavanje jednog na svakom koraku na cjelokupnoj crti nikad ne spaja stanja i svaka pozicija ima prethodnika.

Shift.forwards Shift.lean 19

Počnite od nule na cjelokupnoj crti i dodajte po jedan svaki dan. Broj dana se onda poklapa s dostignutim cijelim brojem.

Shift.unbounded Shift.lean 26

Sat cijelih brojeva posjećuje sveže stanje zauvijek. Nema konačne granice pokriva svoje dostizanja stanja.

Shift.commutant Shift.lean 32

Svaka funkcija od čitavog broja sat do sebe koja zadržava svoj korak pomjera cijelu liniju fiksnom udaljenosti.

Shift.rigid Shift.lean 55

Ako zadržimo i nultu fiksnu, čak i pomak mora biti nula. Svaka točka ostaje gdje je.

Shift.without\_origin Shift.lean 60

Bez određene početne točke, nepromjenjena svojstva pod svakom preimenovanjem koja čuva korake daje isti odgovor u bilo koje dvije točke.

Shift.template Shift.lean 70

Čitav broj satova i jedan fiksni test mogu proizvesti prekid bilo koje izabrane duljine, nakon čega slijedi trajno "da".

Shift.alternative Shift.lean 77

Drugi test slaže kroz beskonačnu prošlost do posljednjeg dana prekida i onda nikada ne kaže da opet.

Shift.any\_horizon Shift.lean 91

Izaberite bilo koji zadnji dan promatranja. Uvijek možemo preći na test koji se slaže kroz taj dan i nestaje odmah nakon toga.

Shift.unforced Shift.lean 103

-Postavi cijeli broj i početnu točku. Promjena samo testa može proizvesti bilo koji kalendar od nule dalje.

## 83

**Skrivene informacije na početku**

Koristi isti reverzibilni korak i isti fiksni test. Ovaj put početno stanje sadrži prekidač koji rani čitanja još uvijek ne otkrivaju.

Hidden.orbit Hidden.lean 18

U stanju koje uključuje prekidač, korak mijenja samo vrijeme. Prekidač ostaje.

Hidden.reversible Hidden.lean 20

Čak i sa uključenim prekidačem u potpunom stanju, možemo pratiti svaki korak unazad.

Hidden.state\_at Hidden.lean 25

Počnite s prekidačem u jednom položaju. Nakon bilo kojeg broja dana dođemo do odgovarajućeg datuma s nepromijenjenim prekidačem.

Hidden.twin Hidden.lean 33

Oba prekidača su u skladu kroz prošlost do posljednjeg dana prekida. Nakon toga jedan daje trajno da, a drugi nikada ne daje da opet.

Hidden.both\_gaps Hidden.lean 50

Obje polazne točke stvarno odgovaraju početnom "da" i sljedećem prekidu. Premisa su konzistentne.

Hidden.two\_outcomes Hidden.lean 54

Pod istim pravilom i testom, jedna početna točka na kraju daje da zauvijek dok druga nikada ne daje drugo da.

Hidden.same\_full\_state Hidden.lean 61

Ako se kompletna stanja u dva vremena stvarno podudaraju, očitanja nakon jednakog broja daljnjih koraka također se podudaraju.

Hidden.externally\_distinct Hidden.lean 67

Nijedan prevod ne može sačuvati i dnevni korak i čitanje, a da se uzme prva polazna točka u drugu.

## 84

**Donja granica na dvije putanje kombinirane**

Jedan kalendar se trajno oporavlja na vrijeme. Drugi se slaže kroz presjecanje, ali kasnije ne uspijeva upariti. Brojite sve različite države koje su obišle dvije staze zajedno.

Diverge.mismatch Diverge.lean 16

Ako dva zapisa na jednom stroju počinju isto, raniji tamni otvor ne može dijeliti svoje stanje s kasnijim promatranim otvorom na drugoj stazi. Za početni slot provjerite sljedeće čitanje također.

Diverge.bad\_segment Diverge.lean 34

Na putu koji će kasnije propasti, svako stanje od nule do, ali isključujući posljednje poznato da mora biti različito.

Diverge.aligned Diverge.lean 41

Ako se staze susreću u odgovarajućim vremenima ili se neuspjeha staze priključi stalnom dionicom druge staze prerano, one ne mogu razdvojiti kako je potrebno.

Diverge.apart Diverge.lean 53

Nijedno od prvih k plus 2 stanja na putu trajnog oporavka ne može se dijeliti s prvim k plus m stanjima na drugoj stazi.

Diverge.cost Diverge.lean 63

Dodaj dva odvojena skupa stanja. Jedan stroj mora imati mjesta za najmanje dvaput k plus m plus 2 stanja.

## 85

**Može li ista mašina smjestiti dvije budućnosti?**

Ista linija s krajnjom točkom, dvije početne točke i jedan skup očitanja. Vidjeti barem jedan znak oporavka je ovdje važno.

Common.offset Common.lean 17

Neka dva pokazivača slijede istu pravu liniju. Vodeći pokazivač počinje na mjestu k plus m i završava na zadnjem mjestu.

Common.persistent Common.lean 27

Od vodeće početne točke dobijamo točno k tamnih otvorova, a zatim i trajno svjetlo.

Common.early Common.lean 36

Od zadnje početne točke, očitanja se mogu poklopiti s prvom putanjom kroz uzorak, pod uvjetom da smo već promatrali neki oporavak.

Common.extinguished Common.lean 45

Jedan slot nakon posljednjeg promatranja, trailing pokazivač daje ne opet.

Common.witness Common.lean 53

Pod istim pravilom i čitanjem, ova dva polazišta zaista daju potrebno neslaganje.

Common.budget Common.lean 62

Linija s dva puta k plus m plus 2 stanja ima mjesta za oba puta.

Common.sharp Common.lean 72

Kada smo promatrali oporavak, zajednički stroj može proizvesti ovaj neslaganje točno kada ima najmanje dvaput k plus m plus 2 stanja.

Common.against\_known Common.lean 78

Pretpostavimo da znamo da jedna početna točka daje trajni oporavak i da ukupan broj država pada ispod praga neslaganja. Druga početna točka koja odgovara uzorku također se mora uklopiti u cijeli kalendar.

Common.seven\_or\_eight Common.lean 85

Nakon dva dana ne, a zatim dva dana da, sedam država ne može prihvatiti obje budućnosti. Osam može.

## 86

**Kada još uvijek ne vidimo nijedan oporavak**

Razmotrite m jednako nuli odvojeno. Konstrukcija na prethodnoj stranici treba pozitivan m.

Before.disjoint Before.lean 9

Prije nego što vidimo bilo kakvo oporavak, prva dva mjesta druge staze također ne mogu dijeliti prva k plus 2 stanja potrebna stalnom stazi.

Before.cost Before.lean 32

Računaj obje početne točke zajedno. Ova dvosmislenost zahtijeva najmanje k plus 4 potpuna stanja.

Before.on\_time Before.lean 62

U dodatnom primjeru, počevši od nule, dovodi nas do krajnje točke na vrijeme i ostavlja nas tamo.

Before.waits Before.lean 72

Drugi pokazivač počinje na mjestu k plus 2 i prvo se kreće na poseban čekajući prostor.

Before.range Before.lean 77

Ako se drugi pokazivač nikada ne oslobodi, ostaje u čekajućem otvoru od prvog koraka nadalje.

Before.later Before.lean 87

Ako se pusti, drugi pokazivač se priključuje izvornoj stazi do krajnje točke jedan korak kasnije.

Before.different Before.lean 98

Dva postavka za puštanje daju drugom pokazivaču ili više ne odgovori "da" ili povratak jedan dan kasnije od planiranog.

Before.witness Before.lean 110

Oba primjera neslaganja, dan kasno i bez povratka uopće, koriste samo k plus 4 stanja.

Before.zero\_boundary Before.lean 139

Prije nego što vidimo bilo kakvo oporavak, točna donja granica za model s neslaganjem je k plus 4.

Before.all\_lengths Before.lean 147

Prije prvog novog da, donja granica je k plus 4. Nakon što vidimo novo "da" to postaje dvostruko k plus m plus 2.

## 87

**Svaki očitanje od sada**

Stroj ima početnu točku, korak i test za čitanje. Dvije države se mogu razlikovati ako daju različita očitavanja u nekom budućem danu.

Observer.suffix Observer.lean 27

Ponovno započni snimanje u stanju postignutom nakon n koraka. Pročitali smo dio izvornog zapisa od mjesta n dalje.

Observer.shift Observer.lean 32

Napravi korak od određenog stanja i onda počni čitati. Ovo je upravo prvi zapis iz prvobitnog zapisa.

Observer.preserves Observer.lean 38

Prevod koji čuva korake i čitanja također čuva sva buduća čitanja iz svakog stanja.

Observer.agreement Observer.lean 44

Usporedite početne točke i cijeli kalendar prije i poslije prevoda se slaže.

Observer.route Observer.lean 48

Prevod koji čuva početak i korak odgovara potpunim državama koje obje strane posjećuju svakog dana.

Observer.one\_route Observer.lean 52

Ako je svako stanje dostupno od početka, najviše jedan prevod može sačuvati početnu točku, korak i očitanja.

Observer.into\_reduced Observer.lean 58

Pretpostavimo da su sva stanja na obje strane dostižna i da budućnost razlikuje stanja na strani primatelja. Identični zapisi daju jedinstveni prijevod koji pokriva cijeli taj sustav.

## 88

**Kako možemo ukloniti razlike koje ne vidimo?**

Zamjeni svaki status sa svim budućim zapisima počevši od njega. Različiti zapisi daju minimalni broj razlikovanih stanja koje su nam potrebne, iako neka unutarnja stanja mogu ostati skrivena.

Minimal.reconstruction Minimal.lean 10

Dva stroja s svim višenamjernim stanjima uklonjena daju isti zapis točno kada postoji jedinstvena utakmica njihovih cijelih struktura.

Minimal.path Minimal.lean 34

Uzmite preostale dijelove kalendara kao stanja. Nakon n koraka imamo dio koji počinje na mjestu n.

Minimal.actual Minimal.lean 44

Stroj koji je napravljen od preostalih dijelova čita izvorni kalendar dan za danom.

Minimal.reduced Minimal.lean 50

Svaki od tih dijelova je dostizan, a bilo koji dva različita dijela daju različite očitanja u nekom trenutku.

Minimal.compress Minimal.lean 62

Ako je svako stanje u izvornom stroju dosegljivo, postoji jedinstven način da ga mapiramo na stroj zadržavajući samo razlikovane nastavke.

Minimal.tails Minimal.lean 67

Reduktivna mašina ima najviše n stanja točno kada se dva od prvih n plus 1 nastavka slažu.

Minimal.lower Minimal.lean 74

Svaka gornja granica na dosegnutim stanjima stroja koji proizvodi isti kalendar mora pokrivati broj stanja smanjenog stroja.

Minimal.exact\_memory Minimal.lean 79

Možemo li proizvesti kalendar s najviše n stanja? Samo moramo provjeriti da li standardna mašina izgrađena iz mogućih nastavaka odgovara toj granici.

Minimal.price Minimal.lean 86

Za trajno oporavak nakon k uzastopnih tamnih otvorova s pozitivnim k, smanjenoj stanici potrebno je točno k plus 2 stanja.

Minimal.invisible Minimal.lean 95

Isti kalendar može doći iz konačnih niza koraka ili iz cjelovitih satova koji zauvijek posjećuju nove pozicije.

## 89

**Kakav nam trag o identitetu može dati kalendar?**

Prvi položaj već je nezavisno utvrđen. U potrazi za drugim, razlikovati ispitivanje samo konačan uzorak od znanja unaprijed da netko odgovara cijeli kalendar.

Identify.source Identify.lean 14

Ako je poznata utakmica za prvu osobu mora ostati fiksna, izvor različite druge pozicije mora biti druga kvalificirana osoba.

Identify.one\_match Identify.lean 19

S tri na svakoj strani i prvi već identificiran, Cijela utakmica je jedinstvena upravo kada samo jedan od ostalih dva kvalificira.

Identify.detect Identify.lean 48

Ako se u svakom putu koristi manje stanja od praga promatranja, jedan kandidat koji prolazi uzorak jednako je jedinstvenom podudaranju koje odgovara cijelom kalendaru.

Identify.known\_source Identify.lean 56

Pretpostavimo da već znamo točno jednu osobu uklapa cijeli kalendar i dva zajedno imaju premalo država sakriti neslaganje. Samo ta osoba može proći uzorak.

Identify.zero\_known Identify.lean 63

Ako još nismo vidjeli oporavak, ali još uvijek znamo točno jednu osobu koja odgovara, kombinirani broj ispod k plus 4 stanja također nam omogućuje identifikaciju te osobe iz uzorka.

Recognition.fits Recognition.lean 16

Dajte dva kandidata početne točke u istom sustavu. Sada možemo koristiti kombiniranu granicu za dvije staze u primjeru s tri osobe.

Recognition.distinguishes Recognition.lean 25

U parima staza koji se razlikuju, točno jedna osoba odgovara cijelom kalendaru, ali konačni uzorak ne može identificirati tu osobu jedinstveno.

Recognition.sharp Recognition.lean 39

Ako znamo točno jednu osobu odgovara punu zapis, točan stanje vezan koji jamči identifikaciju konačnim opažanja ovisi o tome jesmo li već vidjeli prvi oporavak.

Recognition.demo\_small Recognition.lean 58

U demonstraciji put od bilo koje osobe je početna posjeta najviše četiri potpune države.

Recognition.demo\_sample Recognition.lean 68

Samo jedna od ostalih dvije osobe na demonstraciji kaže ne u prva dva dana i da od trećeg do petog dana.

Recognition. demo\_identifies Recognition.lean 75

U tom primjeru, s obzirom na prvu osobu i druga druga pozicija, konačni uzorak određuje jedinstvenu valjanu tabelu podudaranja.

## 90

**Prvobitna operacija u prethodnom volumenu i stavci 8**

Sljedeća usporedba uključuje prve dvije knjige odvojeno. Ovdje uspoređujemo jednovalutnu operaciju u ovoj knjizi s ranijim sustavom generiranja i pitamo može li sama operacija riješiti tri imena.

Calibration.number Comparison.lean 14

U obje knjige se drukčije izražava "točno tri osobe". Ako provjerimo svaki dio, vidjet ćemo da su izrazi ekvivalentni.

Calibration.generation Comparison.lean 23

Refleks i generacijski uvjeti u ranijoj knjizi su dovoljni da bi se njeni operacijski parovi ispunili zahtjevi ove knjige za zamjene i proizvoljno preimenovanje.

Calibration.all\_choices Comparison.lean 37

Uzmite operaciju iz ove knjige i izaberite bilo koje dvije različite osobe kao polaznu točku i njen ekvivalent. Možemo dovršiti sustav koji zadovoljava uvjete prethodne generacije.

Calibration.forget\_origin Comparison.lean 50

Sa više od jedne osobe, ostavite počevši od ranije i razmišljanje. Uvjeti za preostale operacije su točno naša dva pravila.

Calibration.built\_in Comparison.lean 60

Prethodna interpretacija po definiciji uključuje uvjete proizvodnje. Operacija koju obavlja automatski ispunjava nova pravila.

Calibration.eight Comparison.lean 63

U točki 8 u prethodnoj knjizi stoji da su Otac, Isus i Sveti Duh različiti i zajedno predstavljaju sve tri osobe koje se spominju.

Calibration.named\_points Comparison.lean 67

Pod ulogama navedenim u točki 8, primjenom prvobitnog djelovanja na Oca i Isusa dobijamo preostale osobe.

Calibration.every\_eighth Comparison.lean 76

Kad jednom odredimo koje dvije osobe u novom modelu odgovaraju Ocu i Isusu, treća utakmica i cijeli stol su jedinstveni.

Calibration.no\_second Comparison.lean 82

Identificirajte samo oca i dvije utakmice će sačuvati cijelu operaciju. Jedna osoba odgovara Isusu, a druga ne.

## 91

**Dnevna očitavanja u stavci 17**

Usporedi samo stub koji bilježi ljudski život od dana smrti u ranijem modelu. Njegova interpretacija već zahtijeva da se život nastavi nakon oporavka.

Calibration.Days.clock Comparison.lean 100

Brojite dan smrti kao prvi dan. Dodajte početni da na stari zapis sa da od trećeg dana nadalje da biste dobili novi uzorak.

Calibration. Days.projection Comparison.lean 115

U stupcu koji je u skladu s stavkom 17 prethodnog broja i uzorkom svih 31 stavke, dodavanje početnog "da" daje neprekidnu seriju "da" odgovora koji počinju točno trećeg dana.

Calibration. Days.admissible Comparison.lean 121

Neki fiksni test može se uskladiti s kalendarskom kolonom ranijeg modela zajedno s nultim danom točno kada se potpuno stanje drugog dana nikada ne ponovi.

Calibration.Days.same\_law Comparison.lean 128

Ako su dva početna dana ne moguća, fiksno pravilo ne može ipak prisiliti svaki dopušten ispit da se uklapa u kalendar iz točke 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Ako korak nikad ne spaja države i dobijemo kalendar uključujući dan nula i stavku 17, nikakva konačna gornja granica ne može pokriti države.

Calibration. Days.hidden\_state Comparison.lean 139

U skladu s istim pravilima i ispitom, dva postavka prekidača daju identične ranije zapise. Jedan odgovara kalendaru modela koji ispunjava sve 31 stavku. Drugi ne zadovoljava ni kalendar od točke 17.

Calibration.Days.enough Comparison.lean 148

Uz najviše četiri stanja, prolazak uzorka kroz peti dan daje nam model svih 31 stavke koje odgovaraju ovoj koloni.

Calibration. Days.insufficient Comparison.lean 152

Četvorostruki brojčanik s upaljenim svjetlom na treći i četvrti dan ne može se uklopiti u cijeli kalendar ranijeg stavka 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Bez ograničenja na stanja, svaki konačni niz promatranih odgovora "da" dopušta dva nastavka. Jedan odgovara stupcu, a jedan ne odgovara.

## 92

**Usporedba identiteta i kalendara zajedno**

Još uvijek uspoređujemo samo jedan identitet i jednu kalendarsku kolonu. Raniji model ispunjava sve 31 stavku. Ostali podaci koji odgovaraju tim dvama značajkama još uvijek trebaju nezavisne osnove za sve 31.

Calibration.Joint.dated Comparison.lean 182

Za određeni raniji model koji već ispunjava stavku 17, ovaj kalendarski obrazac knjige jednako je da na dan nula i dogovor dan za danom od smrti nadalje.

Calibration. Joint.coordinate Comparison.lean 188

Kada uspostavimo ranije kalendarske uvjete, usporedba prve osobe i dnevnih očitavanja jednaka je novom projektu za usporedbu dva položaja.

Calibration. Joint.identification Comparison.lean 195

Ako raniji model zadovoljava sve 31 stavku i svaka putanja posjećuje najviše četiri stanja, jedinstveni kandidat koji prolazi uzorak daje točno jedan način za usporedbu identiteta pomoću tog stupca.

Calibration. Joint.actual\_example Comparison.lean 201

Među ranijim modelima koje smo zapravo sastavili, jedan se jedinstveno poklapa s našom demonstracijom na prvoj osobi i jednoj kolumni kalendara.

Calibration. Joint.same\_record Comparison.lean 210

Promijenite skriveni prekidač izabranog kandidata. Svaki se zapis kroz drugi dan ostaje isti.

Calibration.Joint.detected Comparison.lean 222

S jednom od tri osobe već su podudarane s prvom, uključivanje prekidača druge osobe može dati jedinstvenu podudarnost s tim dva dijela informacija u ranijem modelu.

Calibration.Joint.nobody Comparison.lean 236

Kad se prekidač isključi, kalendar od smrti pa nadalje ne ispiše 17. stavku prethodne knjige za svaku osobu koju možemo odabrati.

Calibration. Joint.all\_structure Comparison.lean 241

Održi operaciju s tri osobe, prvu osobu, pravilo, test i prva dva dana fiksna. Razlika na treći dan može ostaviti jednu stranu s jedinstvenim utakmicama, a drugu bez ikakvih.

Stranice · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Nekoliko pretpostavki i kršćansko učenje](book-4-1.md#1)

[Vodič za čitanje](README.md) · [Čitajte zajedno (5)](lessons.md) · [Biblijski odlomci (66)](scripture.md) · [Biblijska pitanja (265)](questions.md) · [Što pretpostavljamo (144)](premises.md) · [Što možemo zaključiti (49)](claims.md)
