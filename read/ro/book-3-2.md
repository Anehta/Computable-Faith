# Credo · 3 · Structura lăuntrică a existenței · 41–80

[Ghid de lectură](README.md) · [Citim împreună (5)](lessons.md) · [Pasaje din Biblie (66)](scripture.md) · [Întrebări biblice (265)](questions.md) · [Premise (144)](premises.md) · [Concluzii (49)](claims.md)

română · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Index de limbă](../../LANGUAGES.md)

> Textul include traduceri automate și poate conține greșeli. Înainte de a împărtăși textul sau de a-l folosi la studiu, compară-l cu originalul. Marcajul EN indică fragmentele în engleză.

Această ediție păstrează numerotarea paginilor din original. Pentru diagrame, formule și experimente, consultă originalul.

Pagini · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Cât de mică poate fi o singură mașină?**

Acum întrebarea este mai strictă decât în exemplul cu cadranul. Ambele viitoare trebuie să folosească o mașină cu aceleași pași, lumină și tabel de state. Numai punctul de plecare poate fi diferit.

Chemați calea cu lumină permanentă după k sloturi întunecate A. După aceeași întrerupere, B rămâne, de asemenea, aprinsă pentru m sloturi, dar se întunecă mai târziu. Atât k cât și m sunt pozitive. Numără statele distincte pe care cele două căi le vizitează împreună.

Aici avem două răspunsuri "nu" urmate de două răspunsuri "da". A are nevoie de cel puţin patru state. B are nevoie de încă patru sloturi pe care nu le poate împărtăşi cu A. Culorile potrivite arată doar că datele zilei sunt la fel.

**De ce pot împărți atât de puține sloturi?**

A are k plus 2 stări diferite de la slotul zero până la prima întoarcere a luminii. B are nevoie de k plus m mai mult de la slotul zero prin slot înainte de ultima lumină observată. Nici măcar starea iniţială nu se poate repeta mai devreme. În caz contrar, slotul întunecat după start ar cădea în interiorul întinderii luminate.

Nici cele două seturi nu se pot suprapune. Diferite locuri întunecate sunt la distanţe diferite de prima lumină. Lumina de deschidere este urmată de întuneric, în timp ce lumina permanentă nu este niciodată. Dacă cele două căi se întâlnesc în același timp, viitorul lor ar fi în concordanță pentru totdeauna și B nu ar putea merge întunecat din nou.

Adăugăm cele două seturi de sloturi pe care nu le putem reutiliza. Acest lucru oferă numărul minim de stări pentru ca o mașină să se potrivească ambelor căi.

<code dir="ltr">Limită inferioară = (k + 2) + (k + m) = 2k + m + 2</code>

Cu k şi m amândoi 2 obţinem 8. Rezultatul anterior de 4 a fost pentru o singură cale. Aici numărăm ambele căi într-un singur sistem cu două posibile puncte de plecare.

## 42

**Încearcă o linie dreaptă de opt celule**

Opt state sunt de ajuns? Aranjează-le într-o linie de la stânga la dreapta. Mută-te un loc spre dreapta ori de câte ori este posibil şi stai la capătul cel mai îndepărtat odată ce ajungi acolo.

A începe la 4 şi B la 0. Citirea sub fiecare slot este fixă. A ajunge primul la capăt. B va traversa o altă întindere a întunericului.

| Ziua | Zero | Unul | Doi | Trei. | Patru | Cinci |
| --- | --- | --- | --- | --- | --- | --- |
| Poziția A | 4 | 5 | 6 | 7 | 7 | 7 |
| Poziția B | 0 | 1 | 2 | 3 | 4 | 5 |
| Lumina pentru A | Aprinsă | Stinsă | Stinsă | Aprinsă | Aprinsă | Aprinsă |
| Lumina pentru B | Aprinsă | Stinsă | Stinsă | Aprinsă | Aprinsă | Stinsă |

**În cazul în care cele două indicatori diferă**

A rămâne la sfârşit de la a treia zi. În ziua a patra, B ajunge la punctul de plecare al A, încă aprins. Un pas mai târziu, B ajunge la primul loc întunecat al lui A. B se va opri în cele din urmă la un slot luminat, dar că o zi întunecată deja contrazice niciodată întuneric din nou de la a treia zi.

După două răspunsuri "nu" şi două răspunsuri "da", răspunsul poate rămâne "da" pentru totdeauna? Pentru a permite două puncte de pornire pe o mașină să fie în dezacord, șapte state sunt insuficiente și opt sunt suficiente.

<code dir="ltr">Limitaţi cele două căi la 7 state şi dezacordul e imposibil. Permiteți 8 și putem scrie un tabel complet.</code>

## 43

**Cazul de frontieră pe care l-am greșit**

Ce se întâmplă dacă am seta numărul de zile luminoase observate la zero? Trebuie să facem mai mult decât să schimbăm formula. Aici e exact locul unde prima noastră linie dreaptă eşuează.

În ultimul model, B ajunge la punctul de pornire A în ultima zi de lumină observată. Dar dacă observaţiile noastre se opresc în a doua zi, nu am mai văzut lumină după această întrerupere. Luând B la punctul de pornire luminat A în acea zi ar da citirea greșită pentru ultimul slot întunecat.

**Adăugaţi două stări**

A încă trece prin patru stări, o lumină, două sloturi întunecate și o lumină permanentă. Daţi-i lui B un start aprins separat şi un slot întunecat de aşteptare. B intră în ea în prima zi şi poate rămâne acolo în a doua zi. Lasă B acolo pentru totdeauna şi lumina nu se va mai întoarce niciodată. Într-o altă versiune, B intră în primul slot întunecat al lui A în a doua zi și se recuperează o zi mai târziu decât A.

| Ultima observaţie | Citirile de iluminare observate după recuperare | Totalul minim care permite două continuări |
| --- | --- | --- |
| Ziua a doua | 0 | 6 state |
| A treia zi | 1 | 7 state |
| Ziua a patra | 2 | 8 state |

Până la observare a recuperării, B nu poate împărtăși primele două poziții cu setul minim de care are nevoie A. Două poziţii suplimentare sunt suficiente.

<code dir="ltr">Când m = 0, limita inferioară este k + 4. Se utilizează 2k + m + 2 numai atunci când m este mai mare de 0.</code>

Când k este egal cu 2, chiar şi formula greşită dă 6. Încearcă o întrerupere de trei zile şi vechea formulă dă 8 în timp ce noua construcţie are nevoie doar de 7. Un răspuns corect la un exemplu încă mai cere o dovadă.

## 44

**Ce putem reconstrui dintr-un jurnal complet?**

Imaginați-vă că avem într-adevăr înregistrarea de la prima zi, care se întinde infinit departe în viitor. Am putea identifica acum starea completă din spatele fiecărei zile?

Pentru fiecare zi tăiaţi acea zi şi întreaga înregistrare care urmează. Dacă două astfel de întinderi se potrivesc de la început până la sfârșit, nici un test bazat pe citirile viitoare ale acestei lumini nu poate distinge aceste două momente. Numără-le ca o stare observabilă.

Citeşte acelaşi calendar din poziţii diferite. Primele patru continuări distincte diferă unele de altele. După aceea vedem doar aceeaşi lumină neîntreruptă.

**Construiți o mașină din jurnal**

Tratează fiecare continuare distinctă ca pe o stare. Citiţi lumina de la prima intrare şi faceţi un pas scăzând acea intrare. Începe cu întregul jurnal. Maşina ne dă datele originale zi de zi. Fiecare stare poate fi atinsă și orice două stări distincte dau în cele din urmă citiri diferite.

Îndepărtează stările de neatins din ambele maşini şi combină stările pe care nu le putem deosebi. Aceeaşi înregistrare completă oferă o potrivire unică a tuturor stărilor lor.

<code dir="ltr">Calendarele complete identice ⇔ Cele două mașini reduse diferă doar printr-o redenumire</code>

Diferenţele interioare ascunse pot rămâne. Cea mai mică maşină cu lumina aprinsă din a treia zi are exact patru stări. Ceasul întreg oferă același calendar cu infinit de multe stări.

## 45

**Identificarea celei de-a doua persoane dintr-o înregistrare finită**

Aduceți cele două argumente împreună. Avem trei candidaţi. Informaţii independente au identificat deja primul. Poate o întindere de înregistrări lăsa doar un fel de a se potrivi cu celelalte două?

**Încercați un exemplu de lucru**

Să presupunem că fiecare persoană vizitează cel mult patru state complete. Al doilea rol necesită lumină la slotul zero, două sloturi întunecate la rând și lumină permanentă după aceea. Avem doar citirile limitate de mai jos.

| Candidat | Zero | Unul | Doi | Trei. | Patru | Cinci |
| --- | --- | --- | --- | --- | --- | --- |
| B | Aprinsă | Stinsă | Stinsă | Aprinsă | Aprinsă | Aprinsă |
| C | Aprinsă | Aprinsă | Aprinsă | Aprinsă | Aprinsă | Aprinsă |

B începe la zero pe un contor cu patru poziții. C începe în extrema dreaptă. Înregistrarea lui B îndeplinește pragul de la pagina 37. Exemplele și limita superioară implică deja că B va rămâne aprins, deci nu trebuie să presupunem acest lucru din timp. C eșuează în prima zi. B este, prin urmare, singurul candidat pentru a doua poziție.

Să presupunem că limita de stare a fiecărei căi este sub suma zilelor întunecate și zile luminoase pe care le-am văzut de atunci. Exact o singură persoană care trece testul finit este atunci echivalentă cu o potrivire completă a rolurilor și calendarelor.

