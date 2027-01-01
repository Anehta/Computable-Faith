# Credo · 2 · De la existență la Hristos? · 41–72

[Ghid de lectură](README.md) · [Citim împreună (5)](lessons.md) · [Pasaje din Biblie (66)](scripture.md) · [Întrebări biblice (265)](questions.md) · [Premise (144)](premises.md) · [Concluzii (49)](claims.md)

română · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Index de limbă](../../LANGUAGES.md)

> Textul include traduceri automate și poate conține greșeli. Înainte de a împărtăși textul sau de a-l folosi la studiu, compară-l cu originalul. Marcajul EN indică fragmentele în engleză.

Această ediție păstrează numerotarea paginilor din original. Pentru diagrame, formule și experimente, consultă originalul.

Pagini · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Cum spunem "cel puţin atât de mulţi"?**

Mai întâi să ne asigurăm că putem număra numărul necesar de obiecte. Apoi combinaţi întrebările mai mici într-un tabel cu răspunsuri în funcţie de numere.

Equality.fill\_depth Spectrum.lean 43

Cererea în succesiune pentru obiecte mai distincte adaugă același număr de cuantificatori cuibărați.

Equality.makes\_space Spectrum.lean 50

Odată ce găsim un anumit număr de obiecte distincte, nici o listă mai scurtă nu le poate conține pe toate.

Equality.fill\_correct Spectrum.lean 64

Având în mână câteva obiecte distincte, putem găsi numărul necesar de obiecte proaspete exact atunci când capacitatea totală este suficientă.

Equality.atLeast\_correct Spectrum.lean 85

Sentenţa pe care am scris-o pentru "cel puţin atât de mulţi" exprimă într-adevăr o limită inferioară a numărării.

Equality.capacity Spectrum.lean 88

O cameră cu un număr fix de locuri poate găzdui un grup exact atunci când oamenii nu sunt mai numeroși decât locurile.

Equality.sharp Spectrum.lean 98

Pentru a testa dacă există cel puțin încă un obiect, oprirea unui scurt dă un răspuns greșit. În general, nu putem coborî limita pe cec.

Equality.word\_ok Spectrum.lean 109

Scrierea unui program "da" sau "nu" ca o propoziție logică păstrează răspunsul.

Equality.yes\_branch Spectrum.lean 112

Când condiția este valabilă, avem nevoie doar de primul dintre cele două răspunsuri.

Equality.no\_branch Spectrum.lean 117

Când condiția eșuează, avem nevoie doar de a doua soluție.

## 42

**Ce întrebări sunt dincolo de limbaj în sine?**

Folosim doar logica de ordinul întâi, egalitatea şi variabilele fără nici un alt sens. Adăugarea de nume, culori sau relaţii necesită un nou studiu.

Equality.profile\_correct Spectrum.lean 126

Transformă răspunsurile pentru fiecare numărare într-o secvenţă de întrebări. Pentru fiecare număr care depășește limita aleasă, utilizați din nou răspunsul final.

Equality.profile\_depth Spectrum.lean 140

Întrebările privind numărătoarea rămân în limitele stabilite pentru cuibare.

Equality.sizes\_only Spectrum.lean 153

Într-o limbă cu egalitate singură, fiecare propoziție fără variabile deschise poate fi înlocuită cu o combinație de praguri de numărare. Acest lucru funcționează în domenii finite și infinite.

Equality.spectra Spectrum.lean 165

Listați valorile adevărate pentru fiecare dimensiune începând de la zero. Frazele care folosesc doar egalitatea exprimă exact listele care în cele din urmă nu se mai schimbă.

Equality.formula\_fixed Spectrum.lean 189

Cu un singur loc rămas pentru a identifica un obiect și fără nume suplimentare sau relații, redenumirea totul păstrează judecata.

Equality. formulas\_cannot\_name Spectrum.lean 193

Dacă o formulă de acest fel selectează exact un obiect, nu pot fi două obiecte distincte pentru a începe cu.

Equality.no\_parity Spectrum.lean 197

Nici o propoziție care folosește doar egalitatea nu poate testa dacă mărimea este pară pentru fiecare mărime finită pozitivă.

Equality.nat\_room Spectrum.lean 205

Oricât de multe locuri specificăm, există destule numere naturale distincte pentru a le umple.

Equality.no\_finiteness Spectrum.lean 209

Orice propoziție care folosește doar egalitatea și care este valabilă în fiecare domeniu finit negolit, este valabilă și în domeniul infinit al tuturor numerelor naturale.

## 43

**Existând aici și existând peste tot**

Nevoia e întotdeauna relativă la posibilităţile pe care le admitem. Găsirea ceva aici nu ne dă dreptul de a presupune fiecare caz este nonempty.

Possibility.unavoidable Possibility.lean 21

Când fiecare lucru trebuie să vină cu tot ce are nevoie, un caz este nonempty exact atunci când sursa comună este prezentă.

Possibility.necessary\_iff Possibility.lean 25

Atunci când toate dependențele sunt respectate, sursa comună este prezentă în fiecare caz exact atunci când fiecare caz nu este gol.

Possibility. one\_necessary\_source Possibility.lean 30

Combine cele trei reguli pentru o sursă comună cu două condiții pe fiecare lume. Fiecare lume este nonempty și conține tot ce membrii săi au nevoie. Atunci o sursă unică este prezentă peste tot.

Possibility. path\_characterization Possibility.lean 42

Orice listă care respectă dependențele și include A trebuie să includă B exact atunci când putem urmări dependențele de la A la B.

Possibility. robust\_necessity Possibility.lean 46

Dintre toate listele negoale care respectă dependențele, singura sursă comună este indispensabilă pentru fiecare listă.

Possibility. no\_modal\_shortcut Possibility.lean 59

Chiar și cu ceva aici și o sursă unică în diagramă, permițând o listă goală exclude orice fiind prezent peste tot.

Possibility.shifting Possibility.lean 69

A şi B se schimbă. Cineva e mereu prezent, dar nimeni nu e prezent tot timpul.

Possibility. common\_by\_omission Possibility.lean 82

Să presupunem că nici o listă nu este goală, putem combina absențele din oricare două liste, iar o listă este finită. Cel puţin o persoană nu lipseşte niciodată.

Possibility.endless\_loss Possibility.lean 106

Continuă să ridici punctul de plecare al listei de numere întregi. Fiecare listă nu este goală şi putem continua să o restrângem. În cele din urmă, fiecare număr întreg cade.

Possibility. indistinguishable\_doubles Possibility.lean 114

Doi oameni pot apărea întotdeauna împreună, chiar dacă toate regulile sunt valabile. Prezenţa constantă lasă unicitatea deschisă.

## 44

**Dacă oamenii sunt prezenţi împreună, de ce numărul lor este încă nesigur?**

Restrângerea listei cât mai mult posibil arată doar că toți cei lăsați sunt mereu prezenți. Încă trebuie să ne întrebăm dacă oricare două pot fi deosebite.

Presence.minimum Presence.lean 23

Dacă putem combina absențele și avem o listă finită, o listă conține exact persoanele care sunt mereu prezente.

Presence.iff\_minimum Presence.lean 49

Având în vedere o listă finită, putem combina oricare două seturi de absențe exact atunci când există o listă care conține toți și numai oamenii mereu prezenți.

Presence.unique\_pattern Presence.lean 55

Condițiile de pe liste asigură prezența permanentă a cel puțin unei persoane. Toţi aceşti oameni au un singur tipar de aparenţă.

Presence.unique\_bearer Presence.lean 61

Cerința unei liste care să separe fiecare pereche de persoane distincte ne oferă o garanție suplimentară că numai o persoană este întotdeauna prezentă.

Presence.joint\_room Presence.lean 72

În exemplul în care o persoană este opțională și toate celelalte sunt întotdeauna prezente, putem păstra absențele din două liste simultan.

Presence.necessary\_room Presence.lean 80

În acest exemplu, toată lumea, cu excepția persoanei opționale, este întotdeauna prezentă.

Presence.mem\_enum Presence.lean 92

Lista finită de numere pe care o generăm include fiecare număr din intervalul specificat.

Presence.any\_size Presence.lean 103

Orice număr întreg pozitiv poate fi numărul exact de persoane prezente întotdeauna. Chiar dacă listele variază, acei oameni pot împărtăși un singur model de apariții.

