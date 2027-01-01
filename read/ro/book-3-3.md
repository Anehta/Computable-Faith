# Credo · 3 · Structura lăuntrică a existenței · 81–92

[Ghid de lectură](README.md) · [Citim împreună (5)](lessons.md) · [Pasaje din Biblie (66)](scripture.md) · [Întrebări biblice (265)](questions.md) · [Premise (144)](premises.md) · [Concluzii (49)](claims.md)

română · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Index de limbă](../../LANGUAGES.md)

> Textul include traduceri automate și poate conține greșeli. Înainte de a împărtăși textul sau de a-l folosi la studiu, compară-l cu originalul. Marcajul EN indică fragmentele în engleză.

Această ediție păstrează numerotarea paginilor din original. Pentru diagrame, formule și experimente, consultă originalul.

Pagini · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Excluderea eșantioanelor imposibile**

S-ar putea să fie imposibil de îndeplinit premise suficient de puternice. De asemenea, verificăm dacă cel puțin o mașină poate produce aceste date.

Evidence.sample\_of\_pattern Evidence.lean 11

Ia orice calendar complet care rămâne "da" pentru totdeauna după recuperare. Fiecare parte finită îndeplinește de la început cerințele de observație corespunzătoare.

Evidence.possible Evidence.lean 14

Pentru k pozitiv și m, cea mai mică limită care permite eșantionarea este k plus cea mai mică dintre m și 2.

Evidence.useful Evidence.lean 28

Pentru ca eșantionarea să fie posibilă și pentru a garanta recuperarea permanentă, limitarea trebuie să fie de cel puțin k plus 2 și strict mai mică de k plus m.

Evidence.least\_days Evidence.lean 33

Să presupunem că limita superioară n este cel puțin k plus 2. Cea mai scurtă serie de răspunsuri da care oferă o garanție este exact n minus k plus 1 zile.

Evidence.every\_cut Evidence.lean 48

Oricât de multe răspunsuri "da" consecutive vedem, atâta timp cât sunt permise stările k plus m, avem încă un contraexemplu al garanției.

Evidence.four Evidence.lean 53

Cu patru state, atât cele de două zile, cât şi cele de trei zile sunt posibile. Doar cea mai lungă garantează permanenţa.

## 82

**Un ceas întreg pe care îl putem rula înapoi**

Ceasul adaugă câte unul la fiecare pas. Fixează zero și păstrează atât pasul, cât și punctul de plecare. Rămâne doar funcția de identitate. Încă putem schimba testul pentru citirea ceasului.

Shift.reversible Shift.lean 16

Adăugarea unuia la fiecare pas pe linia întregului nu fuzionează niciodată stările și fiecare poziție are un predecesor.

Shift.forwards Shift.lean 19

Începe de la zero pe linia de numere întregi şi adaugă câte una în fiecare zi. Numărul zilei se potrivește apoi cu întregul număr atins.

Shift.unbounded Shift.lean 26

Ceasul întreg vizitează o stare proaspătă pentru totdeauna. Nici o limită finită nu acoperă stările sale realizabile.

Shift.commutant Shift.lean 32

Fiecare funcție de la ceasul întreg la ea însăși care își păstrează pasul mută întreaga linie cu o distanță fixă.

Shift.rigid Shift.lean 55

Dacă păstrăm zero fix, chiar şi deplasarea trebuie să fie zero. Fiecare punct rămâne unde este.

Shift.without\_origin Shift.lean 60

Fără un punct de plecare desemnat, o proprietate neschimbată sub fiecare redenumire care păstrează pașii oferă același răspuns în orice două puncte.

Shift.template Shift.lean 70

Un ceas întreg și un test fix pot produce o întrerupere de orice lungime aleasă, urmată de un da permanent.

Shift.alternative Shift.lean 77

Un alt test este de acord de-a lungul trecutului infinit până în ultima zi de întrerupere și apoi nu spune niciodată da din nou.