<code dir="ltr">Prima persoană este cunoscută și a doua identificată în mod unic ⇒ A treia este determinată de asemenea</code>

**Păstrați o întrebare separată în vedere**

Dacă știm deja exact o persoană se potrivește întregului calendar, putem folosi limita pe două căi împreună pentru a întreba dacă o înregistrare finită identifică acea persoană. Nu putem folosi atunci acest argument pentru a stabili că oricine se potrivește. Exemplul de mai sus funcționează fără a presupune că cineva se potrivește.

Această etapă identifică un candidat care îndeplinește condițiile specificate. Încă mai avem nevoie de motive pentru care acest calendar descrie pe Hristos şi dovezi pentru o limitare a statelor în istoria reală.

## 46

**Comparație cu rubrica 8 din volumul anterior**

Doar acum vom deschide codul anterior. Numerele provin din cererile de studiu distinse în acest proiect. Aici comparăm doar structura de trei persoane din punctul 8. Crezul complet ar necesita mult mai mult.

Volumul precedent începe cu un punct, o reflecţie care te întoarce de unde ai pornit când este aplicată de două ori, şi o operaţie pe perechi. Fiecare membru trebuie sa fie accesibil din punctul de plecare prin aceste operatiuni. Aici am derivat un tabel independent, cerând ca ordinea să nu facă nicio diferență și ca redenumirea să funcționeze în mod consecvent.

**Cât de departe ne putem potrivi cele două puncte de plecare?**

Regulile de generare a structurii din volumul anterior implică faptul că operațiunea sa de cuplare îndeplinește cerințele noastre aici. Dimpotrivă, având în vedere tabelul din acest volum, alegeți oricare doi membri distincți ca punct de plecare și reflecția acestuia. Apoi putem finaliza această parte a structurii anterioare. Încă mai avem posibilitatea de a alege punctul de plecare.

| Ce implică punctul 8? | Ce poate face noua dovadă |
| --- | --- |
| Tatăl, Iisus şi Duhul Sfânt sunt distincţi şi împreună sunt cei trei | Acceptați elementul anterior și putem lua aceste trei ca un grup. Odată ce numim oricare două persoane din tabel, cel rămas este stabilit. |
| Trei persoane împărtăşesc o esenţă. | O înregistrare comună a aparenţelor nu poate explica esenţa. Trebuie să derivăm încă acest pas. |
| Nevoia şi perfecţiunea acestei esenţe | Acestea folosesc, de asemenea, lecturile anterioare ale necesității și perfecțiunii. Doar noua operaţiune le lasă deschise. |

Chiar dacă A se potriveşte cu Tatăl, B şi C pot face schimb de locuri, păstrând tot tabelul. Interpretarea rezultatului unei împerecheri ca fiind originea unei persoane adaugă un sens absent din tabel.

## 47

**Ce coloană comparăm pentru elementul 17?**

"Domnul a înviat în a treia zi" este o mărturisire cu un subiect, un eveniment şi un timp. Pentru o comparaţie precisă, ia doar o coloană din vechiul model, înregistrarea dacă aceeaşi persoană a fost în viaţă conform naturii sale umane.

**Ce a cerut deja modelul anterior?**

În relatarea anterioară persoana este moartă în ziua morţii. Dacă este în viaţă în orice zi ulterioară, persoana este în viaţă şi în ziua următoare. Aplicaţi această regulă în mod repetat pentru a ajunge la fiecare zi ulterioară. Această regulă de continuitate era deja în modelul anterior.

În acel punct de lectură 17 se plasează prima întoarcere la două sloturi după ziua decesului. Cartea II a verificat că datele din ziua morţii sunt... nu, nu, da, da...

| Timpul petrecut în noul proiect | Poziția corespunzătoare în proiectul anterior | Citire pentru a compara |
| --- | --- | --- |
| Slotul zero | Înregistrarea inițială înainte de ziua decesului | Noul proiect necesită şi un "da" iniţial. |
| Sloturile unu și doi | Ziua morţii şi a doua zi | Nu, nu! |
| De la slotul trei încolo | Două zile după ziua decesului și ulterior | Întotdeauna da |

Furnizați un da la slotul zero. Potrivirea unui calendar care îndeplinește punctul anterior 17 este apoi echivalentă cu modelul complet al acestei cărți de două zile de nu urmat de da pentru totdeauna.

<code dir="ltr">Modelul de calendar al acestei cărţi ⇔ Un &quot;da&quot; iniţial şi o potrivire zi de zi cu un calendar care satisface punctul anterior</code>

Modelul anterior are de asemenea un exemplu în care toate cele 31 de elemente sunt valabile. Şi coloana corespunzătoare se potriveşte slot cu slot. Comparația acoperă doar o coloană și nu ne oferă nici o derivare a celorlalte treizeci de elemente din acea coloană.

## 48

**Fixarea numarului de persoane, a identitatilor acestora si a calendarului impreuna**

Ce se întâmplă dacă am pus cât mai mult din structura anterioară împreună ca putem? Asta ar forţa în cele din urmă o concluzie? Daţi-i acestei abordări o şansă corectă acordându-i multe condiţii favorabile.

Luaţi orice grup care îndeplineşte cerinţele de împerechere. Specificați doi membri distincți A și B. Acum avem trei persoane. A se potriveşte cu prima persoană din vechiul model. Toată lumea urmează aceeași regulă reversibilă pentru timp și același test pentru viață. Fix toate citirile până în a doua zi.

**Lasă doar o diferenţă ascunsă**

Schimbă doar comutatorul inițial B între cele două cazuri. Diferenţa în schimbare apare prima dată în înregistrare în a treia zi.

În cazul în care citirile ulterioare ale lui B pot fi adevărate, există un model care îndeplinește toate cele 31 de elemente anterioare cu o potrivire unică pe prima identitate și pe coloana de calendar. Schimbă starea iniţială şi nimeni nu se va mai întoarce la viaţă. Oricum am redenumi oamenii, nici un calendar corespunzător nu se potriveşte cu punctul 17.

Chiar și cu aceeași operațiune de trei persoane, o identitate comună, o regulă fixă și test, și aceleași observații până acum, mai mult de un rezultat în ziua a treia rămâne posibil.

<code dir="ltr">O parte se potrivește cu un model mai vechi. Pe partea cealaltă nicio alegere de nume nu poate completa meciul.</code>

Aceste exemple contestă doar afirmația potrivit căreia premisele enumerate forțează concluzia. Dacă dovezile independente identifică diferența inițială sau exclud o continuare, trebuie să raționăm din nou cu aceste dovezi incluse.

## 49

**Îl exclude acest lucru pe Hristos?**

Dacă un argument nu poate stabili că ceva s-a întâmplat, același argument nu ne poate spune că nu s-a întâmplat niciodată.

**Întoarcerea la cel mai slab punct de plecare**

Tot ce acordăm la început este că ceva există. O lume cu un singur punct se califică. Chiar dacă adăugăm un pas zilnic, singura stare completă posibilă este aceeaşi în fiecare zi. Cu un test fix, această lume nu ne poate da nici măcar în viaţă mai întâi şi mort mai târziu.

Permite lumi cu multe obiecte și timp și avem cele două continuări pe pagina 48 din nou. Ambele au obiecte și îndeplinesc condiții mult mai puternice. Aceste contraexemple arată că existenţa a ceva în sine nu poate rezolva această coloană a calendarului istoric.

**Ce concluzii am exclus?**

| Pasul care a eșuat | De ce a eșuat |
| --- | --- |
| Ceva există, deci există un anumit Domn. | Ne lipsește un motiv distinctiv pentru a identifica o anumită persoană dintr-un obiect. |
| Ei împărtășesc aceleași proprietăți necesare, așa că există doar unul | Orice număr de oameni pot împărtăși același record. |
| Sunt trei, deci am identificat Tatăl, Fiul şi Duhul Sfânt | Nu am interpretat operaţiunea ca pe o esenţă şi nici nu am exclus un schimb de identităţi. |
| În viaţă de câteva zile, deci viu pentru totdeauna de acum înainte | Nu avem un motiv independent pentru a exclude o altă întrerupere mai târziu. |

Matematica poate lua în considerare dovezi suplimentare. Atunci când dovezile se referă la ceea ce a spus cineva, pe cine a văzut sau dacă înregistrările sunt independente, trebuie să spunem cum am obținut și verificat. Până atunci lăsăm deschise acele chestiuni.

## 50

**Cât de departe ne-au dus cele trei cărţi?**

Cea mai utilă schimbare aici a fost să facem trei întrebări separate pe care le putem testa. Este ceva posibil? Trebuie să ţină în toate cazurile? Am identificat o anumită persoană?

| Etapa | Ce am verificat | Cum se citește numărul |
| --- | --- | --- |
| Prima carte | Să împărtăşim apă, mărturie, argumente din Scriptură şi o lectură comună. Cele 31 de concluzii alese pot fi puse împreună într-un model mai vechi. | 1 421 de rezultate numite, care includ deja 265 de argumente din Scriptură. |
| Cartea II | Începeți din nou cu un domeniu nonempty. Ce putem stabili fără nume? Cum adăugăm timpul și identitatea separat? | 317 rezultate în proiectul independent și 20 de comparații între cărți. |
| Cartea III | Recuperarea obiectelor din toate operaţiunile matematice. Studiul care poate avea toate proprietățile, ceea ce necesită trei persoane, observații finite și cum să se potrivească identități. | 314 de rezultate în proiectul independent și 26 de comparații între cărți. |

**De ce să te împotriveşti să adaugi toate cifrele ca o măsură a realizărilor?**