## 45

**Cum formează dependențele individuale o cale?**

Aici urmăm săgeţile de la rezultate înapoi la condiţii. Sfârșitul fiecărei căi, reunirea ramurilor și conectarea diagramei abordează fiecare o problemă diferită.

Path.one Dependence.lean 20

O singură dependență directă este deja o cale de dependență.

Path.append Dependence.lean 22

Dacă poţi ajunge la A şi apoi să mergi de la A la B, unind cele două căi ajungi la B.

Path.along Dependence.lean 27

O proprietate păstrată de-a lungul fiecărei margini este păstrată până la celălalt capăt al oricărei căi finite.

Ground.pinned Dependence.lean 56

Urmărirea înapoi de la un punct fără condiții prealabile ne duce doar la acel punct în sine.

Ground.bound Dependence.lean 61

Dacă fiecare căutare inversă se termină, putem ajunge de la orice punct la unul fără alte condiţii.

Ground.normal Dependence.lean 72

Dacă fiecare căutare înapoi se termină și fiecare furcă se poate reuni, ajungem doar la un ultim punct de plecare dintr-un anumit loc.

Ground.transport Dependence.lean 90

Dacă fiecare căutare înapoi se termină și ramurile se pot reuni, două puncte conectate când ignorăm direcțiile săgeții conduc înapoi la același punct final de plecare.

Ground.one\_source Dependence.lean 100

O rețea nonempty, terminarea fiecărei căutări înapoi, ramuri care se pot reuni și o diagramă conectată împreună garantează o sursă comună unică.

Forks.without\_contact Forks.lean 11

Păstrați terminarea și regula pentru furculițe, dar permiteți două puncte izolate. Putem pierde sursa comună.

Forks.without\_join Forks.lean 28

Păstrați conectivitatea și terminarea, dar lăsați un lucru să depindă de două condiții fără legătură. Din nou putem pierde sursa comună.

## 46

**Având o sursă exclude urmărirea înapoi pentru totdeauna?**

A fi capabil să ajungi în cele din urmă în același loc este diferit de a avea toate căile la sfârșit.

Ground.near\_forward Dependence.lean 106

Orice rută pe care am putea-o urma de-a lungul săgeţilor rămâne deschisă după ce ştergem indicaţiile.

Ground.near\_backward Dependence.lean 111

Ştergeţi direcţiile şi putem urma un traseu de-a lungul săgeţilor invers.

Ground.conditions Dependence.lean 116

Cu o sursă comună nu există părţi izolate. Ramurile fiecărei furculiţe se pot întâlni la sursă.

Ground.exact Dependence.lean 122

Într-o rețea nonempty unde fiecare căutare înapoi se termină, având o sursă comună unică este echivalent cu a fi conectat cu fiecare furcă capabilă să se alăture din nou.

Ground.unique\_primitive Dependence.lean 126

Odată ce avem o sursă comună fără condiții prealabile, nu mai există un al doilea punct de plecare independent în diagramă.

Ground.rank Dependence.lean 129

Dacă un nivel marcat cu un număr natural scade strict cu fiecare pas înapoi, căutarea trebuie să înceteze.

Forks.without\_stop Forks.lean 51

Fiecare număr depinde de unul mai mare. Diagrama e conectată şi ramurile se pot întâlni, dar nu ajungem niciodată la un punct de plecare.

Forks. termination\_not\_required Forks.lean 76

La fiecare pas putem merge direct la zero sau putem continua să mergem la numere mai mari. Există încă o sursă comună unică, dar unele căi nu se termină niciodată.

## 47

**Ce putem învăţa din aceste înregistrări?**

Pentru a putea căuta un răspuns, este nevoie doar de o corespondenţă. Ea lasă deschis dacă cineva a învățat să-l folosească sau poate controla rezultatul.

Info.readable\_iff Information.lean 35

Putem căuta un răspuns dintr-un singur semnal exact atunci când răspunsul este același în oricare două situații care dau acel semnal.

Info.complete\_iff Information.lean 45

Un semnal răspunde la fiecare întrebare cu da sau nu cu privire la încercări dacă și numai dacă încercări distincte dau întotdeauna semnale distincte.

Info.propagate Information.lean 54

Să presupunem că există o sursă comună, fiecare căutare inversă se termină și intrările determină rezultatele din aval. Înregistrările identice la sursă dau apoi înregistrări identice în întreaga rețea.

Info.source\_criterion Information.lean 63

În această rețea deterministă, sursa poate distinge toate încercările exact atunci când înregistrările întregii rețele le pot distinge.

Info.first\_difference Information.lean 71

Dacă rețeaua se schimbă și intrările determină rezultatele din aval, numai sursa se poate schimba, în timp ce toate intrările sale directe rămân fixe.

Info.frozen Information.lean 83

Când intrările determină rezultatele din aval și fiecare căutare în urmă se termină, fixarea sursei comune fixează întreaga rețea.

Info.powers Information.lean 87

Dacă semnalul distinge fiecare caz, posibilitatea de a-l seta la orice valoare posibilă este echivalentă cu posibilitatea de a realiza orice descriere realizabilă a unui caz.

Info.signal\_not\_control Information.lean 96

Același afiș distinge două situații. Un controlor poate selecta ambele, iar altul poate selecta doar unul. Văzând diferența nu oferă nici o garanție de control.

Info.internal\_limit Information.lean 106

Dacă fiecare stat poate codifica doar o singură întrebare, cel puțin o întrebare cu da sau nu despre state va lipsi din listă.

Info.two\_laws Information.lean 118

Două puncte cu o singură dependență unidirecțională îndeplinesc toate cele trei condiții. Căile se termină, ramurile se pot reuni iar diagrama este conectată.

Info.need\_local\_law Information.lean 129

Lasă un punct din aval să se schimbe singur. Sursa poate rămâne fixă, în timp ce înregistrările combinate încă deosebesc două cazuri.

## 48

**Cum putem conecta două nume?**

În primul rând necesită indicii coerente. Citeşte fiecare legătură a aceleiaşi persoane în orice direcţie şi urmează legăturile una câte una de-a lungul unui lanţ.

Names.rev Names.lean 25

Dacă un lanţ de indicii de la aceeaşi persoană duce de la A la B, duce şi de la B la A.

Names.trans Names.lean 30

Dacă dovezile leagă A de B ca fiind aceeași persoană, și de asemenea leagă B de C în acest fel, leagă A de C.

Names.same Names.lean 32

Dacă fiecare indiciu al aceleiasi persoane este de încredere, un lanț de aceste indicii încă identifică o persoană.

Names.conflict Names.lean 40

Dacă o înregistrare de încredere spune că numele din două grupuri diferite se referă la oameni diferiţi, oamenii din aceste grupuri trebuie să fie diferiţi.

Names.card Names.lean 48

Două nume sunt conectate prin legături de aceeași persoană exact atunci când listele de nume accesibile de la fiecare sunt identice.

Names.faithful Names.lean 55

Fără conflict, putem atribui o persoană diferită fiecărui grup de nume conectate şi să satisfacem toate indiciile.

Names.consistent Names.lean 59

Atribuirea tuturor numelor persoanelor este posibilă exact atunci când nici o pereche numită în mod explicit diferită nu este, de asemenea, conectată prin legături de aceeași persoană.

Names.equality Names.lean 65

Cu indicii coerente şi fără limită la numărul de persoane, două nume trebuie să se refere la aceeaşi persoană numai dacă un lanţ de indicii de aceeaşi persoană le conectează.

## 49

**Când putem exclude o altă persoană?**

Putem să unim două nume? Comparați o întrebare similară în rețea. Dacă toată lumea trebuie să treacă printr-o singură persoană, asta exclude alte echipe de succes?

Names.fuse Names.lean 71

Odată ce înlocuim numărul lui B cu cel al lui A, ambele au același număr.

Names.changed Names.lean 73

Când unim doar două grupuri de numere, orice numere distincte anterior care devin egale trebuie să provină din aceste două grupuri.

Names.can\_merge Names.lean 82

Dacă nici un indiciu nu spune că cele două grupuri numesc persoane diferite, tratarea lor ca o singură persoană încă se potrivește cu orice condiție cunoscută.

Names.inequality Names.lean 92

Cu indicii coerente, două nume trebuie să se refere la oameni diferiți dacă și numai dacă cel puțin un indiciu dintre cele două grupuri spune că oamenii sunt diferiți.