Shift.any\_horizon Shift.lean 91

Alege orice ultimă zi de observare. Putem schimba întotdeauna la un test care este de acord prin acea zi și merge întuneric imediat după aceea.

Shift.unforced Shift.lean 103

Fixează ceasul întreg şi punctul de plecare. Schimbând doar testul poate produce orice calendar de la zero în sus.

## 83

**Informații ascunse la început**

Se utilizează același pas reversibil și aceeași încercare fixă. De data asta, starea iniţială conţine un comutator pe care citirile anterioare încă nu l-au dezvăluit.

Hidden.orbit Hidden.lean 18

Într-o stare care include un comutator, un pas schimbă doar timpul. Comutatorul rămâne pus.

Hidden.reversible Hidden.lean 20

Chiar şi cu întrerupătorul inclus în starea completă, încă putem urmări fiecare pas înapoi.

Hidden.state\_at Hidden.lean 25

Începe cu întrerupătorul într-o singură poziţie. După un anumit număr de zile ajungem la data corespunzătoare cu comutatorul neschimbat.

Hidden.twin Hidden.lean 33

Ambele setări de comutare sunt în concordanță de-a lungul trecutului până în ultima zi de întrerupere. După aceea, unul spune un "da" permanent, iar celălalt nu mai spune niciodată "da".

Hidden.both\_gaps Hidden.lean 50

Ambele puncte de plecare se potrivesc într-adevăr cu da-ul inițial și cu întreruperea ulterioară. Premisele sunt consecvente.

Hidden.two\_outcomes Hidden.lean 54

Sub aceeași regulă și test, un punct de plecare în cele din urmă dă da pentru totdeauna, în timp ce celălalt nu dă niciodată un alt da.

Hidden.same\_full\_state Hidden.lean 61

Dacă stările complete de două ori se potrivesc cu adevărat, citirile după un număr egal de pași suplimentari se potrivesc, de asemenea.

Hidden.externally\_distinct Hidden.lean 67

Nicio traducere nu poate păstra atât pasul zilnic, cât și lectura, luând primul punct de plecare la al doilea.

## 84

**O limită inferioară pe cele două căi combinate**

Un calendar recuperează permanent la timp. Un altul este de acord prin cutoff dar mai târziu nu reușește să se potrivească. Se numără împreună toate stările distincte vizitate de cele două căi.

Diverge.mismatch Diverge.lean 16

Dacă două înregistrări pe o mașină încep la fel, un slot întunecat anterior nu își poate împărtăși starea cu un slot observat mai târziu pe cealaltă cale. Pentru slotul iniţial, verifică şi următoarea citire.

Diverge.bad\_segment Diverge.lean 34

Pe calea care va eşua mai târziu, fiecare stare de la zero până la dar excluzând ultimul "da" cunoscut trebuie să fie distinctă.

Diverge.aligned Diverge.lean 41

Dacă căile se întâlnesc în momente de potrivire sau dacă calea care nu reușește se unește prea curând cu partea permanentă a celeilalte căi, ele nu pot diverge așa cum este necesar.

Diverge.apart Diverge.lean 53

Niciuna dintre primele stări k plus 2 de pe calea recuperării permanente nu poate fi împărtășită cu primele stări k + m de pe cealaltă cale.

Diverge.cost Diverge.lean 63

Adăugăm cele două seturi de stări separate. O mașină trebuie să aibă loc pentru cel puțin de două ori k plus m plus 2 stări.

## 85

**Poate aceeaşi maşină să găzduiască două viitoruri?**

Aceeaşi linie cu un punct final, două puncte de plecare şi un set de citiri. Să fi văzut măcar un semn de recuperare contează aici.

Common.offset Common.lean 17

Fie ca doi indicatori să urmeze aceeaşi linie dreaptă. Pointerul principal începe la slotul k plus m și se oprește la ultimul slot.

Common.persistent Common.lean 27

De la punctul de plecare principal obținem exact k sloturi întunecate urmate de lumină permanentă.