Unele demonstrații verifică direcții opuse ale aceleiași afirmații. Unii dau contraexemple. Alții verifică doar un calcul al datelor. Refolosirea unei teoreme anterioare într-o nouă comparație nu ne oferă o a doua dovadă istorică independentă.

Dacă cerem o doctrină completă derivată doar din existența a cel puțin un lucru fără a presupune vreo doctrină creștină, numărul nou și numărul cumulat rămân amândoi zero.

<code dir="ltr">Cartea III explică 340 de rezultate individual. Doctrine complete derivate din existența a ceva singur · 0.</code>

Pentru a verifica o anumită modificare, deschideţi fişierul de progres al cercetării din dosarul principal. Numerele de la pagina 6 în sus urmează acelui registru. Rubricile 18 și 19 oferă un exemplu concret de defecțiune și de reparare a acesteia.

## 51

**Ce anume a verificat Lean 4?**

Pentru a păstra fişierele vechi de la împrumut sprijin pentru un nou argument, am compilat primul volum trei singur într-un director gol. Abia apoi am construit un mediu separat pentru primele două volume și am compilat fișierul care le-a comparat.

**Trei verificări cu diferite lucrări**

- Reluați dovezile. Kernelul Lean 4.14.0 a reluat 616 declarații sigure în proiectul autonom și 32 în comparația între cărți. Niciuna dintre părți nu a adăugat o axiomă logică. Declarațiile includ definiții și rezultate de susținere, astfel încât există mai multe dintre ele decât teoremele scrise de mână.

- Se testează dacă sunt detectate erori. Am furnizat 18 judecăţi greşite în mod deliberat, inclusiv o dată mutată cu un slot. Toate au fost respinse. Versiunile lor corectate au trecut toate.

- Calculează exemplele independent. Un alt program a enumerat tabelele mici una câte una. A urmărit stările până la prima repetiție înainte de a decide despre citirile ulterioare și a verificat, de asemenea, 900 de construcții de diferite lungimi.

| Ce am enumerat | Gama acoperită | Numărul |
| --- | --- | --- |
| Seturi negoale de situații posibile | Unul la patru obiecte, cu cineva în fiecare scenă | 32,902 |
| Tabelele în care schimbarea intrărilor păstrează rezultatul | Unul până la patru obiecte, enumerate mai întâi și apoi testate pentru redenumire | 1,049,314 |
| Combinații de etape, puncte de pornire și citiri | Una la cinci state, cu 3 413 de reguli pentru a face un pas | 517,066 |

Nu am adăugat nici o axiomă logică şi încă ne bazăm pe fundamentele logice ale lui Lean. Lista de verificare arată dependențele standard, cum ar fi extensionalitatea propozițională, alegerea clasică și tipurile de coțient. Trebuie să ne hotărâm singuri care calendar se potriveşte cu istoria reală.

În versiunea tipărită, fiecare pagină enumeră teoremele aferente la picioare. În cartea electronică, selectaţi un nume pentru explicarea sa. Cititorul offline oferă, de asemenea, condițiile originale, dovada și linia din fișierul sursă.

## 52

**Ce întrebare ar trebui să urmărim în continuare?**

Dacă acest lucru s-ar fi întâmplat cu adevărat, ce observație ar fi diferită de ceea ce am vedea dacă nu s-ar fi întâmplat niciodată? Această întrebare ne aduce mai aproape de ultimul pas decât să adăugăm mai multe proprietăți ideale la ipotezele noastre.

**Transformă trei lacune în întrebări pe care le putem rezolva cu dovezi.**

Cine este persoana? Odată ce știm primul, celelalte două pot încă schimb de locuri. Ce informaţie ar deveni falsă dacă ar face-o? Orice rămâne la fel nu poate identifica a doua persoană. Data viitoare am putea începe cu un tabel cu indicii de identitate verificabile independent.

Ce face pe cineva aceeaşi persoană? Două răspunsuri identice pot veni de la o persoană sau de la cineva care răspunde pentru ei. Corpul separat, memoria, identitatea şi mărturia pentru a vedea ce fel de continuitate am arătat. Cartea anterioară a dat un contraexemplu care implică un înlocuitor.

De ce viaţa nu va mai fi niciodată întreruptă? Această carte oferă o limită suficient de puternică a numărului de state. Dacă nu avem nici un motiv să credem că realitatea se întâlnește cu ea, căutați o altă lege care exclude o altă întrerupere. Apoi verifică dacă acea lege se repetă pur şi simplu "nu moare niciodată din nou".

**Ţine acelaşi standard şi data viitoare.**

De fiecare dată când încercăm o nouă condiţie, scrie de unde a venit. Atunci construiţi două cazuri cât mai asemănătoare. Dacă păstrează condiția și dau concluzii opuse, păstrează contraexemplul. Dacă o excludem, verificăm că cel puţin un caz rămâne posibil.

Să iei credinţa în serios începe cu a face acest pas corect. Ce urmează din premisele noastre? Unde trebuie să avem încredere într-un martor? Ce rămâne necunoscut?

<code dir="ltr">Această rundă se încheie cu condiții pe structură și dovezi. Identificarea persoanei reale are nevoie de motive independente.</code>

Pe pagina următoare începe un indice în limbaj simplu. Dacă ai venit pentru discuţie, poţi închide cartea aici.

## 53

**Ce ne spune fiecare dovadă?**

Fiecare teoremă are o explicație de o propoziție în chineză. Pentru a verifica unul, uita-te aici sub subiectul său. Alegerea numelui în limba engleză din partea de jos a paginii vă duce direct la explicaţia acestuia.