Names.undecided Names.lean 98

Fără nici un lanţ de la aceeaşi persoană, nici dovezi ale unor persoane diferite, putem aranja un caz cu o singură persoană şi altul cu două.

Names.elimination Names.lean 104

Dacă lista într-adevăr include pe toată lumea și am exclus toți ceilalți candidați, putem identifica cel care rămâne.

Network.aligns Network.lean 10

În rețeaua de testare, persoana care decide dacă echipa acoperă toate rutele este exact persoana prin care trebuie să treacă fiecare rută către un terminal public.

Network.one Network.lean 24

Marchează ambele terminale ca şi oameni. Există încă o singură persoană prin care trebuie să treacă toate căile.

Network.both\_teams Network.lean 36

Că o singură persoană poate acoperi toate rutele. Celelalte pot reuşi şi ele acoperind ambele terminale.

Network.weaker Network.lean 44

Chiar şi cu o singură persoană pe fiecare rută, ambele echipe dintr-o divizie pot avea succes. Cele două cerințe diferă în intensitate.

## 50

**Prin ce puncte trebuie să treacă fiecare traseu?**

Specificaţi punctele pe care le putem folosi de-a lungul unei căi. Dacă există o cale prin regiune, putem studia punctele de care are nevoie fiecare rută.

Route.start Routes.lean 19

O regiune care permite un traseu complet trebuie să includă punctul de plecare.

Route.last Routes.lean 24

O regiune care permite un traseu complet trebuie să includă și destinația.

Route.relax Routes.lean 29

Extindeţi regiunea şi fiecare rută deschisă anterior rămâne deschisă.

Route.prepend Routes.lean 34

Adăugați un pas în față și includeți noul punct de plecare din regiune pentru a face un traseu mai lung.

Route.append Routes.lean 38

Două căi care se întâlnesc capăt cu capăt în aceeași regiune formează, de asemenea, o cale în acea regiune.

Route.plain Routes.lean 43

Scoateţi restricţiile de la punctele de-a lungul drumului şi fiecare rută deschisă anterior rămâne deschisă.

Route.paths Routes.lean 48

Dacă există o cale, o putem urma când fiecare punct este permis.

Route.tails Routes.lean 53

De la fiecare punct de-a lungul unui traseu permis putem continua spre destinaţia iniţială.

Route.trim Routes.lean 58

Eliminarea punctelor inaccesibil de la un punct de plecare anterior păstrează această parte a traseului prin punctul de plecare actual.

RouteOrder.closed Routes.lean 71

Dacă urmărirea înapoi cu un pas la un moment dat trebuie să se încheie, urmărirea înapoi cel puțin cu un pas la un timp nu poate continua la nesfârșit.

RouteOrder.lower\_of\_ne Routes.lean 80

Să ajungi de la A la un alt punct B necesită cel puţin un pas.

RouteOrder.no\_loop Routes.lean 85

Dacă fiecare căutare înapoi se termină, nici un număr pozitiv de pași nu ne poate duce înapoi la același loc.

## 51

**În ce ordine trebuie să trecem prin acele puncte?**

Urmăreşte un mesaj de la destinatar până la sursă. Dacă fiecare rută de întoarcere de la B trece prin C, atunci C este mai aproape de sursă decât B sau este B în sine.

RouteOrder.antisym Routes.lean 89

Să presupunem că fiecare căutare înapoi trebuie să se oprească. Dacă putem urmări A înapoi la B și B înapoi la A, trebuie să fie aceeași poziție.

RouteOrder.minimal Routes.lean 95

Când fiecare căutare inversă se termină, orice set negolit de puncte candidate are cel puțin unul de la care putem urmări înapoi la nici un alt candidat.

RouteOrder.self Routes.lean 108

Orice rută care începe într-un punct include acel punct.

RouteOrder.endpt Routes.lean 109

Toate rutele către o anumită destinație includ acea destinație.

RouteOrder.transfer Routes.lean 111

Dacă un punct necesar este diferit de punctul de plecare, acesta rămâne inevitabil după orice prim pas.

RouteOrder.below Routes.lean 114

Dacă putem ajunge la sursă, putem ajunge la fiecare punct care se află pe toate căile spre ea.

RouteOrder.comesAfter Routes.lean 117

Fiecare cale către sursă trece prin A. Fiecare cale de la A către sursă trece prin B. Deci și calea inițială trebuie să treacă prin B.

RouteOrder.if\_children Routes.lean 120

Înainte de a ajunge la sursă, dacă un punct este inevitabil după fiecare prim pas posibil, este deja inevitabil.

RouteOrder.compare Routes.lean 127

Punctele de pe fiecare traseu de la un anumit loc la sursă au o ordine. Cel puţin unul din cele două se află pe fiecare rută de la celălalt la sursă.

RouteOrder.nearest Routes.lean 142

Din orice grup non-gol de puncte comune inevitabile putem alege cel mai apropiat de sursă. Toate celelalte trebuie să treacă prin ea pentru a ajunge la sursă.

## 52

**Când întâlnirile în perechi implică faptul că o persoană este prezentă pe tot parcursul?**

Numărați numai punctele marcate ca persoane în avans. Traseele pot partaja o mașină fără a partaja o singură persoană.

Bottleneck.flip Bottleneck.lean 25

Dacă rutele de la A și B împărtășesc un punct inevitabil, schimbarea A și B păstrează acest fapt.

Bottleneck.backwards Bottleneck.lean 29

Dacă semnele de pe două căi nu se suprapun, schimbarea căilor le lasă despărțite.

Bottleneck.consolidate Bottleneck.lean 35

Să presupunem că fiecare posibil pas înapoi pe această parte împărtăşeşte o persoană inevitabilă cu cealaltă parte. Putem găsi o persoană prin care ambele părţi trebuie să treacă deja.

Bottleneck.advance Bottleneck.lean 48

Dacă părțile nu au o persoană inevitabilă în comun, o parte încă scurtă a sursei poate face cel puțin un pas înapoi și poate păstra acea proprietate.

Bottleneck.lift Bottleneck.lean 55

Să presupunem că două rute nu împart oameni. Dacă punctul pe care vrem să-l adăugăm nu împărtășește nicio persoană cu cealaltă rută, putem adăuga cu siguranță acel pas.

Bottleneck.base Bottleneck.lean 63

Când un capăt este deja sursa și cele două părți nu împărtășesc nicio persoană inevitabilă, putem alege direct două rute care nu împărtăşesc nicio persoană.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Dacă fiecare căutare în urmă se termină, două tabere fără o persoană comună inevitabilă au rute complete care nu împărtășesc deloc oameni.

Bottleneck.pair\_iff Bottleneck.lean 92

Fiecare pereche de rute trase înapoi de la cei doi destinatari împărtășește o persoană exact atunci când există o persoană nici o parte nu poate evita.

Bottleneck.common Bottleneck.lean 113

Având în vedere sursa şi destinatarul, să presupunem că fiecare căutare inversă se termină şi fiecare pereche de rute complete împărtăşeşte o persoană. Dintre oamenii de pe fiecare rută, exact unul este cel mai aproape de sursă.

Bottleneck.from\_gate Bottleneck.lean 130

Dacă o persoană se află pe fiecare rută, oricare două rute se vor întâlni cu acea persoană.

Bottleneck.criterion Bottleneck.lean 133

În condițiile noastre de rețea, testarea dacă fiecare pereche de rute împărtășește o persoană este echivalentă cu testarea pentru un mesager comun unic cel mai apropiat de sursă.

Bottleneck.failure Bottleneck.lean 139

Dacă nu există nici o persoană pe fiecare rută din rețea, putem alege două rute care nu împărtășesc nici o persoană.

## 53

**Urmărirea diferențelor în ceea ce primim înapoi la expeditor**

Pune toate mesajele destinatarilor împreună. Dacă intrările determină ieșirile, o diferență în ieșiri duce înapoi la o diferență în amonte.

Transmission.trace\_change Transmission.lean 22

Într-o rețea în care intrările determină rezultatele din aval, diferite înregistrări la destinatar ne permit să urmărim o cale de diferențe până la sursă.

Transmission. carries\_difference Transmission.lean 40

În cazul în care înregistrările din aval fac distincție între două încercări, înregistrarea de la fiecare post inevitabil trebuie să le facă distincția.