Common.early Common.lean 36

De la punctul de plecare din urmă, citirile se pot potrivi cu primul traseu de-a lungul eșantionului, cu condiția să observăm deja o anumită recuperare.

Common.extinguished Common.lean 45

Un slot după ultima observație, indicatorul de urmărire dă din nou nu.

Common.witness Common.lean 53

Sub aceeași regulă și interpretări, aceste două puncte de plecare dau într-adevăr dezacordul necesar.

Common.budget Common.lean 62

O linie cu de două ori k plus m plus 2 stări are loc pentru ambele căi.

Common.sharp Common.lean 72

Odată ce am observat recuperarea, o mașină comună poate produce acest dezacord exact atunci când are cel puțin de două ori k plus m plus 2 stări.

Common.against\_known Common.lean 78

Să presupunem că știm că un punct de plecare dă o recuperare permanentă și numărul total de state scade sub pragul de dezacord. Un alt punct de plecare care corespunde eșantionului trebuie să corespundă și întregului calendar.

Common.seven\_or\_eight Common.lean 85

După două zile de nu urmate de două zile observate de da, șapte state împărțite nu pot găzdui ambele viitoare. Opt poate.

## 86

**Când încă nu am văzut o singură recuperare**

Tratăm m egal cu zero separat. Construcţia de pe pagina anterioară are nevoie de un m pozitiv.

Before.disjoint Before.lean 9

Înainte de a vedea orice recuperare, primele două sloturi ale celeilalte căi, de asemenea, nu pot împărtăși primele k plus 2 stări necesare pentru calea permanentă.

Before.cost Before.lean 32

Numără ambele puncte de plecare împreună. Această ambiguitate necesită cel puțin k plus 4 stări complete.

Before.on\_time Before.lean 62

În exemplul suplimentar, începând de la zero ne duce la punctul final la timp și ne lasă acolo.

Before.waits Before.lean 72

Al doilea indicator începe la slotul k plus 2 și se mută mai întâi la un slot special de așteptare.

Before.range Before.lean 77

Dacă nu este eliberat niciodată, al doilea indicator rămâne în slotul de așteptare de la primul pas încoace.

Before.later Before.lean 87

Dacă este eliberat, al doilea indicator se alătură traseului inițial până la punctul final cu un pas mai târziu.

Before.different Before.lean 98

Cele două setări pentru eliberare dau al doilea indicator fie nu mai da răspunsuri sau o întoarcere o zi mai târziu decât planificat.

Before.witness Before.lean 110

Ambele exemple de dezacord, o zi întârziere și nici o întoarcere la toate, utilizați doar k plus 4 stări.

Before.zero\_boundary Before.lean 139

Înainte de a vedea orice recuperare, limita inferioară exactă pentru un model cu dezacord este k plus 4.

Before.all\_lengths Before.lean 147

Înainte de primul nou da, limita inferioară este k plus 4. După ce vedem un nou da devine de două ori k plus m plus 2.

## 87

**Fiecare citire de acum încolo**

O maşină are un punct de plecare, un pas şi un test pentru a o citi. Două stări sunt distincte dacă dau citiri diferite într-o zi viitoare.

Observer.suffix Observer.lean 27

Începeți din nou înregistrarea la starea atinsă după n pași. Citim partea originală a înregistrării de la locul n în sus.

Observer.shift Observer.lean 32

Fă un pas dintr-o anumită stare şi apoi începe să citeşti. Acest lucru scade exact prima intrare de la înregistrarea originală.

Observer.preserves Observer.lean 38

O traducere care păstrează pașii și citirile păstrează, de asemenea, toate citirile viitoare din fiecare stare.

Observer.agreement Observer.lean 44

Potriviţi şi punctele de plecare şi calendarele înainte şi după traducere vor fi la fel.

Observer.route Observer.lean 48

O traducere care păstrează începutul și pasul se potrivește cu statele complete pe care cele două părți le vizitează în fiecare zi.