- [Lăsând totul neschimbat și resetând totul · 54](book-3-2.md#54)

- [Cum se citește un tabel de operații · 55](book-3-2.md#55)

- [Reconstruind lumea împreună cu fiecare acțiune · 56](book-3-2.md#56)

- [Poate o relație să indice într-o singură direcție? · 57](book-3-2.md#57)

- [Renumire singură și transformări arbitrare · 58](book-3-2.md#58)

- [Având fiecare proprietate care nu poate fi evitată · 59](book-3-2.md#59)

- [O listă finită și un prag infinit · 60](book-3-2.md#60)

- [A vedea aceeași culoare și a recunoaște aceeași persoană · 61](book-3-2.md#61)

- [Condiția pentru a nu fi niciodată absent · 62](book-3-2.md#62)

- [Costul testării unei dependențe comune · 63](book-3-2.md#63)

- [De ce două intrări implică o a treia persoană? · 64](book-3-2.md#64)

- [Lucrând înapoi de la trei persoane la o operațiune · 65](book-3-2.md#65)

- [Ce se întâmplă dacă putem returna o listă? · 66](book-3-2.md#66)

- [Putem da nume celor trei persoane? · 67](book-3-2.md#67)

- [Grija pentru noi și grija pentru toți · 68](book-3-2.md#68)

- [Orice număr de persoane care emit invitații · 69](book-3-2.md#69)

- [Combinând răspunsurile tuturor · 70](book-3-2.md#70)

- [Căutând o singură persoană în răspunsuri · 71](book-3-2.md#71)

- [Transcrierea și numerotarea internă · 72](book-3-2.md#72)

- [Înregistrează fiecare acţiune · 73](book-3-2.md#73)

- [Orice număr de zile într-un ritm fix · 74](book-3-2.md#74)

- [Avansarea timpului cu câte un pas · 75](book-3-2.md#75)

- [Aparand din nou si disparand din nou · 76](book-3-2.md#76)

- [Statul în ultima zi de întrerupere · 77](book-3-2.md#77)

- [Numărarea stărilor complete · 78](book-3-2.md#78)

- [Ce ne poate spune un eșantion finit despre viitor? · 79](book-3-2.md#79)

- [Un cadran rotativ și un contor care se oprește · 80](book-3-2.md#80)

- [Excluderea eșantioanelor imposibile · 81](book-3-3.md#81)

- [Un ceas întreg pe care îl putem rula înapoi · 82](book-3-3.md#82)

- [Informații ascunse la început · 83](book-3-3.md#83)

- [O limită inferioară pe cele două căi combinate · 84](book-3-3.md#84)

- [Poate aceeaşi maşină să găzduiască două viitoruri? · 85](book-3-3.md#85)

- [Când încă nu am văzut o singură recuperare · 86](book-3-3.md#86)

- [Fiecare citire de acum încolo · 87](book-3-3.md#87)

- [Cum putem elimina diferențele pe care nu le putem vedea? · 88](book-3-3.md#88)

- [Ce indiciu de identitate ne poate da calendarul? · 89](book-3-3.md#89)

- [Operaţiunea iniţială din volumul precedent şi postul 8 · 90](book-3-3.md#90)

- [Citirile zilnice din punctul 17 · 91](book-3-3.md#91)

- [Compararea identității și calendarului împreună · 92](book-3-3.md#92)

Fiecare rubrică de referință rezumă punctul unei dovezi într-o singură propoziție. Uneori trebuie să-l citeşti cu condiţiile de la începutul paginii. Pentru locaţiile complete şi codul sursă, deschide secţiunea de verificare a cititorului offline. Numărul de lângă un nume de fişier este linia din codul sursă.

## 54

**Lăsând totul neschimbat și resetând totul**

Permite fiecare funcție matematică dintr-o mulțime la sine. Primele trei rezultate explică potrivirea bidirecțională. Apoi întrebăm ce operații putem recunoaște doar prin felul în care se combină în secvență.

Iso.injective Change.lean 31

O redenumire pe care o putem anula în ambele direcții nu dă niciodată obiectelor distincte același nume.

Iso.onto Change.lean 35

Fiecare nume nou are un nume vechi care se potriveşte. Nici un nume nu rămâne fără un proprietar.

Iso.same Change.lean 39

Dacă două potriviri reversibile sunt de acord în fiecare punct înainte, trebuie să fie de acord şi înapoi.

Change.identity\_only Change.lean 61

Exact o operație lasă rezultatul neschimbat atunci când este plasat înainte sau după orice operație.

Change.center Change.lean 65

Dintre toate funcțiile de la o mulțime la ea însăși, numai identitatea poate schimba locuri cu fiecare operație într-o secvență.

Change.erases Change.lean 73

Trimiterea fiecărei intrări în același loc șterge efectul oricărui lucru făcut în pasul anterior.

Change.represented Change.lean 75

Pentru o operație care șterge orice pas precedent, o intrare ne spune fiecare ieșire.

Change.reset\_inj Change.lean 78

A trimite totul la o destinaţie şi a trimite totul la o altă destinaţie dau două operaţiuni diferite.

## 55

**Cum se citește un tabel de operații**

Aplicarea unei operaţii după alta se numeşte compoziţie. Aici trebuie să distingem o lume goală de o lume care conține cel puțin un obiect.

Change.points Change.lean 80

Atâta timp cât există un obiect, fiecare operație care șterge complet pasul precedent corespunde unei destinații unice.

Change.composition Change.lean 88

Trimite totul la A, apoi efectuează o operaţie. Destinatia este locul unde acea operatiune trimite A.

Change.determined Change.lean 90

Dacă două operații sunt de acord după fiecare resetare, acestea sunt aceeași operație.

Change.closed Change.lean 99

Într-o lume non-goală resetările formează un grup de operații non-goale. Plasarea oricărei operații înainte sau după o resetare dă în continuare o resetare.

Change.least Change.lean 105

Fiecare set de operații negoale care rămâne închis sub adăugarea oricărei operații înainte sau după membrii săi conține toate resetele.

Change.exceptional Change.lean 112

Într-o lume goală, chiar şi operaţiunea de identificare şterge fiecare pas precedent, dar nu putem găsi destinaţia.

Change.collision Change.lean 117

O lume goală și o lume cu un singur obiect au tabele de operații corespunzătoare, dar obiectele lor nu pot fi cuplate unul cu altul.

## 56

**Reconstruind lumea împreună cu fiecare acțiune**

Cele două tabele trebuie să corespundă entității după entitate și să păstreze compoziția. Unicitatea se referă la acea concordanță specifică dintre tabele.

Recover.reverse Recover.lean 15

Dacă potrivirea operaţiilor înainte păstrează compoziţia, potrivirea lor înapoi o păstrează şi ea.

Recover.carries Recover.lean 22

O operație care șterge orice etapă anterioară într-un tabel păstrează această abilitate în tabelul corespunzător.

Recover.transports Recover.lean 30

Translate un reset la cealaltă tabel și încercați orice intrare pentru a citi noua sa destinație.

Recover.decoder\_left Recover.lean 34

Translate destinația de o resetare la cealaltă masă și înapoi. Am recuperat obiectul original.

Recover.acts Recover.lean 44

Potrivirea pe care o recuperăm de la resetări este chiar de acord cu ceea ce face fiecare operație pentru fiecare obiect.

Recover.unique Recover.lean 50

Dacă două modalități de asociere a obiectelor explică ambele aceeași potrivire între tabelele de operații, cele două asocieri trebuie să coincidă.

Recover.reconstruction Recover.lean 59

Când ambele părți sunt negoale, fiecare pereche de operații care păstrează compoziția provine exact dintr-o pereche de obiecte.

Recover.lifting Recover.lean 70

Având în vedere o pereche de obiecte, traduce înapoi la vechiul nume, efectuați operația și traduceți înainte. Aceasta oferă tabelul corespunzător al operațiunilor.

Recover.forced Recover.lean 78

Odată ce se potrivește modul în care fiecare operație acționează pe fiecare obiect, traducerea între tabele este fixată.

Recover. exact\_correspondence Recover.lean 86

Pentru două lumi negoale, traducerea dată a operațiunilor păstrează compoziția exact atunci când vine de la o redenumire unică a obiectelor.

## 57

**Poate o relație să indice într-o singură direcție?**

Se impune ca raportul să rămână neschimbat în cadrul fiecărei redenumiri unu-la-unu. Aici nu avem un punct de plecare fix care trebuie să rămână la locul său.

Symmetry.swap Symmetry.lean 8

Alege orice două obiecte. Putem schimba doar numele lor și păstra toate celelalte nume în loc.

Symmetry.pair Symmetry.lean 23

Luaţi orice două perechi ordonate, fiecare conţinând obiecte distincte. Putem combina simultan primul cu primul şi al doilea cu al doilea.

Symmetry.equal\_cases Symmetry.lean 40

O relație neschimbată prin redenumire dă același răspuns ori de câte ori comparăm un obiect cu el însuși.

Symmetry.distinct\_cases Symmetry.lean 45

Sub aceeași regulă, ori de câte ori cele două capete diferă obținem același răspuns indiferent de perechea pe care o alegem.

Symmetry.classification Symmetry.lean 50

O relație binară neschimbată prin redenumire are exact patru forme posibile. Poate fi valabil pentru nici o pereche, pentru perechi egale, pentru perechi distincte sau pentru toate perechile.

Symmetry.mirror Symmetry.lean 80

Pentru o relație binară independentă de nume, inversarea ordinii a doi obiecte păstrează adevărul relației.

Symmetry.no\_strict Symmetry.lean 84

Să presupunem că o relație nu poate ține niciodată înapoi atunci când ține înainte. Dacă fiecare redenumire îl păstrează, nu ține nicăieri.

Symmetry.no\_favorite Symmetry.lean 88

Un obiect rămâne în loc sub fiecare redenumire exact atunci când fiecare obiect este egal cu el.

## 58

**Renumire singură și transformări arbitrare**

Primele patru rezultate se referă la denumirea în cadrul unei lumi. Următoarele patru necesită, de asemenea, acord atunci când facem liste și grupăm oamenii în orice ordine, chiar și în grupuri de dimensiuni diferite.

Intrinsic.table\_bound Intrinsic.lean 15

Chiar dacă putem consulta întregul tabel de operațiuni, rămân doar patru tipuri de relații între destinațiile de resetare atunci când numele de pe tabel nu primesc preferință.

Intrinsic.choices Intrinsic.lean 25

O funcție dintr-o mulțime la ea însăși care respectă fiecare redenumire fie lasă totul la locul său, fie trimite fiecare obiect la celălalt unic.

Intrinsic.two\_only Intrinsic.lean 47

Dacă fiecare obiect are exact o destinație diferită de el însuși, atunci din orice punct întregul set este format din acel punct și partenerul său.

Intrinsic.flip\_example Intrinsic.lean 54

Inversarea comută adevărată și falsă cu fiecare redenumire, dar nu trebuie să comuteze cu fiecare funcție din mulțime în sine.

Pick.impartial Pick.lean 13

Permite orice rearanjare a pozițiilor de intrare și singurele liste rămase sunt lista goală, toată lumea numită sau toată lumea din grup.

Pick.projection Pick.lean 34

În fiecare grup nonempty, alegerea exact a unei persoane într-un mod care respectă fiecare fuziune este echivalentă cu copierea unei anumite poziții fixe.

Pick.no\_slot Pick.lean 60

Dacă rezultatul trebuie să fie unic, toate pozițiile egale și regula compatibilă cu fuziunea, poate exista doar o singură poziție de intrare.

Pick.unpointed Pick.lean 67

Fără poziții de intrare, nici un astfel de mod de a alege o persoană nu funcționează pentru toate grupurile negoale.

## 59

**Având fiecare proprietate care nu poate fi evitată**

"Inevitabil" înseamnă doar că în fiecare scenă ceva are proprietatea. Putem testa fiecare proprietate, chiar şi una care exclude un anumit candidat.

Bearer.excludes Bearer.lean 23

Cu cineva în fiecare scenă, "ne putem găsi întotdeauna pe altcineva" eșuează exact atunci când există o scenă cu această persoană singură.

Bearer.characterization Bearer.lean 36

Un obiect are toate proprietățile pe care cineva din fiecare scenă le are dacă și numai dacă există o scenă în care este prezent numai el.

Bearer.fixed\_iff Bearer.lean 43

Fiind mereu prezent şi având toate proprietăţile inevitabile necesită exact ca persoana să apară în fiecare scenă şi să apară singură în cel puţin una.

Bearer.one Bearer.lean 47

Odată ce cineva este mereu prezent şi are toate proprietăţile inevitabile, orice altă persoană mereu prezentă trebuie să fie aceeaşi persoană.

Bearer.unique Bearer.lean 51

A avea exact o astfel de persoană este echivalent cu cineva care nu este niciodată absent și care poate apărea singur într-o scenă.

Bearer.interchange Bearer.lean 59

Putem combina orice colecție de proprietăți inevitabile în fiecare scenă exact atunci când fiecare scenă conține pe cineva care poate apărea singur.

Bearer.conjunction Bearer.lean 69

Dacă putem combina orice număr de proprietăți inevitabile dintr-o dată, cu siguranță putem combina oricare două.

Bearer.uniform Bearer.lean 74

A avea un singur purtător constant este echivalent cu a avea un obiect ale cărui proprietăți sunt exact proprietățile inevitabile.

## 60

**O listă finită și un prag infinit**

O scenă poate avea mai multe obiecte. Întrebarea este dacă un obiect din fiecare scenă poate întâlni întreaga listă odată.

Conjunction.finite\_list Conjunction.lean 10

Dacă fiecare scenă nu este goală și putem combina orice două proprietăți inevitabile, putem combina și orice listă finită.

Conjunction.finite\_scene Conjunction.lean 29

Într-o scenă cu un număr finit de candidați, posibilitatea de a combina proprietățile în perechi ne permite să găsim un candidat acolo care are toate proprietățile deodată.

Conjunction. finite\_equivalence Conjunction.lean 53

Dacă fiecare scenă are un cast finit, nonempty, combinarea oricăror două proprietăți este echivalentă combinării oricărui număr dintre ele.

Conjunction.filled Conjunction.lean 67

Contraexemplul permite doar scene care conțin numere naturale arbitrar mari. Fiecare astfel de scenă este într-adevăr nonempty.

Conjunction.eventually Conjunction.lean 72

În acest exemplu, o proprietate aparține cuiva în fiecare scenă exact atunci când fiecare număr dincolo de un anumit prag o are.

Conjunction.jointly Conjunction.lean 89

Putem depăși două praguri împreună, astfel încât orice două astfel de proprietăți pot fi îndeplinite simultan.

Conjunction.none\_all Conjunction.lean 95

Pentru fiecare număr de candidat există un prag pe care nu reușește să-l elimine că cineva întotdeauna se elimină.

Conjunction.finite\_only Conjunction.lean 101

Regula pentru combinarea a două proprietăți poate ține chiar și atunci când combinarea tuturor proprietăților eșuează.

## 61

**A vedea aceeași culoare și a recunoaște aceeași persoană**

Dacă întrebările depind doar de culoarea insignei, fiecare dintre cei prezenţi poate da doar un fel de lectură. Mai târziu pe această pagină permitem toate listele negoale.

Resolution.image Resolution.lean 14

Cu o singură citire vizibilă, o întrebare despre acea citire dă același rezultat ca și cum ai întreba obiectul care a produs citirea.

Resolution.class\_only Resolution.lean 24

A avea toate proprietățile vizibile inevitabile este echivalent cu a exista o scenă în care toți cei prezenți dau aceeași citire ca acest obiect.

Resolution.recovers Resolution.lean 39

În cazul în care citirile fac distincția între două persoane, testele bazate pe citiri sunt la fel de puternice ca și testele directe ale persoanelor.

Resolution.blurred Resolution.lean 49

Două persoane apar întotdeauna împreună cu insigne de aceeaşi culoare. Ambele se califică prin culoare, dar niciuna nu are toate proprietățile inevitabile ale indivizilor.

Resolution.bare Resolution.lean 64

Permiteți fiecare listă nevidă. Ca cineva de pe fiecare lista sa aiba o proprietate inseamna atunci exact ca toata lumea o are.

Resolution.everybody Resolution.lean 74

Când toate listele negoale sunt permise, fiecare obiect are fiecare proprietate inevitabilă.

Resolution. unavoidable\_person Resolution.lean 76

Când toate listele negoale sunt permise, cineva nu este niciodată absent exact atunci când nu mai este nimeni.

Resolution.no\_name Resolution.lean 85

Având cel puțin o scenă de verificat, o proprietate neschimbată de fiecare redenumire pe care cineva o are în fiecare scenă trebuie să aparțină tuturor.

## 62

**Condiția pentru a nu fi niciodată absent**

Aici A depinde de B înseamnă doar că B este prezent ori de câte ori este A. Când setul de apariții crește strict, noua persoană apare în cel puțin o scenă suplimentară.

Support.chain Support.lean 19

Dacă A nu poate fi prezent fără B, iar B nu poate fi prezent fără C, atunci A nu poate fi prezent fără C.

Support.profiles Support.lean 22

Doi oameni depind unul de celălalt pentru apariţiile lor exact atunci când înregistrările lor se potrivesc scena cu scena.

Support.ground Support.lean 29

Cu cineva în fiecare scenă, oamenii de care toată lumea depinde sunt exact cei prezenți în fiecare scenă.

Support.prevailing Support.lean 36

Dacă fiecare pereche are o dependență comună, oamenii ale căror seturi de aparențe nu pot fi extinse sunt exact cei de care toată lumea depinde.

Support.climb\_from Support.lean 44

Dacă setul de aparenţe al fiecărui obiect poate fi strict mărit, putem începe de la orice obiect şi putem construi un lanţ ascendent fără sfârşit.

Support.either Support.lean 50

Având în vedere o dependență comună pentru fiecare pereche, fie cineva nu pierde niciodată o scenă, fie putem începe cu obiectul ales și extinde setul de apariții pentru totdeauna.

Support.criterion Support.lean 62

Având în vedere un candidat, fără scene goale și fără extindere nesfârșită, cineva este întotdeauna prezent exact atunci când fiecare pereche are o dependență comună.

Support.one\_profile Support.lean 73

Odată ce cineva este mereu prezent, există un singur tipar de aparențe împărtășite de toți acești oameni.

Support.individuals Support.lean 80

Având în vedere cineva care este întotdeauna prezent, unicitatea necesită, de asemenea, ca orice doi membri ai acelui grup să fie identici.

Support.collapse Support.lean 89

Să presupunem că cineva nu pierde niciodată o scenă. Prezenţa lor garantează prezenţa tuturor exact atunci când toţi sunt mereu prezenţi.

## 63

**Costul testării unei dependențe comune**

Primele două rezultate întreabă care liste păstrează toate dependențele. Apoi dăm contraexemple și construim un model în care orice număr de oameni împărtășesc o înregistrare a aparițiilor.

Scenes.generated Scenes.lean 13

Noile liste care păstrează fiecare regulă a formei "dacă A este prezent, B este prezent" sunt exact cele realizate prin luarea membrilor comuni ai seturilor de scene și apoi prin combinarea grupurilor rezultate.

Scenes.robust Scenes.lean 25

Cu cineva în fiecare scenă, oricine este întotdeauna prezent apare, de asemenea, pe fiecare listă nouă nonempty care păstrează dependențele originale.

Scenes.unbounded Scenes.lean 34

În fiecare scenă să apară numere peste pragul ei. Fiecare pereche are o dependență comună, dar seturile de apariții pot crește pentru totdeauna și nimeni nu este mereu prezent.

Scenes.separated Scenes.lean 49

Lasă doi oameni să apară singuri. Creşterea fără sfârşit e imposibilă, dar nu există dependenţă comună.

Scenes.common Scenes.lean 63

Alege orice grup de oameni şi ţine-i prezenţi tot timpul. Adăugaţi un vizitator ocazional. Ambele condiții suplimentare rămân valabile.

Scenes.exact\_copies Scenes.lean 83

În aceste exemple, persoanele prezente întotdeauna se potrivesc cu grupul ales unu la unu, oricare ar fi acel grup.

## 64

**De ce două intrări implică o a treia persoană?**

Întoarceți o persoană din același grup de fiecare dată. Schimbarea intrărilor păstrează răspunsul și redenumirea tuturor unu la unu redenumește răspunsul în consecință. Operaţiunea nu desemnează pe nimeni dinainte.

Pairing.neither Pairing.lean 22

Dacă ordinea și numele nu oferă niciun avantaj în conformitate cu regula, schimbarea a două intrări distincte arată că nici una dintre intrări nu poate fi răspunsul.

Pairing.no\_fourth Pairing.lean 34

Dacă răspunsul este în afara celor două intrări, fiecare candidat în afara lor trebuie să fie egal cu acel răspuns.

Pairing.trio Pairing.lean 41

Două intrări distincte împreună cu ieșirea enumeră deja întregul grup care îndeplinește regulile.

Pairing.size Pairing.lean 50

Având în vedere două obiecte distincte și o operațiune care respectă schimbarea și redenumirea în acest fel, există exact trei obiecte.

Pairing.diagonal Pairing.lean 54

Introduceţi acelaşi obiect de două ori şi singurul rezultat posibil este obiectul însuşi.

Pairing.value Pairing.lean 61

Pentru intrări egale, returnăm intrarea. Pentru intrări distincte, returnează persoana rămasă.

Pairing.determined Pairing.lean 66

În același grup, cel mult o operațiune cu o singură valoare poate satisface ambele cerințe.

Pairing.recovers Pairing.lean 74

Împare o intrare cu primul răspuns şi recuperăm cealaltă intrare iniţială.

Pairing.nonassoc Pairing.lean 81

Cu mai mult de o persoană, schimbarea parantezelor într-o secvență de operații poate schimba răspunsul prin schimbarea perechii pe care o folosim mai întâi.

Pairing.no\_anchor Pairing.lean 89

Chiar dacă o redenumire trebuie să păstreze tabelul complet de operațiuni, putem încă muta orice persoană pe care o numim în avans.

## 65

**Lucrând înapoi de la trei persoane la o operațiune**

Acum lucrează înapoi. Cu mai mult de o persoană, necesitatea existenţei acestei operaţiuni este logic echivalentă cu necesitatea a trei persoane.

Cardinal.transport Cardinal.lean 9

Dacă trei persoane distincte alcătuiesc întregul grup, ei încă mai fac după orice renumire unu-la-unu.

Cardinal.any\_pair Cardinal.lean 19

Având în vedere un grup de exact trei, alege orice două persoane distincte. Întotdeauna putem furniza al treilea.

Cardinal.answer Cardinal.lean 25

Cu trei persoane, regula "returnează intrarea dacă cei doi sunt de acord, în caz contrar, returnează persoana rămasă" are întotdeauna un răspuns unic.

Cardinal.construct Cardinal.lean 38

Un grup de exact trei întotdeauna admite o operaţiune unică care ignoră ordinea şi nu dă preferinţă numelor.

Cardinal.exact\_three Cardinal.lean 59

Odată ce există mai mult de o persoană, existența unei astfel de operațiuni este echivalentă cu faptul că există exact trei.

Cardinal.unrestricted Cardinal.lean 62

Include chiar şi grupul gol. O operațiune unică de acest tip există exact atunci când există cel mult un membru sau exact trei.

Cardinal.few\_names Cardinal.lean 74

Utilizați blank, no și yes pentru a construi un exemplu cu exact trei posibilități.

Cardinal.not\_two Cardinal.lean 78

Nicio operațiune cu o singură valoare pe un grup de doar doi nu îndeplinește ambele cerințe.

Cardinal.independent Cardinal.lean 85

Cu două persoane putem satisface ambele cerințe separat, dar nicio operație nu le satisface pe amândouă.

Cardinal.actual\_model Cardinal.lean 89

Un model concret are dependenţe comune, fără creştere nesfârşită, trei persoane mereu prezente şi o operaţiune unică de acest gen.

Cardinal.single\_profile Cardinal.lean 100

Dacă mai mult de o persoană este întotdeauna prezentă şi operaţiunea există, obţinem un model de apariţii cu trei persoane care îl împărtăşesc. Oamenii rămân distincţi.

## 66

**Ce se întâmplă dacă putem returna o listă?**

O listă poate include mai multe persoane. Menținerea cerințelor pentru redenumirea arbitrară și schimbarea celor două intrări. La sfârşit vom avea nevoie de o singură alegere din nou.

Options.inclusive Options.lean 14

Dacă putem lista ambele intrări ca răspuns, nu putem da preferință nici numelor, nici ordinii într-un grup de orice dimensiune.

Options.inputs Options.lean 19

Pentru o pereche dată, o listă care respectă schimburile și redenumirea trebuie să includă ambele intrări sau niciuna.

Options.outsiders Options.lean 25

Pentru aceeași pereche de intrări, lista trebuie să includă, de asemenea, fie toate celelalte persoane, fie niciuna dintre ele.

Options.four Options.lean 31

Prin urmare, fiecare pereche permite doar patru forme de listă, nimeni, cele două intrări, toată lumea sau toată lumea.

Options.single Options.lean 57

Dacă lista corectă pentru fiecare pereche de intrări are exact o persoană, putem recupera o operație cu o singură valoare care îndeplinește ambele reguli.

Options.no\_input\_only Options.lean 66

Cu mai mult de o persoană, operațiunea nu își poate alege întotdeauna răspunsul din cele două intrări.

Options.no\_enlarging Options.lean 71

Dacă există deja mai multe persoane și această operațiune cu o singură alegere este posibilă, adăugarea unui nou obiect face imposibile aceleași cerințe.

## 67

**Putem da nume celor trei persoane?**

A şti cine va îndeplini fiecare dintre cele două roluri înseamnă mai mult decât a identifica în prealabil doar primul rol. Operația pe perechi nu poate furniza a doua identitate în sine.

Names.labels Names.lean 13

Putem potrivi o listă ordonată de trei persoane una la una cu trei simboluri distincte.

Names.match\_three Names.lean 35

Având în vedere o listă completă ordonată de trei pe fiecare parte, există doar o singură modalitate de a le cupla intrarea cu intrarea în ordine.

Names.two\_anchors Names.lean 45

Odată ce două nume distincte din fiecare din cele două grupuri de trei sunt potrivite, al treilea nume și întregul tabel de potrivire sunt fixe.

Names.one\_anchor Names.lean 59

Dacă ne potrivim doar primul nume, avem două moduri diferite de a se potrivi celelalte.

Names.operation\_natural Names.lean 67

Orice cuplare unu-la-unu între grupuri care îndeplinesc regulile păstrează automat operațiunea.

Names.order\_matters Names.lean 75

Chiar și atunci când operațiunea trebuie să fie păstrată, fixarea primei persoane lasă două perechi care nu sunt de acord cu privire la a doua.

## 68

**Grija pentru noi și grija pentru toți**

Condiția noastră suplimentară necesită același rezultat, indiferent dacă grupăm oamenii înainte de a face o listă sau facem lista mai întâi și apoi combinăm grupurile. Intrarea pe listă este o ilustrare a unei relaţii.

Scope.renames Scope.lean 20

Dacă întocmirea de liste este în concordanță cu toate modurile de fuziune a grupurilor, o simplă schimbare a numelor păstrează, de asemenea, regula.

Scope.test Scope.lean 25

Puneţi persoana în cauză într-un singur grup şi pe toţi ceilalţi în altul. Aceasta testează apartenența la listă folosind doar două grupuri.

Scope.other Scope.lean 38

Când persoana care este luată în considerare diferă de cea care face lista, fiecare grup dă aceeași judecată ca un test de două persoane.

Scope.two\_to\_one Scope.lean 43

Dacă o altă persoană poate fi selectată, fuzionarea acelei persoane cu cea care face lista trebuie să pună propriul grup pe listă.

Scope.self Scope.lean 54

Exemplul cu două persoane ne spune dacă cineva se va include pe sine. Chiar şi un grup de o singură persoană urmează aceeaşi judecată.

Scope.universal Scope.lean 70

Dacă listele se potrivesc întotdeauna după fuziune, alegerea altcuiva chiar și o singură dată forțează regula de a alege pe toată lumea din fiecare grup.

Scope.classification Scope.lean 78

Exact trei feluri de regulă funcționează sub fiecare fuziune. Să nu alegi pe nimeni, să alegi doar pe tine sau să alegi pe toată lumea.

Scope.selfish Scope.lean 100

Lista doar pe sine trece fiecare test de grupare și încă lasă pe cineva într-un grup de două.

Scope.others\_fail Scope.lean 104

Listarea doar a altor persoane nu oferă preferință numelor, însă fuzionarea numelor poate schimba grupurile selectate.

## 69

**Orice număr de persoane care emit invitații**

Pot exista infinite poziții de intrare sau niciuna. O persoană poate ocupa mai multe. Chiar și atunci când numărul de persoane se schimbă, listele trebuie să se potrivească înainte și după grupare.

Lists.unnamed Lists.lean 20

Ia două obiecte care nu au nume de intrare. Dacă unul este selectat, la fel este și celălalt.

Lists.extra\_copies Lists.lean 29

În cazul încercării cu o etichetă separată la fiecare poziție, dacă se selectează un obiect suplimentar, se selectează orice număr de obiecte suplimentare.

Lists.generic Lists.lean 40

Pentru a verifica care poziție de intrare este copiat, o persoană fără nume pentru comparație funcționează la fel de bine ca orice număr.

Lists.formula Lists.lean 58

Putem reconstitui lista pornind de la două fapte. Includem o persoană fără nume? Ce poziții de intrare copiem?

Lists.classification Lists.lean 78

O modalitate de listare a persoanelor care funcționează cu fiecare grupare fie selectează întotdeauna pe toată lumea, fie copiază doar un set fix de poziții.

Lists.no\_accidental\_extra Lists.lean 96

Regula selectează pe cineva niciodată numit în cel puțin un caz exact atunci când selectează întotdeauna pe toată lumea.

Lists.unique\_positions Lists.lean 107

Dacă regula copiază întotdeauna un set fix de poziții de intrare, putem identifica acel set unic.

## 70

**Combinând răspunsurile tuturor**

Repetarea unui raport de același tip lasă decizia neschimbată. Un vot pentru da sau nu trebuie, de asemenea, să respecte acordul unanim într-un grup nelimitat.

Judgment.range\_test Judgment.lean 13

O hotărâre ignoră rapoartele repetate exact atunci când depinde numai de rapoartele distincte care apar.

Judgment.mixed Judgment.lean 40

Ori de câte ori unii votează da și alții nu, îmbinarea repetărilor reduce cazul la un da și un nu.

Judgment.signs Judgment.lean 54

Trecerea aprobării unanime şi respingerea opoziţiei unanime deja a pus pragul undeva între un da şi toţi spunând da.

Judgment.classification Judgment.lean 68

Dacă un da şi unul nu trec, un da e de ajuns. Dacă pierd, doar un "da" unanim trece.

Judgment.alternatives Judgment.lean 85

În toate grupurile negoale, cele două condiții lasă doar aceste două moduri de decizie.

Judgment.some\_rule Judgment.lean 92

Trecerea ori de câte ori cineva spune da respectă atât unanimitatea, cât și fuziunea repetă. Un vot în fiecare sens trece.

Judgment.all\_rule Judgment.lean 103

Solicitarea tuturor să spună da îndeplinește, de asemenea, ambele cerințe. Un vot de fiecare parte pierde.

Judgment. reversal\_impossible Judgment.lean 114

Nu putem cere ca răspunsul global să se inverseze atunci când toate răspunsurile individuale se inversează și, în același timp, fuzionează în mod liber rapoartele repetate.

## 71

**Căutând o singură persoană în răspunsuri**

Aici permitem orice întrebare adevărată sau falsă despre un obiect. În "Does at least one hold?" lista alternativelor poate avea orice lungime.

Answer.order Answer.lean 18

Răspunsurile consecvente la fiecare întrebare "cel puțin una" necesită acceptarea oricărei afirmații pe care o acceptăm.

Answer.pinpoint Answer.lean 33

Acceptă "este A" şi respectă negaţia şi implicaţia. Fiecare răspuns este apoi de acord cu întrebarea directă despre proprietățile lui A.

Answer.identifiable Answer.lean 43

Dacă un set complet de răspunsuri reprezintă atât A, cât și B, ele trebuie să fie același obiect.

Answer.exact\_point Answer.lean 46

Conform regulilor de negare și implicare, un da la o întrebare care numește doar o persoană este echivalent cu identificarea unică a individului reprezentat.

Answer.coverage Answer.lean 54

Coerența cu negarea și arbitrarul "cel puțin una" întrebări forțează un da la cel puțin o întrebare despre un singur individ.

Answer.representation Answer.lean 64

Satisfacerea acestor două cerințe privind răspunsurile este echivalentă cu a avea exact un obiect ale cărui proprietăți sunt în acord cu fiecare răspuns.

Answer.no\_privilege Answer.lean 75

Dacă cerem, de asemenea, ca fiecare redenumire să păstreze aceste răspunsuri, trebuie să existe exact un obiect. Și reciproca este adevărată.

Answer.diagonal Answer.lean 89

Asignează fiecărui obiect o singură întrebare cu da sau nu. Pune fiecare întrebare propriului obiect şi întoarce răspunsul. Asta dă o întrebare lipsă din listă.

## 72

**Transcrierea și numerotarea internă**

Primele patru rezultate extind răspunsurile da-sau-nu la citiri arbitrare. Următoarele șapte verifică câte întrebări putem încadra într-un tabel care dă fiecărui obiect un număr de întrebare.

Readout.recode\_iff Readout.lean 13

Un mod de transmitere a citirilor respectă toate conversiile ulterioare exact atunci când fiecare punct de recepție își ia întotdeauna valoarea dintr-o singură sursă fixă.

Readout.reports Readout.lean 26

Un mod de a transmite răspunsuri da-sau-nu respectă negația și fiecare întrebare "cel puțin una" exact atunci când vine dintr-un tabel unic de surse.

Readout.extend Readout.lean 39

O astfel de regulă pentru răspunsurile cu da sau nu se extinde în mod unic la o regulă pentru toate tipurile de citiri care respectă conversia.

Readout.reverse\_comp Readout.lean 63

Un raport merge de la A la B și apoi la C. Pentru a urmări citirea înapoi la sursa sa, începeți la C, mergeți înapoi prin B și terminați la A.

Inside.fixed Inside.lean 13

Pune fiecare întrebare cu propriul ei obiect şi schimbă răspunsurile după aceeaşi regulă. Dacă întrebarea rezultată este, de asemenea, în tabel, regula trebuie să lase cel puțin un răspuns neschimbat.

Inside.smaller Inside.lean 18

Dacă o regulă schimbă fiecare răspuns, întrebarea pe care o construim din propriile intrări ale tabelului folosind acea regulă trebuie să lipsească.

Inside.two\_answers Inside.lean 24

Cu două răspunsuri posibile distincte, un număr de întrebare pentru fiecare obiect nu poate acoperi fiecare întrebare.

Inside.capacity Inside.lean 35

Având în vedere obiectele pe care le putem număra, un tabel intern de acest tip poate lista toate întrebările exact atunci când toate răspunsurile posibile sunt identice.

Inside.cannot\_close Inside.lean 44

Să presupunem că un tabel intern enumeră fiecare întrebare dintr-o clasă închisă sub negație. Întrebarea formulată prin întrebarea fiecărei înregistrări cu privire la propriul său număr nu poate, de asemenea, să aparțină acestei clase.

Inside.self\_allowed Inside.lean 53

Toată lumea poate întreba "Sunt eu?" Dificultatea vine de la încercarea de a se potrivi toate întrebările posibile în tabel.

Inside.outside Inside.lean 56

Permiteți întrebărilor să servească ca etichete externe și fiecare întrebare are o etichetă.

## 73

**Înregistrează fiecare acţiune**

Regula trebuie să se aplice oricărui sistem cu un punct de plecare şi acţiuni. O traducere care păstrează acţiunile trebuie să păstreze rezultatul. În cod, cea mai recentă acţiune se află în partea din faţă a listei.

Word.commutes Word.lean 25

Dacă o traducere păstrează ceea ce face fiecare acțiune, traducerea după orice succesiune de acțiuni oferă, de asemenea, un rezultat corespunzător.

Word.universal Word.lean 31

Trimiteți înregistrarea goală la punctul de plecare și respectați fiecare acțiune. Acest lucru determină în mod unic modul de a traduce fiecare secvență într-o stare.

Word.remembers Word.lean 39

Pe aparatul care înregistrează doar acţiuni, urmând orice secvenţă dintr-o înregistrare goală lasă acea secvenţă în dosar.

Word.read Word.lean 44

Dacă o metodă obişnuită execută pur şi simplu o secvenţă de acţiuni, încercând-o o singură dată pe aparatul de înregistrare se descoperă secvenţa.

Word.action Word.lean 47

O regulă care respectă toate acțiunile de conservare a traducerii este echivalentă cu efectuarea unei secvențe unice, fixe și finite de acțiuni.

Word.every\_word Word.lean 58

Fiecare secvență finită fixată în avans funcționează într-adevăr în mod consecvent pe mașini.

Word.rename Word.lean 64

Redenumiți acțiunile de pe recorder și secvența rezultată urmează redenumirea intrării după intrare.

Word.only\_silence Word.lean 69

Cu cel puțin două tipuri de acțiune, o regulă comună care respectă traducerile și, de asemenea, favorizează nici un nume de acțiune nu poate efectua doar secvența goală.

Word.no\_labels Word.lean 82

Când nu există nici un fel de acțiune, metoda consecventă ne lasă pur și simplu la punctul de plecare.

## 74

**Orice număr de zile într-un ritm fix**

Primele cinci rezultate pun întrebarea dacă un mod de a alege o oră poate funcționa peste tot. Următoarele cinci fix o mașină și un punct de plecare. Lecturile depind doar de stările complete, dar putem varia testul.

Policy.clock Policy.lean 13

Încearcă un ceas care să numere numerele naturale. Acesta dezvăluie numărul unic de pași fixați pentru orice regulă care respectă toate traducerile care păstrează pașii.

Policy.all\_numbers Policy.lean 23

Fiecare număr întreg nonnegativ fix de etape îndeplinește această cerință de consecvență.

Policy.not\_forced Policy.lean 27

Numeste orice numar de pasi. O altă regulă consistentă poate lua un număr diferit de pași.

Policy.double Policy.lean 36

Treci de la adăugarea unu la adăugarea doi. Începând de la zero şi făcând acelaşi număr de paşi, acum rezultatul este de două ori mai mare.

Policy.neutral\_pace Policy.lean 43

Dacă chiar și combinarea a două etape într-una trebuie să păstreze rezultatul aceleiasi reguli, ea poate returna doar punctul de plecare.

Trace.test Trace.lean 20

Un test fix poate produce o înregistrare completă dacă și numai dacă fiecare vizită la o anumită stare completă oferă același răspuns.

Trace.unrestricted Trace.lean 30

O cale poate susține orice înregistrare a citirilor exact atunci când vizitează o stare completă diferită în fiecare zi.

Trace.single Trace.lean 43

Având în vedere regula și calea, observațiile anterioare stabilesc o citire exact atunci când am observat deja starea pentru acea zi.

Trace.future Trace.lean 63

După ce observăm prin slotul k, știm toate citirile exact când următorul slot se întoarce la o stare completă pe care am văzut-o înainte.

Trace.reachable\_known Trace.lean 79

Două teste produc aceeași înregistrare completă exact atunci când sunt de acord cu fiecare stat vizitat.

## 75

**Avansarea timpului cu câte un pas**

Putem aplica aceeaşi regulă de mai multe ori. O repetare înseamnă că o stare completă se întâmplă din nou. O întoarcere la început înseamnă că starea este cea din slotul zero.

Step.add Step.lean 17

Fă un pas şi apoi altul. Ajungem la acelaşi punct ca şi cum am face numărul lor combinat de paşi direct de la început.

Step.move Step.lean 22

Din două stări complete identice, luând același număr de pași în continuare, se obțin în continuare rezultate identice.

Step.push Step.lean 26

O traducere care păstrează un pas păstrează, de asemenea, rezultatul oricărui număr de pași succesivi de la început.

Step.count Step.lean 32

Începe de la zero şi adaugă una de fiecare dată. Citirea este egală cu numărul de pași făcuți.

Step.injective Step.lean 37

Dacă un pas nu fuzionează niciodată stări distincte, nici un număr finit de pași nu le fuzionează.

Step.forward Step.lean 42

Dacă o stare completă se repetă, fiecare stare atinsă mai târziu de-a lungul acelei căi se repetă și ea.

Step.no\_early\_repeat Step.lean 50

Dacă starea de la slotul k nu se întoarce niciodată, nici acel slot, nici un slot anterior nu poate avea starea sa recurentă mai târziu.

Step.cycle Step.lean 58

Când un pas nu fuzionează niciodată stările, o repetare oriunde pe cale este echivalentă cu revenirea la starea inițială.

Step.far Step.lean 68

Dacă starea inițială se întoarce o dată, se va întoarce din nou după orice termen limită pe care îl numim.

Step.rare Step.lean 77

Când un pas nu fuzionează niciodată stările, starea la un moment ales care nu se mai întoarce înseamnă exact că întreaga cale este liberă de repetări.

## 76

**Aparand din nou si disparand din nou**

Începe cu da, apoi nu de la slotul 1 până la slotul k. Ori de câte ori un rezultat impune ca înregistrarea să fie posibilă, mențineți această condiție explicită.

Again.earliest Again.lean 24

Cu un răspuns inițial da și k nu într-un rând, nici unul dintre aceste sloturi k nu poate avea starea inițială.

Again.minimal Again.lean 31

Atâta timp cât starea inițială rămâne în timpul întreruperii, spunând da numai la starea inițială reproduce înregistrarea.

Again.admissible Again.lean 33

Un răspuns "da" inițial urmat de k răspunsuri "nu" este posibil exact atunci când mașina evită starea de pornire în timpul acestei întinderi.

Again.at\_time Again.lean 38

Având în vedere această înregistrare, fiecare test permis spune da la un anumit moment exact atunci când mașina este înapoi la starea de pornire atunci.

Again.infinitely Again.lean 47

Dacă starea de pornire dă un da și revine, va exista un da ulterior oricât de mult am aștepta.

Again.weak Again.lean 52

Având în vedere o posibilă înregistrare a întreruperii, fiecare test permis trebuie să spună "da" din nou exact atunci când se repetă starea inițială.

Again.often\_iff Again.lean 60

Sub aceeași premiză, condițiile care garantează un alt "da" garantează, de asemenea, un "da" ulterior, după orice termen limită.

Again.after\_loss Again.lean 65

Fiecare test care începe cu "da" și nu oferă nici un pas mai târziu trebuie să spună "da" din nou exact atunci când se repetă starea inițială.

Again.relapse Again.lean 75

În cazul în care întreruperea durează cel puțin un interval și se repetă starea inițială, nici un răspuns nu se repetă după fiecare termen limită.

Again.incompatible Again.lean 85

Dacă un nu poate apărea după fiecare termen limită, nu există nici un moment de la care răspunsul rămâne da pentru totdeauna.

Again.no\_law Again.lean 90

O regulă și o posibilă întrerupere a lungimii pozitive nu pot forța fiecare test fix în cele din urmă să spună da pentru totdeauna.

Again.split Again.lean 97

Fie toate testele permise spun "da" în mod repetat fără să rămână "da", fie unele teste permise nu spun niciodată "da" din nou.

## 77

**Statul în ultima zi de întrerupere**

Citeşte nu de la slotul 1 până la slotul k şi da pentru totdeauna după aceea. Pentru k pozitiv, starea la ultimul nu determină dacă această citire este posibilă.

Restoration.unpack Restoration.lean 14

Un calendar care începe cu da, se întrerupe pentru mai multe sloturi și apoi rămâne da are atât o întrerupere cât și o eventuală continuitate.

Restoration.forbid Restoration.lean 21

Dacă un "da" permanent urmează în cele din urmă întreruperea, starea completă a slotului său final nu se poate întoarce niciodată.

Restoration.optimistic Restoration.lean 32

Dacă această ultimă stare nu se întoarce niciodată, excludeți toate stările vizitate în timpul întreruperii. Apoi, fiecare slot de la următoarea în sus oferă da.

Restoration.pessimistic Restoration.lean 44

În aceeași condiție, lăsând ca doar starea inițială să conteze ca da, se obține un calendar cu un singur da la slotul zero.

Restoration.criterion Restoration.lean 54

După cel puțin un "nu" consecutiv, recuperarea permanentă în ziua specificată este posibilă exact atunci când starea finală a întreruperii nu se repetă niciodată.

Restoration.eventual Restoration.lean 60

Dacă o anumită lectură se recuperează în cele din urmă permanent după întrerupere, există o lectură care se recuperează permanent de îndată ce întreruperea se termină.

Restoration.alternatives Restoration.lean 67

Ori de câte ori este posibilă recuperarea permanentă, aceeași regulă permite, de asemenea, o altă citire care nu spune niciodată da din nou după întrerupere.

Restoration. never\_compelled Restoration.lean 76

Având în vedere o posibilă întrerupere, regula singură nu poate face ca fiecare citire să se recupereze permanent imediat după aceea.

Restoration.all\_lengths Restoration.lean 81

Dacă un pas nu fuzionează niciodată stările și o înregistrare de recuperare permanentă după o întrerupere pozitivă este posibilă, atunci fiecare înregistrare este posibilă.

Restoration.shorter Restoration.lean 85

Dacă după o întrerupere mai lungă este posibilă o recuperare permanentă, o citire diferită poate produce și o întrerupere de mai scurtă durată.

Restoration.boundary Restoration.lean 89

Cu o întrerupere de lungime zero, un singur punct staționar poate da un da permanent. Nu mai avem nevoie de ultimul stat pentru a sta departe.

## 78

**Numărarea stărilor complete**

Numără numai stările distincte care pot fi efectiv atinse de la punctul de plecare ales. Citirile identice pot veni din diferite state în zile diferite.

Size.count\_bound Size.lean 14

O listă care conține o succesiune de stări distincte trebuie să fie cel puțin la fel de lungă ca și acea succesiune.

Size.segment Size.lean 28

Dacă stările într-o parte a unei căi sunt toate distincte, orice limită superioară a numărului pentru întreaga cale trebuie să fie cel puțin lungimea acelei porțiuni.

Size.grow Size.lean 35

O limită superioară validă a numărului de state rămâne validă dacă o creștem.

Size.collision Size.lean 39

Dacă cel mult n stări sunt accesibile, cel puțin două sloturi de la zero până la n împărtășesc deja o stare.

Size.forced\_cycle Size.lean 47

Cu un număr finit de stări accesibile și fără fuziune într-un singur pas, starea inițială trebuie să se repete.

Size.two\_signs Size.lean 51

Într-un astfel de sistem finit, odată ce un da dă loc unui nu, ambele citiri se repetă dincolo de orice dată viitoare.

Size.minimum Size.lean 57

Recuperarea permanentă după o întrerupere de k sloturi consecutive necesită cel puțin k plus 2 stări complete.

Size.merging Size.lean 61

Dacă un număr finit de stări accesibile produc recuperare permanentă, funcția de pas nu poate fi una la una pe întregul spațiu de stări.

Size.autonomous\_cover Size.lean 68

Dacă slotul j repetă o stare anterioară, nici o stare nouă nu va apărea vreodată după aceea. Vedem cel mult j de stări în total.

Size.exact\_cap Size.lean 81

O limită de n acoperă toate stările accesibile dacă și numai dacă o anumită stare se repetă deja în primele sloturi n plus 1.

## 79

**Ce ne poate spune un eșantion finit despre viitor?**

Să numărăm k răspunsuri consecutive "nu" și m răspunsuri consecutive "da" pe care le-am văzut ulterior. Dacă nu spunem altfel, am văzut deja cel puţin un "da" după întrerupere.

Window.from\_forever Window.lean 15

Dacă răspunsul inițial este da și fiecare slot după întrerupere dă da, întregul calendar îndeplinește modelul țintă.

Window.across Window.lean 27

Odată ce am văzut o recuperare, starea completă la orice slot al întreruperii diferă de fiecare stare ulterioară din eșantion.

Window.loop Window.lean 42

Dacă o stare completă se repetă în timpul răspunsurilor da după recuperare, răspunsul rămâne da pentru totdeauna.

Window.cost Window.lean 58

După k răspunsuri consecutive "nu" urmate de m răspunsuri consecutive "da", un răspuns ulterior "nu" necesită cel puțin k plus m stări complete.

Window.guarantee Window.lean 66

Având în vedere o întindere pozitivă a recuperării observate, o limită superioară strict sub k plus m garantează o recuperare permanentă.

Window.universal Window.lean 70

Această inegalitate strictă funcționează pentru fiecare mașină pe care am definit-o. Nu avem nevoie de o schemă de cablare pentru o anumită mașină.

Window.three\_observations Window.lean 73

Cu cel mult patru stări, două zile de "nu" urmate de "da" din ziua a treia până în ziua a cincea, garantă "da" pentru totdeauna.

## 80

**Un cadran rotativ și un contor care se oprește**

Un exemplu se întunecă din nou imediat după ce eșantionul se termină. Cealaltă rămâne aprinsă ulterior. Ele arată limitele pentru cât timp trebuie să ne uităm și câte stări avem nevoie pentru a produce înregistrarea.

Wheel.position Wheel.lean 14

Cadranul avansează o poziţie la un moment dat. Împărţim numărul total de paşi de numărul de poziţii şi restul ne spune unde suntem.

Wheel.wheel\_size Wheel.lean 21

Un cadran cu un număr pozitiv de poziţii le vizitează pe toate. Orice limită care o acoperă trebuie să fie cel puțin numărul de poziții.

Wheel.sample Wheel.lean 32

Un cadran cu doar k plus m poziții poate da un răspuns inițial da, apoi k nu, urmat de m răspunsuri da.

Wheel.fails\_next Wheel.lean 48

Chiar a doua zi după ultimul "da" cunoscut acest cadran se întoarce la "nu".

Wheel.sharp Wheel.lean 54

Pentru valorile pozitive k și m, eșantionul garantează un "da" pentru toate mașinile permise exact atunci când limita superioară este sub k plus m.

Wheel.stops Wheel.lean 64

Un alt contor avansează o poziție la un moment dat și se oprește pentru totdeauna la poziția k plus 1.

Wheel.lasts Wheel.lean 71

Acest contor de oprire produce întregul record de exact k sloturi întunecate urmate de da pentru totdeauna.

Wheel.hold\_size Wheel.lean 78

Începând de la zero și se oprește la sfârșit ia doar k plus 2 stări pentru întreaga cale.

Wheel.attainable Wheel.lean 81

Cu cel puțin un slot întunecat, există un exemplu de recuperare permanentă exact atunci când permitem cel puțin k plus 2 stări.

Wheel.twin Wheel.lean 88

Cadranul și contorul de oprire sunt de acord la fiecare slot prin sfârșitul observațiilor. În următorul slot unul se întunecă și celălalt rămâne aprins.

Wheel.threshold Wheel.lean 104

Cu o limită de patru state, da în zilele trei și patru cade scurt. Văzând da prin ziua cinci este suficient.

Pagini · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Înainte · 81](book-3-3.md#81)

[Ghid de lectură](README.md) · [Citim împreună (5)](lessons.md) · [Pasaje din Biblie (66)](scripture.md) · [Întrebări biblice (265)](questions.md) · [Premise (144)](premises.md) · [Concluzii (49)](claims.md)