Transmission.clarity Transmission.lean 46

Dacă înregistrările primite disting toate cazurile, înregistrarea la orice post comun pentru fiecare rută le distinge, de asemenea, pe toate.

Transmission.source\_clear Transmission.lean 54

Dacă înregistrările primite fac distincție între toate cazurile, înregistrarea la sursă face distincție între toate.

Transmission.read\_together Transmission.lean 58

În aceste condiții, sursa și postul partajat pot răspunde la aceleași întrebări cu da sau nu despre studii din înregistrările lor.

Transmission.source Transmission.lean 91

În condițiile unei rețele complete, există o singură sursă comună. Este prezent în fiecare caz şi înregistrările sale disting toate procesele.

Transmission.channel Transmission.lean 97

Pentru o astfel de sursă există exact un singur post uman comun pentru fiecare rută. Ocupă un loc diferit de sursă şi distinge la fel de multe încercări.

Transmission.combined Transmission.lean 104

Aducerea celor două argumente într-o singură rețea identifică atât sursa comună unică, cât și postul comun cel mai apropiat de ea.

Transmission.no\_visibility Transmission.lean 111

Dacă înregistrările din aval nu reușesc să distingă toate studiile, putem da un exemplu în care sursa distinge studiile pe care postul inevitabil nu le poate distinge.

## 54

**Combinarea listelor de la infinit de multe persoane**

Începe cu o metodă matematică generală. Adăugați câte o persoană la un moment dat și permiteți combinarea oricărui lanț de liste cuibărite.

Chain.le\_self Chain.lean 26

Toţi cei de pe o listă aparţin acelei liste.

Chain.antisym Chain.lean 28

Dacă fiecare din cele două liste conţine pe cealaltă, ele includ aceiaşi oameni.

Chain.trans Chain.lean 31

Toată lumea de pe lista A este pe lista B. Toată lumea de pe lista B este pe lista C. Deci toată lumea de pe lista A este pe lista C.

Chain.member Chain.lean 34

Combinaţi persoanele din mai multe liste şi fiecare listă originală este conţinută în lista combinată.

Chain.extend Chain.lean 50

Adăugarea unei persoane alese păstrează pe toată lumea deja pe listă.

Chain.compareWith Chain.lean 52

Comparați orice etapă cu o etapă care îndeplinește regula pentru adăugarea unei persoane la un moment dat. Cealaltă etapă fie se încadrează în ea, fie deja conține următorul pas.

Chain.tight Chain.lean 72

Fiecare etapă pe care o construim îndeplineşte regulile pentru adăugarea unei persoane la un moment dat.

Chain.tower Chain.lean 102

Se pot compara listele cultivate în modul specificat. Dintre oricare două, unul trebuie să-l conţină pe celălalt.

Chain.top Chain.lean 108

Alegeți o persoană nouă ori de câte ori lipsește cineva și permiteți combinarea listelor plasate. Putem în cele din urmă include pe toată lumea.

Chain.induction Chain.lean 120

Să presupunem că o proprietate este valabilă pentru lista goală, supraviețuiește adăugării oricărei persoane și supraviețuieşte combinării listelor imbricate. Atunci e valabil pentru lista tuturor.

## 55

**Cât implică trei reguli de vot împreună?**

Mai multe voturi nu pot face rău. Inversarea fiecărui vot inversează rezultatul. Numărarea rândurilor mai întâi şi a coloanelor mai întâi dă acelaşi răspuns la fiecare tabel pătrat.

Selection.endpoints Selection.lean 31

Dacă mai multe voturi cu "da" nu pot face rău şi inversarea tuturor voturilor inversează rezultatul, respingerea unanimă pierde şi aprobarea unanimă câştigă.

Selection.exclusive Selection.lean 36

Conform acestor două reguli, două echipe fără membri comuni nu pot să facă propunerea pe cont propriu.

Selection.no\_split Selection.lean 40

Când toate cele trei reguli de vot se aplică, două echipe care pierd separat pierd și împreună.

Selection.chain\_limit Selection.lean 68

Ia un lanț de echipe pierzătoare cuibărit de orice lungime. Cele trei reguli garantează că chiar şi echipa combinată pierde.

Selection.single Selection.lean 86

Chiar şi cu un număr infinit de votanţi, cele trei reguli asigură că cineva poate susţine propunerea cu un singur vot.

Selection.individual Selection.lean 95

Să presupunem că mai multe voturi "da" nu pot face rău şi inversarea fiecărui vot inversează rezultatul. Dacă o persoană poate câștiga singură, propunerea trebuie să piardă fără acea persoană.

Selection.identity Selection.lean 106

Dacă rezultatul fiecărui vot se potrivește întotdeauna atât cu votul lui A, cât și cu votul lui B, A și B trebuie să fie aceeași persoană.

Selection.exactly\_one Selection.lean 109

Împreună, cele trei reguli dau un vot unic decisiv. Rezultatul este întotdeauna în acord cu răspunsul persoanei respective.

Selection.point\_laws Selection.lean 114

Alegerea în prealabil a unui votant decizional și luarea răspunsului acelei persoane ca rezultat într-adevăr satisface toate cele trei reguli.

Selection.as\_point Selection.lean 117

Dacă o regulă este de acord cu votul unei persoane la fiecare vot, este aceeași funcție ca și citirea directă a votului.

Selection.characterization Selection.lean 122

Cele trei condiții de vot împreună sunt echivalente cu a avea exact un votant al cărui vot determină întotdeauna rezultatul.

Selection.no\_anonymous Selection.lean 132

Cu două persoane distincte, nu putem păstra toate cele trei condiții și, de asemenea, insistăm că schimbarea oricăror două voturi nu schimbă niciodată rezultatul.

## 56

**Ce se poate schimba dacă renunțăm la o regulă?**

Verificați cele trei condiții pe exemple mici. Apoi, întrebaţi-i separat dacă îi puteţi ajuta pe toţi împreună şi dacă îi puteţi ajuta pe fiecare în parte.

Choices.more\_mono Choices.lean 19

Când o majoritate de trei deja aprobă, un vot mai mult nu poate cauza o pierdere.

Choices.more\_dual Choices.lean 25

Întoarce toate cele trei voturi şi rezultatul majorităţii se întoarce de asemenea.

Choices.table\_result Choices.lean 33

Pe aceeaşi masă pătrată cu trei persoane, cine primeşte mai întâi majoritatea în rând câştigă şi cine primeşte majoritatea în coloană pierde.

Choices.without\_exchange Choices.lean 36

Votul majorităţii între trei îndeplineşte primele două reguli. Fără regula rândului şi coloanei, o singură persoană nu trebuie să decidă rezultatul.

Choices.without\_dual Choices.lean 46

Să fie suficient un singur vot afirmativ. Mai multe voturi da nu pot face rău și rândurile și coloanele sunt de acord, dar inversarea tuturor voturilor poate păstra rezultatul neschimbat. Nu trebuie să o decidă un singur alegător.

Choices.without\_mono Choices.lean 62

Întotdeauna ia opusul unui anumit vot. Acest lucru respectă inversarea și ordinea de numărare, dar mai multe voturi da poate face rău. Regula nu copiaza votul nimanui.

Choices.common Choices.lean 82

Să presupunem că succesul pentru toată lumea împreună urmează cele trei reguli și niciun beneficiar individual nu are două echipe de succes separate. Aceeași persoană decide succesul fiecărui beneficiar.

Choices. joint\_can\_hide\_backups Choices.lean 99

Chiar şi atunci când succesul tuturor depinde de o singură persoană, un beneficiar poate avea alţi asistenţi. Verificaţi "toţi împreună" şi "fiecare persoană" separat.

## 57

**Pe cine întâlnim pe fiecare drum?**

O echipă are succes atunci când fiecare rută completă întâlnește cel puțin un membru al echipei.

Cuts.increasing Cuts.lean 23

Odată ce o echipă acoperă toate rutele de transmitere, adăugarea de oameni păstrează toate rutele acoperite.

Cuts.presence Cuts.lean 28

Având un destinatar și o sursă accesibilă, cineva poate acoperi fiecare rută singur exact când acea persoană este pe fiecare rută.

Cuts.all\_or\_none Cuts.lean 40

Dacă o echipă eşuează, ceilalţi trebuie să reuşească. Această condiție este echivalentă cu necesitatea ca fiecare pereche de rute să împartă o persoană.