Observer.one\_route Observer.lean 52

Dacă fiecare stare este accesibilă de la început, cel mult o traducere poate păstra punctul de plecare, pasul și citirile.

Observer.into\_reduced Observer.lean 58

Să presupunem că toate stările de pe ambele părți sunt accesibile și viitorul distinge stările de pe partea care primește. Documente identice oferă o traducere unică care acoperă întregul sistem.

## 88

**Cum putem elimina diferențele pe care nu le putem vedea?**

Înlocuieşte fiecare stare cu întreaga înregistrare viitoare începând de acolo. Înregistrările distincte oferă numărul minim de stări distincte de care avem nevoie, deși unele stări interne pot rămâne ascunse.

Minimal.reconstruction Minimal.lean 10

Două mașini cu toate stările redundante eliminate dau aceeași înregistrare exact atunci când există o potrivire unică a întregii lor structuri.

Minimal.path Minimal.lean 34

Luați restul părților unui calendar ca stări. După n pași avem partea care începe la slotul n.

Minimal.actual Minimal.lean 44

O maşină construită din părţile rămase citeşte zi de zi calendarul original.

Minimal.reduced Minimal.lean 50

Fiecare dintre aceste părți este accesibil, și orice două părți distincte dau citiri diferite la un moment dat.

Minimal.compress Minimal.lean 62

Dacă fiecare stare din mașina originală este accesibilă, există o modalitate unică de a o cartografia pe mașină, păstrând doar continuări distincte.

Minimal.tails Minimal.lean 67

Mașina redusă are cel mult n stări exact atunci când două dintre primele n plus 1 continuări sunt de acord.

Minimal.lower Minimal.lean 74

Fiecare limită superioară a stărilor accesibile ale unei mașini care produce același calendar trebuie să acopere numărul de stări al mașinii reduse.

Minimal.exact\_memory Minimal.lean 79

Putem produce calendarul cu cel mult n stări? Trebuie doar să verificăm dacă mașina standard construită din continuările posibile se încadrează în această limită.

Minimal.price Minimal.lean 86

Pentru recuperarea permanentă după k sloturi întunecate consecutive cu k pozitiv, mașina redusă are nevoie de exact k plus 2 stări.

Minimal.invisible Minimal.lean 95

Același calendar poate veni dintr-o serie finită de pași sau dintr-un ceas întreg care vizitează noi poziții pentru totdeauna.

## 89

**Ce indiciu de identitate ne poate da calendarul?**

Prima poziție a fost deja identificată în mod independent. În căutarea celui de-al doilea, distinge testarea doar un eșantion finit de cunoașterea în prealabil că cineva se potrivește întregului calendar.

Identify.source Identify.lean 14

Dacă potrivirea cunoscută pentru prima persoană trebuie să rămână fixă, sursa unei a doua poziții distincte trebuie să fie o altă persoană calificată.

Identify.one\_match Identify.lean 19

Cu trei de fiecare parte şi primul deja identificat, întregul meci este unic exact atunci când doar unul dintre celelalte două se califică.

Identify.detect Identify.lean 48

Atunci când fiecare cale utilizează mai puține stări decât pragul de observație, un candidat care trece prin eșantion este echivalent cu o potrivire unică care se potrivește întregului calendar.

Identify.known\_source Identify.lean 56

Să presupunem că știm deja exact o persoană se potrivește întregul calendar și cele două împreună au prea puține state pentru a ascunde un dezacord. Atunci doar acea persoană poate trece proba.

Identify.zero\_known Identify.lean 63

Dacă trebuie să vedem încă recuperarea, dar încă știm exact o persoană care se potrivește, un număr combinat sub k plus 4 stări ne permite, de asemenea, să identificăm acea persoană din eșantion.

Recognition.fits Recognition.lean 16

Dați celor doi candidați punctele de plecare în același sistem. Acum putem folosi limitarea combinată pentru două căi în exemplul cu trei persoane.