Cuts.sole Cuts.lean 61

Toată lumea, cu excepția unei anumite persoane eșuează chiar împreună exact atunci când există un traseu care nu întâlnește niciun alt mesager.

Cuts.exact\_person Cuts.lean 76

Succesul unei echipe depinde doar de faptul dacă o anumită persoană se alătură exact atunci când fiecare rută întâlnește acea persoană și cel puțin o rută întâlnește doar acea persoană.

Cuts.dual\_point Cuts.lean 89

Într-o rețea cu o rădăcină în care urmărirea înapoi se termină întotdeauna, exact o parte a fiecărei divizii reușește dacă și numai dacă cineva este pe fiecare rută și este singura persoană pe cel puțin o rută.

Cuts.coincide Cuts.lean 103

Pentru aceste reguli despre acoperirea rutelor, dacă exact o parte reuşeşte în fiecare divizie, toate cele trei condiţii de vot sunt deja valabile.

Cuts.no\_second Cuts.lean 111

Dacă exact o parte reuşeşte în fiecare diviziune, două persoane distincte nu pot acoperi toate rutele singure.

## 58

**A fi capabil să ajuți și a fi dispus să ajuți**

Există două moduri de a utiliza un voucher. În primul rând, precizaţi ce se poate face şi cât costă. Apoi comparaţi alegerile în diferite moduri de punctajare.

Gift.singles Gift.lean 23

Dacă numele nu fac nicio diferență pentru scor, orice două rezultate care beneficiază doar de o persoană ar trebui să aibă scoruri egale.

Gift.strict\_iff Gift.lean 31

Să presupunem că toți beneficiarii singuri contează la fel și ajutând o persoană în plus întotdeauna îmbunătățește rezultatul. O alternativă e mai bună decât să ajuţi doar o singură persoană exact atunci când ajuţi cel puţin două persoane.

Gift.capacity Gift.lean 57

Conform regulilor de votare, dacă fiecare persoană nu are o echipă de rezervă independentă, exact un participant poate aduce succesul tuturor singur și este necesar pentru fiecare echipă de succes.

Gift.outcome Gift.lean 74

Dacă participantul cheie poate beneficia pe toată lumea și alege să renunțe la propria sa parte, exact ceilalți oameni beneficiază.

Gift.offered Gift.lean 78

Sub aceste ipoteze despre abilitate și punctaj, există o persoană cheie unică care poate transfera beneficiul lor altora. Rezultatul se îmbunătățește strict atunci când cel puțin alți doi beneficiază.

Gift.still\_more Gift.lean 90

Acordarea de puncte suplimentare unei anumite persoane poate păstra totuși regula că păstrarea tuturor beneficiarilor curenți și adăugarea unui altul îmbunătățește rezultatul.

Gift.reversal Gift.lean 101

Pentru aceleași două utilizări ale voucherului, acordarea de greutate suplimentară numai pentru sine poate inversa preferința, în timp ce încă apreciază fiecare beneficiar suplimentar.

Roster.sample Roster.lean 10

Cu suficiente obiecte distincte pe o listă, putem potrivi fiecare dintre un număr dat de etichete la un obiect diferit.

Roster.expand Roster.lean 25

Dacă putem potrivi fiecare persoană din A cu o persoană diferită din B, atunci B are loc pentru cel puțin la fel de mulți oameni ca A.

Roster.capacity\_of Roster.lean 29

Dacă toată lumea se încadrează într-un set finit de locuri separate, există un număr exact. Putem enumera atât de mulţi oameni şi nu mai mult.

Roster.finite\_score Roster.lean 41

Pentru orice populație finită există un mod de punctaj care ignoră numele și recompensele ajutând o persoană în plus, păstrând în același timp toți beneficiarii anteriori.

Roster.test\_case Roster.lean 81

Dă trei persoane aceleași opțiuni pentru răscumpărarea unui voucher. Două modalități de evaluare a unui beneficiar suplimentar pot încă să nu fie de acord cu privire la renunțarea la voucher.

## 59

**Momentul unui mesaj și durata de viață a expeditorului său**

Două încercări au intrări identice mai devreme și răspunsuri diferite mai târziu. La postul inevitabil persoana trebuie să vorbească în persoană în timp ce este în viață.

History.view\_iff History.lean 54

Două înregistrări se potrivesc până la un moment când se potrivesc în fiecare moment la sau înainte de acel moment.

History.causal History.lean 62

Dacă intrările până la fiecare dată determină rezultatele până la acel moment, întregul istoric al intrărilor determină întregul rezultat.

History.lost\_signal History.lean 68

La un post rezervat pentru o persoană în viață care vorbește în persoană, niciun mesaj nu iese în momentul în care acea persoană este moartă.

History.silent History.lean 74

Să presupunem că înregistrările anterioare sunt de acord, persoana rămâne moartă pe tot intervalul ulterior și nimeni nu poate trimite un mesaj în locul lor. Înregistrările de la post încă sunt de acord în ambele procese.

History.living\_window History.lean 85

Dacă răspunsurile anterioare sunt de acord, dar noile răspunsuri diferă, iar diferența trebuie să treacă printr-un post în care doar o persoană în viață poate vorbi în persoană, acea persoană a fost în viață pentru cel puțin un moment între ele.

History.actual\_again History.lean 94

Legati o moarte confirmata cu un moment mai tarziu cand aceeasi persoana este in viata. Aceasta dă secvenţa vieţii din nou după moarte.

History.same\_bearer History.lean 101

În condiţiile unei reţele complete, să presupunem că aceeaşi persoană inevitabilă a murit cu adevărat. Un nou răspuns care îndeplinește condițiile pentru vorbirea personală implică faptul că persoana a fost din nou în viață în intervalul dat.

History.next\_slot History.lean 110

Dacă intervalul de timp se reduce doar la intervalul următor, activitatea în cauză are loc în acel interval.

History.fresh\_origin History.lean 117

Într-o rețea în care punctele din aval nu se pot schimba fără motiv sau nu pot vedea viitorul, o diferență în noile răspunsuri trebuie să reflecte o nouă diferență la sursă.

## 60

**Testarea răspunsurilor preînregistrate și live**

Un terminal se conectează la un singur stâlp de releu. Schimbarea cablurilor poate lăsa ieșirea neschimbată, astfel încât înregistrările singure ne pot conduce să identificăm persoana greșită ca fiind inevitabilă.

Relay.src Relay.lean 34

Cu cablurile din experimentul de releu, fiecare punct duce înapoi la aceeaşi sursă care nu depinde de niciun alt punct.

Relay.graph Relay.lean 43

Această cablare îndeplinește cele trei condiții. Urmărind capetele invers, ramurile se pot reuni iar întreaga diagramă este conectată.

Relay.gate Relay.lean 52

Mesagerul conectat la terminal se află pe fiecare rută completă.

Relay.short Relay.lean 63

Pentru fiecare terminal putem da un traseu complet cu doar trei puncte, terminalul, persoana conectată la el și sursa.

Relay.unique\_gate Relay.lean 69

Urmează drumul cel mai scurt. Nici un alt mesager decât cel conectat la terminal nu poate fi pe fiecare rută.

Relay.first Relay.lean 77

Acest mesager este mesagerul comun cel mai apropiat de sursă.

Relay.signal Relay.lean 91

Trimite un semnal la momentul ales și înregistrarea semnalului distinge cele două valori de intrare.

Relay.echo Relay.lean 96

În cazul în care primirea nu poate preceda trimiterea și două jurnale de trimitere sunt de acord până la o anumită dată, livrarea întârziată nu poate crea o diferență mai devreme.

Relay.causalPast Relay.lean 106

Când un mesaj este trimis la sau înainte de primire, acest experiment de releu nu folosește nicio intrare înainte de a exista.

Relay.laws Relay.lean 117

Dacă trimiterea precede primirea sau acestea se întâmplă împreună, experimentul de releu îndeplinește toate condițiile de rețea enumerate aici.

## 61

**Cum afectează diferenţa de timp judecata noastră?**

Utilizaţi intervalul 0 pentru viaţa înainte de moarte şi intervalul 1 pentru moarte. Comparați explicațiile unui mesaj primit numai în intervalul 2.

Relay.original Relay.lean 128

Sursa în experiment este prezentă în fiecare caz și înregistrarea sa distinge toate cazurile.

Relay.channel Relay.lean 131

Postul inevitabil ocupă un punct diferit de sursă și transmite suficiente informații pentru a distinge fiecare caz.

Relay.chosen\_iff Relay.lean 135

O persoană este primul intermediar inevitabil pe care îl căutăm dacă și numai dacă conexiunea trece de fapt prin acea persoană.

Relay.timing Relay.lean 141

În acest experiment, un nou răspuns necesită trimiterea după limita inițială și primirea la noul termen limită. Aceste condiții sunt de asemenea suficiente.

Relay.involved Relay.lean 170

Fiecare post uman isi da output-ul in acelasi timp. A cere ca doar cei vii să vorbească este, prin urmare, echivalent cu a cere ca toți acești oameni să fie în viață atunci când trimit.

Cases.died Cases.lean 26

În ambele calendare, persoana pe care am ales-o era în viaţă mai devreme şi moartă în prima zi.

Cases.recovered Cases.lean 30

În aceste calendare, trecerea la o revenire la viaţă mai târziu determină exact dacă persoana aleasă trăieşte din nou.

Cases.still Cases.lean 39

În calendarul fără întoarcere la viaţă, acea persoană rămâne moartă din prima zi încoace.

Cases.old Cases.lean 57

O înregistrare făcută în prealabil permite persoanei să trăiască din nou mai târziu sau să rămână mort pentru totdeauna. Ambele cazuri se potrivesc experimentului.

Cases.newTrial Cases.lean 62

Alternativa în care persoana trăiește din nou și dă un nou răspuns la momentul respectiv îndeplinește, de asemenea, toate condițiile.

Cases.late\_but\_old Cases.lean 67

Fără întârziere în transmiterea înregistrării anterioare, aceasta este un nou răspuns în sensul înregistrărilor anterioare identice urmate de răspunsuri diferite.

## 62

**Cum funcționează un scenariu ales în avans?**

Trimite un număr la început. Un sistem automat îl foloseşte pentru a selecta un răspuns. Această construcție permite orice tabel de căutare și lasă deschisă fezabilitatea în lumea reală.

Archive.coding Archive.lean 38

Pune un marker format comun pe fiecare înregistrare publică și încă mai putem spune care conținutul original a fost același.

Archive.key\_read Archive.lean 42

Acordați fiecărei încercări un număr propriu. Citind-o o dată se disting încercările.

Archive.read Archive.lean 47

Dacă înregistrările publice erau distincte de la început, aplicarea aceluiași format de publicare le menține distincte.

Archive.key\_iff Archive.lean 51

În această construcție, două încercări diferite pot avea istorii identice la sursă sau la postul cheie numai înainte de trimiterea numărului.

Archive.causal\_iff Archive.lean 67

Putem publica toate înregistrările la timp fără a folosi informații viitoare mai devreme exact când diferite studii au rezultate identice înainte de a ajunge la număr.

Archive.laws Archive.lean 89

Când studiile au înregistrări distincte și nu există diferențe înainte de sosirea numărului, sistemul nostru îndeplinește toate cerințele pentru rețea.

Archive.role Archive.lean 99

Sistemul aranjat în prealabil are încă o sursă comună valabilă și un post inevitabil care transmite toate informațiile distinctive.

Archive.active Archive.lean 105

Atâta timp cât toată lumea este în viață atunci când numărul este predat, publicarea automată ulterioară respectă regula că oamenii vorbesc în persoană doar în timp ce sunt în viață.

Archive.fresh\_iff Archive.lean 112

Cu ordinea corectă a timpului, o nouă diferență apare exact atunci când numărul iese după limita inițială și înregistrările publice diferă de noul termen limită.

## 63

**Cât timp avem nevoie de un dosar public?**

Fără o limită independentă privind momentul în care a fost ales scenariul, putem păstra fiecare mesaj public exact la fel și totuși să dăm rezultate opuse pentru viață.

Archive.recordable Archive.lean 147

Să presupunem că fiecare proces are o înregistrare publică distinctă. Dacă atribuim numere la început, putem livra acele înregistrări exacte indiferent dacă persoana revine sau nu mai târziu la viață.

Archive.no\_public\_test Archive.lean 155

Lăsați scriptul să fie ales în prealabil și chiar o înregistrare publică de orice lungime poate să se potrivească cu două calendare opuse ale vieții. Amândouă trec verificările reţelei.

Archive.compatible\_live Archive.lean 163

Unele relatări care se deosebesc numai mai târziu pot veni de la o persoană care a revenit la viaţă şi răspunde imediat. Acestea îndeplinesc condițiile pentru un răspuns cu adevărat nou.

Archive.remove\_duplicates Archive.lean 171

Tratarea înregistrărilor publice identice ca pe o singură ieșire. Fiecare proces original poate încă să-şi recupereze dosarul complet.

Archive.nobody Archive.lean 184

Într-o poveste despre doi oameni, unul moare şi rămâne mort în timp ce celălalt rămâne în viaţă. Nimeni nu mai trăieşte după moarte.

Archive.stronger\_target Archive.lean 194

Dacă permitem aranjamente anticipate, chiar şi o înregistrare care urmează un traseu personal specificat nu poate garanta nici o afirmaţie mai puternică care cere ca cineva să trăiască din nou după moarte.

Archive.existence\_only Archive.lean 202

Dacă o revendicare necesită ca cel puțin o persoană să trăiască din nou după moarte, simpla existență a ceva nu o poate stabili în fiecare domeniu negolit și în fiecare calendar al vieții.

Archive.both\_signs Archive.lean 209

În acelaşi domeniu non-void putem aranja ca cineva să trăiască din nou după moarte sau ca nimeni să nu trăiască.

Archive.all\_logs Archive.lean 217

Dacă permitem alegerea anticipată a unui scenariu și tabele de căutare nelimitate, fiecare set de înregistrări publice permite rezultate opuse pentru viață. Aceasta include înregistrările repetate.

## 64

**Ce poate exclude același mesaj?**

Fixarea înregistrării publice diferă de fixarea înregistrărilor complete în fiecare punct. Chiar si aceasta din urma poate lasa viata ulterioara nelinistita.

Cases.fresh Cases.lean 70

Exemplul unui răspuns la fața locului îndeplinește cerința înregistrărilor anterioare identice și a unor noi răspunsuri diferite în a doua zi.

Cases.same\_visible\_history Cases.lean 73

O înregistrare anterioară și un răspuns la fața locului pot utiliza aceeași cablare și pot da înregistrări identice la fiecare terminal public în orice moment.

Cases.output\_is\_sensitive Cases.lean 79

Chiar și răspunsurile care reflectă cu acuratețe două intrări diferite pot fi înregistrate în prealabil.

Cases.both Cases.lean 86

Fix numele, rutele și toate mesajele în rețea. Încă mai avem un calendar în care persoana trăieşte din nou şi unul în care persoana nu trăieşte niciodată.

Cases.even\_identified Cases.lean 94

Chiar dacă aceeași persoană îndeplinește rolurile de sursă și mesager, înregistrarea anterioară încă permite ambele rezultate pentru viață.

Cases.strong\_independence Cases.lean 100

Toate aceste condiţii structurale, împreună cu un deces confirmat, nu garantează nici o revenire ulterioară la viaţă, nici o absenţă continuă a vieţii.

Cases.stronger Cases.lean 108

Dacă o afirmație mai puternică necesită ca persoana aleasă să trăiască din nou după moarte, condițiile împărtășite de aceste experimente nu pot garanta nici această afirmație mai puterniță.

Cases.from\_existence Cases.lean 113

În acest model, simplul fapt că un domeniu nu este gol cu siguranță nu poate stabili afirmații pe care nici condițiile experimentale mai puternice nu reușesc să le stabilească.

Cases.next\_life Cases.lean 120

Să presupunem că numai această persoană poate vorbi în persoană la poștă, persoana este moartă în prima zi și apare un răspuns cu adevărat nou în a doua zi. Persoana este în viață în a doua zi.

## 65

**În ce zi este prima o persoană în viaţă din nou?**

Testarea unui răspuns automatizat, o persoană îndeplinind două roluri și aceleași înregistrări sub cabluri diferite separat. Data are nevoie de dovezi pentru ambele limite.

Cases.realized Cases.lean 128

Putem scrie un exemplu matematic concret al argumentului condițional de mai sus. Premisele sale se potrivesc împreună.