Recognition.distinguishes Recognition.lean 25

Într-o pereche de căi care diverg, exact o persoană se potrivește întregului calendar, dar eșantionul finit nu poate identifica acea persoană în mod unic.

Recognition.sharp Recognition.lean 39

Dacă știm exact că o persoană se potrivește înregistrării complete, starea precisă care garantează identificarea prin observații finite depinde de faptul dacă am văzut deja prima recuperare.

Recognition.demo\_small Recognition.lean 58

În demonstrație, calea de la punctul de plecare al oricărei persoane vizitează cel mult patru stări complete.

Recognition.demo\_sample Recognition.lean 68

Doar una din celelalte două persoane din demonstrație spune nu în primele două zile și da de la a treia până la a cincea zi.

Recognition. demo\_identifies Recognition.lean 75

În acel exemplu, având în vedere prima persoană și o a doua poziție distinctă, eșantionul finit determină un tabel unic valabil de potriviri.

## 90

**Operaţiunea iniţială din volumul precedent şi postul 8**

Comparațiile de mai jos importă separat primele două cărți. Aici comparăm operația cu o singură valoare din această carte cu sistemul de generare anterior și întrebăm dacă operația singură poate rezolva trei nume.

Calibration.number Comparison.lean 14

Cele două cărţi exprimă "exact trei persoane" diferit. Verificarea fiecărei părți arată că expresiile sunt echivalente.

Calibration.generation Comparison.lean 23

Condițiile de reflecție și de generare din cartea anterioară sunt suficiente pentru a face ca operația sa de împerechere să îndeplinească cerințele acestei cărți pentru schimburi și redenumiri arbitrare.

Calibration.all\_choices Comparison.lean 37

Ia operaţia din această carte şi alege orice două persoane distincte ca punct de plecare şi omologul său. Putem completa un sistem care să îndeplinească condiţiile generaţiei anterioare.

Calibration.forget\_origin Comparison.lean 50

Cu mai mult de o persoană, lăsaţi deoparte punctul de plecare şi reflecţia anterioară. Condiţiile operaţiunii rămase sunt exact cele două reguli ale noastre.

Calibration.built\_in Comparison.lean 60

Interpretarea anterioară include, prin definiție, condițiile de generare. Operaţiunea pe care o efectuează îndeplineşte automat noile reguli.

Calibration.eight Comparison.lean 63

Punctul 8 din cartea anterioară spune că Tatăl, Isus şi Duhul Sfânt sunt distincţi şi împreună reprezintă toate cele trei persoane în discuţie.

Calibration.named\_points Comparison.lean 67

Sub rolurile date la punctul 8, aplicând operaţiunea iniţială Tatălui şi lui Isus, se obţine persoana rămasă.

Calibration.every\_eighth Comparison.lean 76

Odată ce specificăm care două persoane din noul model se potrivesc cu Tatăl și cu Isus, a treia potrivire și întreaga masă sunt unice.

Calibration.no\_second Comparison.lean 82

Identifică doar tatăl şi două potriviri păstrează întreaga operaţiune. Unul dintre ele identifică o anumită persoană cu Isus, iar celălalt nu.

## 91

**Citirile zilnice din punctul 17**

Compară doar coloana care înregistrează viaţa umană din ziua morţii cu modelul mai vechi. Interpretarea ei deja cere ca viaţa să continue după recuperare.

Calibration.Days.clock Comparison.lean 100

Socotim ziua morții drept prima zi. Adăugaţi un "da" iniţial la vechea înregistrare cu "da" începând cu a treia zi pentru a obţine noul model.

Calibration. Days.projection Comparison.lean 115

În coloana consecventă atât cu articolul 17 din volumul precedent, cât și cu modelul tuturor celor 31 de articole, adăugarea da-ului inițial dă o serie neîntreruptă de răspunsuri da începând tocmai cu a treia zi.

Calibration. Days.admissible Comparison.lean 121