Cases.machine Cases.lean 131

Lasă o mașină să răspundă după ce persoana moare și chiar un răspuns cu adevărat nou mai târziu nu oferă nici o garanție că persoana a fost în viață din nou.

Cases.no\_identification Cases.lean 139

Păstrează întregul experiment, moartea şi noul răspuns. O singură persoană poate completa atât sursa, cât și postarea, sau două persoane le pot completa separat.

Cases. same\_records\_different\_gate Cases.lean 148

Păstraţi mesajele la fiecare punct şi schimbaţi doar cablurile. O persoană diferită poate deveni cea prin care trebuie să treacă fiecare rută.

Calendar.unique\_time Calendar.lean 19

Dupa o moarte, doua date diferite nu pot fi amandoua prima zi de intoarcere la viata.

Calendar.interval Calendar.lean 22

Pentru a stabili o primă revenire într-o anumită zi, excludeți viața în perioada intermediară și confirmați viața până în acea zi. Împreună acestea sunt de asemenea suficiente.

Calendar.third\_iff Calendar.lean 34

Socotim ziua morții drept prima zi. O primă revenire în a treia zi înseamnă că persoana este încă moartă în a doua zi şi în viaţă în a treia zi.

Calendar.date Calendar.lean 48

Dacă persoana este moartă în fiecare zi anterioară în interval și un nou răspuns care necesită verificarea persoanei respective la termenul limită, putem identifica prima zi de revenire la viață.

Calendar.inclusive Calendar.lean 56

Combină moartea, absența continuă a vieții în a doua zi, un nou răspuns în a treia zi și regula care necesită un răspuns personal într-o singură rețea. Primim o primă întoarcere în a treia zi şi un timp de viaţă după moarte.

## 66

**Cât de precis un răspuns proaspăt fixează ziua?**

Păstrează răspunsurile fixe şi schimbă doar calendarul vieţii. Găseşte înregistrările care trebuie să spună "în viaţă" şi cele care pot rămâne goale.

Calendar.dies Calendar.lean 73

Indiferent de data de întoarcere după prima zi pe care o alegem pentru acest calendar, prima zi corespunde definiţiei de a fi mort.

Calendar.when Calendar.lean 76

Pe un calendar în care viața se reia și continuă de la o anumită zi, care este într-adevăr prima zi înapoi la viață.

Calendar.test\_at Calendar.lean 84

Dacă persoana se întoarce până la momentul trimiterii şi trimite până la momentul primirii, moartea, discursul personal şi transmiterea pot satisface toate condiţiile în acest tip de experiment.

Calendar.any\_time Calendar.lean 91

Păstraţi noul răspuns şi toate datele de trimitere fixe. Prima revenire la viață poate avea loc în orice zi de la prima zi până la și inclusiv ziua răspunsului.

Calendar.fixed\_data Calendar.lean 98

Același răspuns în ziua a treia se potrivește atât unei întoarceri în ziua a doua, cât și unei prime întoarceri în a treia zi.

Calendar.actual\_third Calendar.lean 106

Un exemplu concret are moarte în prima zi, nici o viață în a doua zi, un nou răspuns în a treia zi și o primă întoarcere în acea zi. Aceste condiţii pot rezista împreună.

Coverage.sound Coverage.lean 26

O persoană poate vorbi doar în timp ce este în viață necesită exact ca fiecare moment al discursului personal să fie numărat printre momentele vieții.

Coverage.range Coverage.lean 31

Având în vedere timpurile cunoscute ca fiind în viață și gama de viață posibilă, calendarele permise se află exact între aceste limite și includ fiecare zi de vorbire personală.

Coverage.extremes Coverage.lean 38

Ori de câte ori condițiile au o soluție, atât cele mai mici cât și cele mai mari seturi posibile de zile în viață dau calendarele valabile.

Coverage.complete Coverage.lean 47

Oricât de multe date am numi, pentru a verifica dacă statele necesare se mențin pe fiecare calendar permis, trebuie doar să verificăm cele două calendare extreme.

## 67

**Cât de departe putem extinde recordul de activitate?**

Comparați întrebarea despre fiecare interval cu întrebarea de multe ori sau chiar infinit de multe ori.

Coverage.forced Coverage.lean 57

Fără alte legi despre viață, o zi este garantată a fi o zi de viață exact atunci când înregistrarea existentă sau discursul personal confirmat o cere.

Coverage.excluded Coverage.lean 61

Când constrângerile se potrivesc, persoana trebuie să fie moartă într-o anumită zi exact când intervalul permis de viață o exclude.

Coverage.after\_iff Coverage.lean 65

Pentru a garanta viața cel puțin o dată după o anumită zi, o înregistrare sau discurs personal trebuie să forțeze cel puțin o zi ulterioară să fie o zi de viață.

Coverage.finite\_limit Coverage.lean 74

Dacă garanțiile independente și mesajele personale se opresc la o dată finită, putem adăuga întotdeauna o zi ulterioară fără viață. Continuarea vieţii pentru totdeauna rămâne nedovedită.

Sequence.earlier Sequence.lean 15

Atunci când înregistrările anterioare a două studii sunt de acord pe tot parcursul, putem muta cutoff mai devreme și diferența ulterioară în răspunsuri încă rămâne.

Sequence.forever Sequence.lean 21

Moartea, continuarea absenței vieții a doua zi, un rol personal necesar și răspunsuri cu adevărat noi în fiecare zi de la a treia zi încoace sunt suficiente pentru a stabili continuarea vieții zi de zi de la ziua a treia.

Sequence.past Sequence.lean 46

Un sistem care trimite un singur semnal la un moment dat în fiecare încercare poate funcționa în întregime pe baza informațiilor deja disponibile în fiecare moment.

Sequence.laws Sequence.lean 53

În cazul în care toate încercările au timpuri de semnal distincte, acest aranjament cu un singur semnal îndeplinește condițiile de rețea.

Sequence.base Sequence.lean 67

Chiar şi cu un singur semnal pe încercare, putem avea o sursă comună şi un post inevitabil care transmite toate informaţiile.

## 68

**Un flux continuu de răspunsuri şi o viaţă continuă.**

Testarea în fiecare zi de la a treia zi oferă cea mai puternică garanţie cu privire la timp. Pentru a identifica persoana, mai avem nevoie de două înregistrări de permisiune.

Sequence.voice Sequence.lean 74

Aceste încercări îndeplinesc regula discursului personal dacă și numai dacă fiecare vorbitor este în viață în fiecare moment în care acea persoană ar putea vorbi.

Sequence.ask Sequence.lean 84

Comparați un test cu un semnal anterior cu unul cu un semnal ulterior. Putem detecta o nouă diferență atunci când semnalul anterior se termină.

Sequence.repeated Sequence.lean 100

Aranjaţi încercările astfel încât un semnal să fie posibil în fiecare zi începând cu a treia zi. Apoi putem testa noi răspunsuri zi de zi.

Sequence.achieved Sequence.lean 106

Oferim un exemplu concret care îndeplinește toate condițiile de rețea cu moarte în prima zi, fără viață în a doua zi și un test pentru răspunsuri noi în fiecare zi de la a treia zi.

Sequence.intermittence Sequence.lean 120

Chiar și o infinitate de răspunsuri noi valabile în zilele trei, cinci, șapte și așa mai departe lasă loc pentru o zi fără viață între ele.

Identification.utterance Identification.lean 20

Când testele diferă doar cu un interval și înregistrările anterioare identice dau loc unor noi răspunsuri diferite, postul inevitabil trimite de fapt ceva în acel interval în cel puțin un test.

Identification. earlier\_source Identification.lean 38

În această rețea deterministă, verificarea faptului că înregistrările anterioare sunt de acord în întreaga rețea este echivalentă cu verificarea doar a înregistrărilor anterioare la sursa comună.

Identification.listed Identification.lean 46

În cazul în care numai persoanele enumerate pot trimite mesaje, persoana care se află la postul inevitabil în intervalul noului răspuns trebuie să figureze pe listă.

Identification.identify Identification.lean 54

Două intervale dau noi răspunsuri. Dacă aceeaşi persoană ocupă acelaşi post de-a lungul timpului şi un singur candidat este pe ambele liste de persoane eligibile, putem identifica acea persoană.

## 69

**Cum pot două teste să identifice B?**

După argumentul general pentru identificarea unei persoane, verificați trei candidați fixați unul câte unul. O listă ne spune cine este eligibil. Trebuie să stabilim cine a acţionat.

Identification.named\_date Identification.lean 63

Utilizați rețeaua și cele două răspunsuri pentru a identifica postul comun și persoana care îl deține. Adaugă moartea confirmată, nici o viaţă în a doua zi şi regula de vorbire personală pentru a stabili o primă întoarcere în a treia zi.

Identification. named\_series Identification.lean 81

De asemenea, se solicită efectuarea unui test pentru depistarea noilor răspunsuri la fiecare interval de timp începând cu ziua a treia. Apoi urmează viaţa continuă pentru aceeaşi persoană identificată de cele două liste.

Lists.overlap Lists.lean 38

Doar B poate fi pe listele de persoane eligibile în ambele intervale.

Lists.not\_single Lists.lean 41

Fiecare listă are două persoane eligibile distincte. Niciuna dintre liste nu identifică un candidat unic.

Lists.past Lists.lean 46

Experimentul cu trei persoane nu foloseşte niciodată informaţii care ajung mai târziu.

Lists.laws Lists.lean 56

Această schemă de cablare pentru trei persoane îndeplineşte toate condiţiile pentru transmisie.

Lists.pin Lists.lean 69

În acest dispozitiv, ori de câte ori un stâlp uman trimite un semnal, cablurile identifică stâlpul B și timpul alocat pentru acel test.

Lists.access Lists.lean 79

Fiecare ieșire personală din dispozitiv îndeplinește cerințele de eligibilitate în momentul în care are loc.

Lists.personal Lists.lean 84

Cu B la conducere, fiecare ieșire umană din dispozitiv are loc în timp ce persoana responsabilă este în viață.

Lists.before Lists.lean 89

În exemplul B era viu mai devreme, mort în prima zi și încă mort în a doua zi.

## 70

**Luarea la rând ca un contraexemplu la definiția anterioară a timpului**

Verificaţi mai întâi exemplul cu trei persoane, apoi comparaţi calendarul vieţii cu cartea anterioară. Comparația implică interpretările anterioare separat.

Lists.repeated Lists.lean 92

În fiecare interval de la a treia zi încoace putem găsi două procese cu istorii identice până în acel moment şi răspunsuri diferite după aceea.

Lists.realized Lists.lean 110

În exemplul pe care l-am construit, găsim un prim post unic inevitabil și identificăm B ca titularul său. Stabilim că B revine la viaţă în ziua a treia şi rămâne în viaţă în ziua a patra.

Lists.continued Lists.lean 116

Același experiment cu trei persoane îndeplinește, de asemenea, condițiile pentru continuarea testului în fiecare zi. Aceasta stabileşte continuarea vieţii de la a treia zi încoace.

Lists.relay Lists.lean 124

A şi C, pe rând. O persoană autorizată, încă în viaţă, trimite fiecare mesaj, în timp ce B poate rămâne mort tot timpul.

Comparison.exact17 Comparison.lean 28

Conform lecturii adoptate în cartea anterioară, punctul 17 este echivalent cu o primă revenire la viaţă conform naturii umane în a treia zi.

Comparison.transport17 Comparison.lean 36

Odată ce vom potrivi persoana şi ziua decesului în mod explicit, punctul 17 din cartea anterioară şi prima revenire în ziua a treia din noul calendar se implică reciproc.

Comparison.pattern17 Comparison.lean 41

Cartea anterioară deja cere ca viaţa să continue. Odată ce punctul 17 se menţine, care stabileşte starea de fiecare zi după moarte.

Comparison.projection Comparison.lean 56

Compară doar calendarul vieţii cu ziua morţii. Orice calendar care se potrivește cu punctul 17 poate, de asemenea, să se potrivească cu un exemplu din cartea anterioară în care se potrivesc toate cele 31 de elemente. Acest rezultat se referă doar la acea coloană.

Comparison.instantiates Comparison.lean 68

Exemplul cu viață continuă de la a treia zi se potrivește cu coloana de timp a unui model din cartea anterioară care îndeplinește toate cele 31 de elemente.

## 71

**Comparare cu rubrica 17 din volumul anterior**

Verifică doar calendarul vieţii din ziua morţii. Încă mai trebuie să furnizam separat celelalte condiţii ale cărţii anterioare.

Comparison.never Comparison.lean 73

Calendarul fără întoarcere la viaţă nu se potriveşte cu punctul 17 din cartea anterioară.

Comparison.old\_independent Comparison.lean 77

Același mesaj înregistrat și persoană se pot potrivi în două calendare. Unul se potrivește cu coloana de timp a exemplului anterior complet. Celalalt esueaza chiar si la punctul 17.

Comparison. fresh\_independent Comparison.lean 87

Chiar şi atunci când un nou răspuns şi o revenire reală la viaţă după moarte sunt stabilite, prima dată poate varia. Un calendar îndeplineşte condiţiile timpului anterior, iar altul nu le îndeplineşte.

Comparison.alternative Comparison.lean 102

Odată ce vom potrivi persoana şi timpul, confirmaţi absenţa vieţii în a doua zi şi un nou răspuns personal în a treia zi. Urmează punctul 17 în lectură anterioară.

Comparison.nonvacuous Comparison.lean 111

Un set valabil de date într-adevăr îndeplinește aceste cerințe suplimentare împreună. Concluzia este valabilă fără nicio contradicție între condiții.

Comparison.complete\_time Comparison.lean 121

Cu răspunsuri noi în fiecare zi și celelalte cerințe în vigoare, calendarul se potrivește unui model complet mai vechi. Exemplul precedent furnizează în continuare celelalte coloane.

Comparison.gaps\_matter Comparison.lean 132

Chiar și cu un prim răspuns în a treia zi, calendarul cu intervale între zilele de răspuns alternativă nu îndeplinește cerința anterioară de continuitate. Nu se potriveşte cu lectura completă a punctului 17.

Comparison.read\_day Comparison.lean 143

Alegeţi orice dată de începere şi persoană. Cu o potrivire autentică între calendarele, putem verifica afirmația despre prima întoarcere peste ele.

## 72

**Înapoi la presupunerea că ceva există**

În orice domeniu nonempty putem umple două calendare opuse ale vieții dacă celelalte condiții matematice lasă calendarul liber.

Comparison.named\_route Comparison.lean 150

Lăsăm deschis care rol este decisiv. Din reţea, din cele două liste de calificări şi din noul răspuns, ştim cine îşi asumă sarcina şi că prima recuperare are loc în a treia zi. Identificarea acestei persoane cu persoana din volumul precedent necesită un argument separat.

Comparison.three\_people Comparison.lean 161

Exemplul cu trei persoane dă un calendar compatibil cu punctul 17 din volumul precedent. Datele se aliniază. Încă trebuie să stabilim că persoana din experiment este Isus cel istoric.

Comparison.no\_name\_rescues Comparison.lean 171

Într-un exemplu în care nimeni nu mai trăieşte după moarte, nici măcar alegerea liberă a numelor şi a datelor după aceea nu ne poate da o potrivire cu punctul 17.

Comparison.necessary\_part Comparison.lean 186

Dacă calendarul vieţii şi morţii unei persoane se potriveşte cu un model complet din volumul anterior, se potriveşte şi cu punctul 17 din acel model.

Comparison.arbitrary\_name Comparison.lean 197

Alege orice candidat. Putem face două calendare de acord prin ziua a doua. După aceea, una se potrivește cu coloana de timp a exemplului complet anterior, iar cealaltă omite punctul 17 pentru toată lumea.

Comparison.free\_background Comparison.lean 216

Orice fundal suplimentar cu un exemplu negolit care lasă calendarul vieții liber încă permite aceste două completări opuse.

Comparison. from\_bare\_existence Comparison.lean 224

Un domeniu negolit nu garantează că cineva moare și se întoarce, așa cum prevede punctul 17, și nici nu exclude un calendar care se potrivește exemplului anterior.

Pagini · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Structura lăuntrică a existenței](book-3-1.md#1)

[Ghid de lectură](README.md) · [Citim împreună (5)](lessons.md) · [Pasaje din Biblie (66)](scripture.md) · [Întrebări biblice (265)](questions.md) · [Premise (144)](premises.md) · [Concluzii (49)](claims.md)