Unele teste fixe pot potrivi o coloană de calendar a modelului anterior împreună cu ziua zero exact atunci când starea completă a zilei a doua nu se repetă niciodată.

Calibration.Days.same\_law Comparison.lean 128

Cu condiția ca cele două zile inițiale de zero să fie posibile, regula fixă nu poate totuși obliga fiecare încercare permisă să se încadreze în calendarul punctului 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Dacă un pas nu fuzionează niciodată statele și obținem calendarul inclusiv ziua zero și punctul 17, nici o limită superioară finită nu poate acoperi statele.

Calibration. Days.hidden\_state Comparison.lean 139

În conformitate cu aceeași regulă și cu același test, două setări ale comutatorului dau înregistrări identice mai vechi. Unul se potriveşte cu calendarul unui model care îndeplineşte toate cele 31 de elemente. Cealaltă nu are nici măcar calendarul punctului 17.

Calibration.Days.enough Comparison.lean 148

Cu cel mult patru stări, trecerea eșantionului până în ziua a cincea ne dă un model al tuturor celor 31 de elemente care se potrivesc cu această coloană.

Calibration. Days.insufficient Comparison.lean 152

Diagrama cu patru poziții cu lumina aprinsă în zilele trei și patru nu poate să se potrivească întregului calendar al punctului anterior 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Fără limitare a stărilor, orice serie finită de răspunsuri afirmative observate permite două continuări. Una se potriveşte cu coloana şi una nu se potriveşte.

## 92

**Compararea identității și calendarului împreună**

Încă comparăm doar o identitate şi o coloană de calendar. Modelul anterior îndeplinește toate cele 31 de elemente. Alte date care corespund acestor două caracteristici necesită încă motive independente pentru toate cele 31.

Calibration.Joint.dated Comparison.lean 182

Pentru un anumit model anterior care îndeplinește deja punctul 17, modelul de calendar al acestei cărți este echivalent cu un da în ziua zero și un acord zi de zi de la moarte încoace.

Calibration. Joint.coordinate Comparison.lean 188

Odată ce am stabilit condițiile anterioare ale calendarului, compararea atât a primei persoane, cât și a citirilor zilnice este echivalentă cu condiția noului proiect pentru potrivirea a două poziții.

Calibration. Joint.identification Comparison.lean 195

Dacă modelul anterior îndeplinește toate cele 31 de elemente și fiecare cale vizitează cel mult patru stări, un candidat unic care trece prin eșantion oferă exact un mod de a se potrivi identității folosind acea coloană.

Calibration. Joint.actual\_example Comparison.lean 201

Printre modelele anterioare pe care le-am compilat, unul are o potrivire unică cu demonstrația noastră la prima persoană și o coloană de calendar.

Calibration. Joint.same\_record Comparison.lean 210

Schimbă întrerupătorul ascuns al candidatului ales. Înregistrările tuturor rămân la fel în a doua zi.

Calibration.Joint.detected Comparison.lean 222

Cu una din trei persoane deja potrivite cu prima, pornirea întrerupătorului altei persoane poate da o potrivire unică cu aceste două informații din modelul anterior.

Calibration.Joint.nobody Comparison.lean 236

Cu comutatorul oprit, calendarul de la moarte încoace nu mai include punctul 17 din cartea anterioară pentru fiecare persoană pe care am putea-o alege.

Calibration. Joint.all\_structure Comparison.lean 241

Păstraţi operaţiunea cu trei persoane, prima persoană, regula, testul şi primele două zile fixe. O diferenţă în a treia zi poate lăsa o parte cu o potrivire unică, iar cealaltă cu niciuna.

Pagini · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Câteva premise și învățătura creștină](book-4-1.md#1)

[Ghid de lectură](README.md) · [Citim împreună (5)](lessons.md) · [Pasaje din Biblie (66)](scripture.md) · [Întrebări biblice (265)](questions.md) · [Premise (144)](premises.md) · [Concluzii (49)](claims.md)
