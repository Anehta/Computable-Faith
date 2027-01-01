# Credo · 3 · Wewnętrzna struktura istnienia · 41–80

[Przewodnik po czytaniu](README.md) · [Czytajmy razem (5)](lessons.md) · [Pase Bibliczne (66)](scripture.md) · [Pytania biblijne (265)](questions.md) · [Przesłanki (144)](premises.md) · [Wnioski (49)](claims.md)

Polski · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Indeks językowy](../../LANGUAGES.md)

> Tekst zawiera tłumaczenie maszynowe i może zawierać błędy. Zanim podzielisz się tekstem lub użyjesz go podczas nauczania, porównaj go z oryginałem. Oznaczenie EN wskazuje fragmenty po angielsku.

Zachowano numerację stron oryginału. Schematy, wzory i doświadczenia można sprawdzić w oryginale.

Strony · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Jak mała może być pojedyncza maszyna?**

Teraz pytanie jest bardziej rygorystyczne niż w przykładzie wybierania. Obie przyszłości muszą używać jednej maszyny z tymi samymi krokami, światłem i tabelą stanów. Tylko punkt wyjścia może się różnić.

Nazwać ścieżkę stałym światłem po k ciemnych szczelinach A. Po tej samej przerwie, B również pozostaje oświetlony przez m szczelin, ale później staje się ciemny. K i m są dodatnie. Licz różne stany, które odwiedzają razem dwie ścieżki.

Tutaj mamy dwie odpowiedzi "nie", a następnie dwie odpowiedzi "tak". A potrzebuje co najmniej czterech stanów. B potrzebuje czterech dodatkowych miejsc, których nie może dzielić z A. Dopasowanie kolorów pokazuje tylko, że odczyty dnia są zgodne.

**Dlaczego mogą dzielić tak mało slotów?**

A ma k plus 2 różne stany od miejsca zerowego do pierwszego powrotu światła. B potrzebuje k plus m więcej od szczeliny zerowej przez szczelinę przed ostatnim obserwowanym światłem. Nawet stan początkowy nie może się wcześniej powtórzyć. W przeciwnym razie ciemna szczelina po starcie znajdowałaby się w oświetlonym odcinku.

Te dwa zestawy również nie mogą się nakładać. Różne ciemne otwory są różne odległości od pierwszego światła. Po otwarciu światła następuje ciemność, podczas gdy stałe światło nigdy nie jest. Jeśli te dwie ścieżki spotkałyby się w tym samym czasie, ich przyszłość zgadzałaby się na zawsze, a B nigdy już nie mógłby się pogrążyć.

Dodaj dwa zestawy szczelin, których nie możemy użyć ponownie. Daje to minimalną liczbę stanów dla jednej maszyny, aby pomieścić obie ścieżki.

<code dir="ltr">Dolna granica = (k + 2) + (k + m) = 2k + m + 2</code>

Z k i m razem 2 otrzymujemy 8. Wcześniejszy wynik 4 był dla pojedynczej ścieżki. Tutaj liczymy obie ścieżki w jednym systemie z dwoma możliwymi punktami wyjścia.

## 42

**Spróbuj prostą linię ośmiu komórek**

Czy osiem stanów wystarczy? Ustaw je w linii od lewej do prawej. Przesunąć się o jedno miejsce w prawo, gdy tylko to możliwe i pozostać na dalekim końcu, gdy już go osiągniesz.

A zaczyna się od 4 a B od 0. Odczyt pod każdym otworem jest ustalony. A dotarł do końca pierwszy. B przekroczy kolejny odcinek ciemności.

| Dzień | Zero | Jeden | Dwa | Trzy | Cztery | Pięć |
| --- | --- | --- | --- | --- | --- | --- |
| Pozycja A | 4 | 5 | 6 | 7 | 7 | 7 |
| Pozycja B | 0 | 1 | 2 | 3 | 4 | 5 |
| Światło dla A | Świeci | Nie świeci | Nie świeci | Świeci | Świeci | Świeci |
| Światło dla B | Świeci | Nie świeci | Nie świeci | Świeci | Świeci | Nie świeci |

**Gdzie dwa wskaźniki różnią się**

A zostaje na końcu od trzeciego dnia. W czwartym dniu B osiąga punkt wyjściowy A, wciąż zapalony. Krok później B dociera do pierwszego ciemnego miejsca A. B również w końcu zatrzyma się przy oświetlonej szczelinie, ale ten jeden ciemny dzień już zaprzecza temu, że od trzeciego dnia nigdy więcej nie będzie ciemno.

Czy po dwóch odmowach i dwóch odpowiedziach "tak" odpowiedź może pozostać na zawsze "tak"? Żeby dwa punkty wyjścia na jednej maszynie się nie zgadzały, siedmiu stanów jest za mało, a ośmiu wystarczy.

<code dir="ltr">Ograniczenie dwóch ścieżek do 7 stanów i niezgodność jest niemożliwa. Pozostawmy 8 i możemy napisać pełną tabelę.</code>

## 43

**Przypadek graniczny, myliliśmy się.**

Co jeśli ustalimy liczbę obserwowanych dni świetlnych na zero? Musimy zrobić coś więcej niż tylko zmienić formułę. To jest dokładnie miejsce, gdzie nasza pierwsza linii prostej nie działa.

W ostatnim projekcie B osiąga punkt początkowy A w ostatnim obserwowanym dniu światła. Ale jeśli nasze obserwacje zatrzymają się w dniu drugim, nie zobaczymy żadnego światła po przerwie. Przenoszenie B do oświetlonego punktu wyjścia A w tym dniu dałoby błędny odczyt ostatniego ciemnego szczeliny.

**Dodać dwa stany**

A jeszcze przechodzi przez cztery stany, światło, dwa ciemne szczeliny i stałe światło. Podaj B oddzielny światło startowe i ciemne miejsce oczekiwania. B wchodzi tam pierwszego dnia i może tam zostać drugiego dnia. Zostaw tam B na zawsze, a światło nigdy nie wróci. W innej wersji B wchodzi do pierwszego ciemnego miejsca A drugiego dnia i wychodzi dzień później niż A.

| Ostatnia obserwacja | Odczyty oświetlenia po odzyskaniu | Minimalna łączna liczba pozwalająca na dwie kontynuacje |
| --- | --- | --- |
| Dzień drugi | 0 | 6 stanów |
| Trzeci dzień | 1 | 7 stanów |
| Dzień czwarty | 2 | 8 stanów |

Dopóki nie zostanie zaobserwowane odzyskanie, B nie może dzielić swoich pierwszych dwóch pozycji z minimalnym zestawem, którego potrzebuje A. Wystarczą dwie dodatkowe pozycje.

<code dir="ltr">Kiedy m = 0, dolna granica jest k + 4. Używać 2k + m + 2 tylko wtedy, gdy m jest większe niż 0.</code>

Przy k równym 2, nawet zły wzór daje 6. Spróbuj trzydniowej przerwy i stara formuła daje 8, podczas gdy nowa konstrukcja potrzebuje tylko 7. Prawidłowa odpowiedź na jeden przykład wciąż wymaga dowodu.

## 44

**Co możemy zrekonstruować na podstawie kompletnego pamiętnika?**

Wyobraźmy sobie, że naprawdę mamy zapis z pierwszego dnia, rozciągający się nieskończenie daleko w przyszłość. Czy możemy teraz zidentyfikować pełny stan za każdym dniem?

Na każdy dzień wyciąć ten dzień i cały zapis, który następuje. Jeśli dwa takie odcinki pokrywają się od początku do końca, żaden test oparty na przyszłych odczytach tego światła nie może odróżnić tych dwóch momentów. Licz je jako jeden stan obserwowalny.

Czytaj ten sam kalendarz z różnych pozycji. Pierwsze cztery odrębne kontynuacje różnią się od siebie. Następnie widzimy tylko to samo nieprzerwane światło.

**Zbuduj maszynę z pamiętnika**

Traktuj każdą odrębną kontynuację jako stan. Przeczytaj światło z pierwszego wejścia i zrób krok, upuszczając to wejście. Zacznij od całego dziennika. Maszyna daje nam oryginalne odczyty dzień po dniu. Każdy stan jest dostępny, a dwa różne stany ostatecznie dają różne odczyty.

Usuń nieosiągalne stany z obu maszyn i połącz stany, których nigdy nie będziemy mogli odróżnić. Ten sam kompletny zapis daje unikalne dopasowanie wszystkich ich stanów.

<code dir="ltr">⇔ Dwie zmniejszone maszyny różnią się tylko zmianą nazwy</code>

Ukryte wewnętrzne różnice mogą pozostać. Najmniejsza maszyna z zapalonym światłem od trzeciego dnia ma dokładnie cztery stany. Zegar z liczbami całkowitymi daje ten sam kalendarz z nieskończenie wieloma stanami.

## 45

**Identyfikacja drugiej osoby z skończonego zapisu**

Połącz te dwa argumenty. Mamy trzech kandydatów. Niezależne informacje już zidentyfikowały pierwszą. Czy ciąg rekordów może pozostawić tylko jeden sposób, aby dopasować się do pozostałych dwóch?

**Wypróbuj działający przykład**

Załóżmy, że każda osoba odwiedzi co najwyżej cztery pełne stany. Druga rola wymaga światła w miejscu zerowym, dwóch ciemnych miejsc z rzędu i stałego światła po tym. Mamy tylko ograniczone odczyty poniżej.

| Kandydat | Zero | Jeden | Dwa | Trzy | Cztery | Pięć |
| --- | --- | --- | --- | --- | --- | --- |
| B | Świeci | Nie świeci | Nie świeci | Świeci | Świeci | Świeci |
| C | Świeci | Świeci | Świeci | Świeci | Świeci | Świeci |

B zaczyna się od zera na liczniku czterowymiarowym. C zaczyna się od prawej. Bs rekord spełnia próg na stronie 37. Próbki i górna granica już sugerują, że B pozostanie zapalony, więc nie musimy tego zakładać z góry. C nie przejdzie pierwszego dnia. B jest zatem jedynym kandydatem na drugie stanowisko.

Załóżmy, że granica stanu na każdej ścieżce jest poniżej sumy ciemnych dni i dni świetlnych, które widzieliśmy od tego czasu. Dokładnie jedna osoba przechodząca końcowy test jest wtedy równoznaczna z unikalnym pełnym dopasowaniem ról i kalendarzy.

<code dir="ltr">Pierwsza osoba jest znana, a druga jednoznacznie zidentyfikowana ⇒ Trzecia jest również określona</code>

**Trzymaj w zasięgu wzroku osobne pytanie**

Jeśli już wiemy dokładnie, że jedna osoba pasuje do całego kalendarza, możemy użyć granic na dwóch ścieżkach razem, aby zapytać, czy skończony zapis identyfikuje tę osobę. Nie możemy więc użyć tego argumentu, aby ustalić, że ktoś pasuje. Powyższy przykład działa bez zakładania, że ktoś pasuje.

Ten etap identyfikuje kandydata spełniającego określone warunki. Wciąż potrzebujemy powodów, dla których ten kalendarz opisuje Chrystusa i dowodów na związek z państwami w rzeczywistej historii.

## 46

**Porównanie z pozycją 8 poprzedniego tomu**

Dopiero teraz otwieramy wcześniejszy kod. Liczby pochodzą z wniosków z badań wyróżnionych w tym projekcie. Tutaj porównujemy tylko trójosobową strukturę w punkcie 8. Pełne wyznanie wymagałoby znacznie więcej.

Poprzedni tom zaczyna się od punktu, refleksji, która po zastosowaniu dwukrotnie powraca do miejsca, w którym się zaczęło, oraz operacji na parach. Każdy członek musi być osiągalny z punktu wyjścia przez te operacje. Tutaj wyprowadziliśmy tabelę niezależnie, wymagając, aby kolejność nie miała znaczenia i aby zmiana nazwy działała konsekwentnie.

**Jak daleko możemy dopasować dwa punkty początkowe?**

Reguły generowania struktury w poprzednim tomie implikują, że jej operacja parowania spełnia nasze tutaj wymagania. I odwrotnie, biorąc pod uwagę tabelę w tym tomie, wybierz dowolne dwa odrębne człony jako punkt wyjścia i jego odbicie. Możemy wtedy uzupełnić tę część wcześniejszej struktury. Mamy jeszcze wybór punktu wyjścia.

| Co obejmuje punkt 8? | Co może zrobić nowy dowód |
| --- | --- |
| Ojciec, Jezus i Duch Święty są odrębne i razem wyczerpują te trzy | Zaakceptuj wcześniejszą pozycję i weźmiemy tych trzech jako grupę. Gdy nazwiemy dwie osoby w tabeli, pozostałe są ustalone. |
| Trzy osoby dzielą jedną esencję | Wspólny zapis pozorów sam w sobie nie może wyjaśnić „esencji”. Musimy jeszcze wyprowadzić ten krok. |
| Konieczność i doskonałość tej esencji | Używają one również wcześniejszych odczytów konieczności i doskonałości. Sama nowa operacja pozostawia je otwarte. |

Nawet jeśli dopasujemy A do Ojca, B i C mogą zamienić się miejscami zachowując całą tabelę. Interpretacja wyniku parowania jako pochodzenia osoby dodaje znaczenia nieobecnego w tabeli.

## 47

**Którą kolumnę porównujemy dla pozycji 17?**

"Pan zmartwychwstał trzeciego dnia" to spowiedź z tematem, wydarzeniem i czasem. Aby dokonać dokładnego porównania, weź tylko jedną kolumnę ze starego modelu, zapis tego, czy ta sama osoba żyła zgodnie z jej ludzką naturą.

**Czego wymagał wcześniejszy model?**

W poprzedniej opowieści osoba jest martwa w dniu śmierci. Jeżeli w późniejszym dniu jest jeszcze żywa, to i następnego dnia jest żywa. Stosuj tę zasadę wielokrotnie, aby osiągnąć każdy następny dzień. Ta zasada ciągłości istniała już w wcześniejszym modelu.

W tym punkcie odczytu numer 17 umieszcza pierwszy zwrot dwa razy po dniu śmierci. Książka II sprawdziła, że odczyty z dnia śmierci są... nie, nie, tak, tak...

| Czas w nowym projekcie | Odpowiednia pozycja w poprzednim projekcie | Czytanie do porównania |
| --- | --- | --- |
| Wylot zerowy | Pierwotny zapis przed dniem zgonu | Nowy projekt wymaga również wstępnego "tak" |
| Sloty jeden i dwa | Dzień śmierci i następny dzień | Nie, nie. |
| Od slotu trzeciego wzwyż | Dwa dni po dniu zgonu i później | Zawsze tak |

Zapewnij "tak" w miejscu zerowym. Przyporządkowanie kalendarza, który spełnia wcześniejszy punkt 17, jest równoznaczne z pełnym wzorem tej książki: dwa dni "nie", a następnie "tak na zawsze".

<code dir="ltr">Wzorzec kalendarza tej książki ⇔ Pierwsze &quot;tak&quot; i codzienne dopasowanie do jakiegoś kalendarza spełniającego poprzedni punkt</code>

Wcześniejszy model ma również przykład, w którym wszystkie 31 elementów trzyma. Jego odpowiadająca mu kolumna pasuje również do slotu po slotzie. Porównanie obejmuje tylko jedną kolumnę i nie daje nam wyprowadzenia pozostałych trzydziestu pozycji z tej kolumny.

## 48

**Ustalenie liczby osób, ich tożsamości i kalendarza razem**

A co jeśli złożymy razem tyle dawnej struktury ile się da? Czy to zmusi do jednego wniosku? Dajcie temu podejściu szansę, przyznając mu wiele korzystnych warunków.

Weź dowolną grupę spełniającą wymagania parowania. Określić dwóch odrębnych członków A i B. Mamy teraz trzy osoby. Dopasuj A z pierwszą osobą w starym modelu. Każdy przestrzega tej samej odwracalnej reguły dla czasu i tego samego testu dla życia. Naprawiaj odczyty wszystkich przez drugi dzień.

**Zostaw tylko jedną ukrytą różnicę**

Zmień tylko początkowy przełącznik B pomiędzy dwoma przypadkami. Różnica w tym przełączniku pojawia się po raz pierwszy w rejestrze trzeciego dnia.

W przypadku, gdy późniejsze odczyty B mogą być prawdziwe, istnieje wzór spełniający wszystkie 31 wcześniejszych pozycji z unikalnym dopasowaniem do pierwszej tożsamości i kolumny kalendarza. Zmień stan początkowy i nikt nigdy nie powróci do życia. Jakkolwiek zmieniamy nazwy ludzi, żaden kalendarz nie pasuje do punktu 17.

Nawet z tą samą operacją trzech osób, jedną wspólną tożsamością, ustaloną regułą i testem, i tymi samymi obserwacjami do tej pory, więcej niż jeden wynik w trzecim dniu pozostaje możliwy.

<code dir="ltr">Jedna strona pasuje do wcześniejszego modelu. Po drugiej stronie żaden wybór nazwisk nie może zakończyć meczu.</code>

Przykłady te kwestionują jedynie twierdzenie, że wymienione obiekty narzucają wniosek. Jeśli niezależne dowody wskazują na początkową różnicę lub wykluczają kontynuację, musimy ponownie rozumować z tymi dowodami.

## 49

**Czy to wyklucza Chrystusa?**

Jeśli argument nie może udowodnić, że coś się wydarzyło, ten sam argument nie może nam powiedzieć, że to się nigdy nie wydarzyło.

**Powrót do najsłabszego punktu wyjścia**

Na początku przyznajemy, że coś istnieje. Świat z jednym punktem się kwalifikuje. Nawet jeśli dodamy codzienny krok, jedynym możliwym stanem jest ten sam codziennie. Z ustalonym testem, ten świat nie może nawet dać nam najpierw żywych, a później martwych.

Przypuśćmy światy z wieloma obiektami i czasem i znów mamy dwa kontynuacje na stronie 48. Oba mają obiekty i spełniają wiele silniejszych warunków. Te kontrprzykłady pokazują, że samo istnienie czegoś nie może rozstrzygnąć tej kolumny historycznego kalendarza.

**Które wnioskowania właściwie obaliliśmy**

| Krok, który się nie udał | Dlaczego się nie udało |
| --- | --- |
| Coś istnieje, więc jest pewien Pan. | Brakuje nam rozróżniającego powodu, by odróżnić konkretną osobę od przedmiotu. |
| Mają te same niezbędne właściwości, więc jest tylko jeden | Każda liczba osób może mieć ten sam zapis. |
| Są troje, więc zidentyfikowaliśmy Ojca, Syna i Ducha Świętego | Ani nie zinterpretowaliśmy operacji jako esencji, ani nie wykluczyliśmy zamiany tożsamości. |
| Żywy przez kilka dni, więc żywy na zawsze od teraz | Brakuje nam niezależnego powodu, by wykluczyć kolejne przerwanie później. |

Matematyka może wziąć pod uwagę dalsze dowody. Kiedy dowody dotyczą tego, co ktoś powiedział, kogo widział lub czy zapisy są niezależne, musimy powiedzieć, jak je uzyskaliśmy i sprawdziliśmy. Zostawimy te sprawy do tego czasu otwarte.

## 50

**Jak daleko zaprowadziły nas te trzy książki?**

Najbardziej użyteczną zmianą tutaj było stworzenie trzech oddzielnych pytań, które możemy przetestować. Czy coś jest możliwe? Czy musi się trzymać w każdym przypadku? Czy zidentyfikowaliśmy konkretną osobę?

| Etap | To co sprawdziliśmy | Jak odczytać liczbę |
| --- | --- | --- |
| Pierwsza książka | Dzielenie się wodą, świadectwem, argumentami z Pisma Świętego i wspólnym czytaniem. 31 wybranych wniosków może być zgodnych ze sobą w jednym wcześniejszym modelu. | 1 421 nazwanych wyników, już włącznie z 265 argumentów z Pisma Świętego. |
| Książka II | Zacznij od nowa z niepustą domeną. Co możemy ustalić bez nazwisk? Jak dodać czas i tożsamość oddzielnie? | 317 wyników w niezależnym projekcie i 20 porównań między książkami. |
| Księga III | Odzyskiwanie obiektów ze wszystkich operacji matematycznych. Sprawdź, kto może mieć wszystkie właściwości, co wymaga trzech osób, ograniczone obserwacje i jak dopasować tożsamości. | 314 wyników w niezależnym projekcie i 26 porównań między książkami. |

**Po co się opierać sumowaniu wszystkich liczb jako miernikowi osiągnięć?**

Niektóre dowody sprawdzają przeciwne kierunki tego samego stwierdzenia. Niektórzy podają przeciwprzykłady. Inni po prostu sprawdzają obliczenie dat. Ponowne użycie wcześniejszego twierdzenia w nowym porównaniu nie daje nam drugiego niezależnego dowodu historycznego.

Jeśli poprosimy o kompletną doktrynę wywodzącą się tylko z istnienia przynajmniej jednej rzeczy, nie zakładając żadnej chrześcijańskiej doktryny, to zarówno nowa liczba, jak i łączna liczba pozostaną równe zeru.

<code dir="ltr">Książka III wyjaśnia 340 wyników indywidualnie. Pełne doktryny wywodzące się z istnienia czegoś · 0.</code>

Aby sprawdzić konkretną zmianę, otwórz plik postępu badań w folderze głównym. Numery od strony 6 i dalej podążają za tym zapisem. Wpisy 18 i 19 podają konkretny przykład awarii i jej naprawy.

## 51

**Co dokładnie sprawdził Lean 4?**

Aby zapobiec temu, by stare pliki wsparły nowy argument, najpierw zkompilowaliśmy tom trzeci w pustym katalogu. Dopiero wtedy stworzyliśmy oddzielne środowisko dla pierwszych dwóch tomów i zestawiliśmy plik porównujący je.

**Trzy kontrole przy różnych pracach**

- Powtórz dowody. Jądro Lean 4.14.0 odtworzyło 616 bezpiecznych deklaracji w autonomicznym projekcie i 32 w porównaniu między książkami. Żadna z części nie dodała logicznego aksjomatu. Deklaracje zawierają definicje i wyniki potwierdzające, więc jest ich więcej niż odręcznie zapisanych twierdzeń.

- Sprawdź, czy błędy są wyłapywane. Dostarczyliśmy 18 celowo błędnych wyroków, w tym termin przesunięty o jeden slot. Wszystkie zostały odrzucone. Ich poprawione wersje wszystkie przeszły.

- Oblicz przykłady niezależnie. W innym programie umieszczono listę małych stolików jeden po drugim. Podążała za stanami do pierwszego powtórzenia, zanim zdecydowała się na późniejsze odczyty, a także sprawdziła 900 konstrukcji o różnej długości.

| Co wymieniliśmy | Zakres | Liczenie |
| --- | --- | --- |
| Niepuste zestawy możliwych sytuacji | Od jednego do czterech obiektów, z kimś w każdej scenie | 32,902 |
| Tabele, w których zamiana danych wejściowych zachowuje wynik | Od jednego do czterech obiektów, wymienionych najpierw, a następnie przetestowanych pod kątem zmiany nazwy | 1,049,314 |
| Kombinacje etapów, punktów wyjścia i odczytów | Od jednego do pięciu stanów, z 3 413 zasadami podejmowania kroku | 517,066 |

Nie dodaliśmy żadnych logicznych aksjomatów i nadal opieramy się na logicznym fundamencie Lean. Lista kontrolna pokazuje standardowe zależności, takie jak rozszerzalność propozycyjna, klasyczny wybór i typy dzielników. Musimy sami zdecydować, który kalendarz odpowiada prawdziwej historii.

W druku każda strona wymienia powiązane twierdzenia u stóp. W książce elektronicznej wybierz nazwę dla jej wyjaśnienia. Czytnik offline podaje również oryginalne warunki, dowód i linię w pliku źródłowym.

## 52

**Które pytanie powinniśmy prześledzić dalej?**

Jeśli to się naprawdę wydarzyło, jaka obserwacja różniłaby się od tego, co widzielibyśmy, gdyby to się nigdy nie wydarzyło? To pytanie zbliża nas do ostatniego kroku, a nie dodaje więcej idealnych właściwości do naszych założeń.

**Zmieniaj trzy luki w pytania, które możemy rozstrzygnąć dowodami.**

Kim jest ta osoba? Gdy już poznamy pierwszego, pozostałe dwa mogą jeszcze zamienić się miejscami. Jakie informacje stałyby się fałszywe, gdyby to zrobili? Wszystko, co pozostaje takie samo, nie może zidentyfikować drugiej osoby. Następnym razem moglibyśmy zacząć od tabeli niezależnie sprawdzalnych wskazówek do tożsamości.

Co czyni kogoś tą samą osobą? Dwie identyczne odpowiedzi mogą pochodzić od jednej osoby lub od kogoś, kto odpowiada za nich. Oddzielne ciało, pamięć, tożsamość i świadectwo, aby zobaczyć, jaką ciągłość pokazaliśmy. Poprzednia książka podała kontrprzykład dotyczący substytutu.

Dlaczego życie nigdy więcej nie zostanie przerwane? Ta książka daje wystarczająco silne ograniczenie liczby stanów. Jeśli nie mamy powodu, by myśleć, że rzeczywistość się z nim zgadza, poszukajmy innego prawa, które wyklucza dalsze zakłócenia. Potem sprawdź, czy to prawo po prostu powtarza "nigdy więcej nie umrze".

**Następnym razem zachowaj ten sam standard.**

Za każdym razem, gdy próbujemy nowego warunku, zapisz, skąd się wziął. Następnie zbuduj dwa przypadki tak podobne, jak to możliwe. Jeśli zachowują warunek i dają przeciwne wnioski, oszczędź przeciwprzykład. Jeśli to wykluczymy, sprawdźmy, czy przynajmniej jeden przypadek pozostaje możliwy.

Traktowanie wiary poważnie zaczyna się od zrobienia tego kroku. Co wynika z naszych założeń? Gdzie musimy zaufać świadkowi? Co pozostaje nieznane?

<code dir="ltr">Ta runda kończy się warunkami dotyczące struktury i dowodów. Identyfikacja rzeczywistej osoby nadal wymaga niezależnych podstaw.</code>

Indeks napisany prostym językiem zaczyna się na następnej stronie. Jeśli przyszedłeś po kłótnię, możesz tu zamknąć książkę.

## 53

**O czym mówi nam każdy dowód?**

Każde twierdzenie ma jednozdanie wyjaśnienia w języku chińskim. Aby sprawdzić jeden z nich, zajrzyj tutaj pod jego temat. Wybierając angielską nazwę w dolnej części strony, trafisz bezpośrednio na jej wyjaśnienie.

- [Zostawiając wszystko niezmienione i resetując wszystko · 54](book-3-2.md#54)

- [Jak czytać tabelę operacji · 55](book-3-2.md#55)

- [Rekonstrukcja świata wraz z każdym działaniem · 56](book-3-2.md#56)

- [Czy relacja może wskazywać w jednym kierunku? · 57](book-3-2.md#57)

- [Sama przemiana nazwy i arbitralne przekształcenia · 58](book-3-2.md#58)

- [Posiadając wszystkie właściwości, których nie można uniknąć · 59](book-3-2.md#59)

- [Skończona lista i nieskończony próg · 60](book-3-2.md#60)

- [Widzenie tego samego koloru i rozpoznawanie tej samej osoby · 61](book-3-2.md#61)

- [Warunek, aby nigdy nie być nieobecnym · 62](book-3-2.md#62)

- [Koszt testowania wspólnej zależności · 63](book-3-2.md#63)

- [Dlaczego dwa wejścia implikują trzecią osobę? · 64](book-3-2.md#64)

- [Praca wstecz od trzech osób do operacji · 65](book-3-2.md#65)

- [Co jeśli możemy zwrócić listę? · 66](book-3-2.md#66)

- [Możemy podać nazwiska tych trzech osób? · 67](book-3-2.md#67)

- [Dbanie o siebie i troska o wszystkich · 68](book-3-2.md#68)

- [Dowolna liczba osób wydających zaproszenia · 69](book-3-2.md#69)

- [Łączenie odpowiedzi wszystkich · 70](book-3-2.md#70)

- [Szukam jednej osoby w odpowiedziach · 71](book-3-2.md#71)

- [Transkrypcja i numeracja wewnętrzna · 72](book-3-2.md#72)

- [Nagrywanie każdej akcji · 73](book-3-2.md#73)

- [Jakakolwiek liczba dni w ustalonym tempie · 74](book-3-2.md#74)

- [Przesuwanie czasu jeden krok po drugim · 75](book-3-2.md#75)

- [Pojawiając się ponownie i znów znikając · 76](book-3-2.md#76)

- [Stan w ostatnim dniu przerwy · 77](book-3-2.md#77)

- [Liczenie stanów kompletnych · 78](book-3-2.md#78)

- [Co ograniczona próbka może nam powiedzieć o przyszłości? · 79](book-3-2.md#79)

- [Obracająca się tarcza i licznik, który się zatrzymuje · 80](book-3-2.md#80)

- [Wykluczanie próbek niemożliwych · 81](book-3-3.md#81)

- [Zegar z liczbą całkowitą możemy uruchomić wstecz · 82](book-3-3.md#82)

- [Ukryte informacje na początku · 83](book-3-3.md#83)

- [Dolna granica dwóch połączonych ścieżek · 84](book-3-3.md#84)

- [Czy ta sama maszyna może pomieścić dwie przyszłości? · 85](book-3-3.md#85)

- [Kiedy jeszcze nie widzimy pojedynczego odzyskania · 86](book-3-3.md#86)

- [Każde czytanie od teraz · 87](book-3-3.md#87)

- [W jaki sposób możemy wyeliminować różnice, których nie widzimy? · 88](book-3-3.md#88)

- [Jaką wskazówkę co do tożsamości może nam dać kalendarz? · 89](book-3-3.md#89)

- [Oryginalna operacja w poprzednim tomie i pozycji 8 · 90](book-3-3.md#90)

- [Codzienne odczyty w punkcie 17 · 91](book-3-3.md#91)

- [Porównanie tożsamości i kalendarza razem · 92](book-3-3.md#92)

Każda pozycja odniesienia podsumowuje punkt dowodu w jednym zdaniu. Czasami trzeba przeczytać warunki na górze strony. Aby uzyskać pełne informacje o obiektach i kodzie źródłowym, otwórz sekcję dowodów w czytniku offline. Liczba obok nazwy pliku to wiersz w kodzie źródłowym.

## 54

**Zostawiając wszystko niezmienione i resetując wszystko**

Pozwól każdej funkcji matematycznej od zestawu do samego siebie. Pierwsze trzy wyniki wyjaśniają dopasowanie dwukierunkowe. Następnie pytamy, które operacje możemy rozpoznać po tym, jak łączą się w sekwencji.

Iso.injective Change.lean 31

Zmiana nazwy, którą możemy cofnąć w obu kierunkach, nigdy nie nadaje różnym obiektom tej samej nazwy.

Iso.onto Change.lean 35

Każde nowe imię ma swoje stare imię. Żadne imię nie pozostaje bez właściciela.

Iso.same Change.lean 39

Jeśli dwa odwracalne dopasowania zgadzają się w każdym punkcie do przodu, muszą też zgadzać się na powrót.

Change.identity\_only Change.lean 61

Dokładnie jedna operacja pozostawia wynik niezmieniony, gdy jest umieszczona przed lub po każdej operacji.

Change.center Change.lean 65

Ze wszystkich funkcji od zestawu do samego siebie, tylko tożsamość może wymieniać się miejscami z każdą operacją w sekwencji.

Change.erases Change.lean 73

Wysyłanie każdego wejścia w to samo miejsce usuwa efekt czegokolwiek zrobionego w poprzednim kroku.

Change.represented Change.lean 75

Dla operacji, która wymazuje każdy poprzedni krok, jeden wejście mówi nam każdy wyjście.

Change.reset\_inj Change.lean 78

Wysyłanie wszystkiego do jednego miejsca i wysyłanie wszystkiego w inne miejsce to dwie różne operacje.

## 55

**Jak czytać tabelę operacji**

Zastosowanie jednej operacji po drugiej nazywa się kompozycją. Tutaj musimy odróżnić pusty świat od świata zawierającego co najmniej jeden obiekt.

Change.points Change.lean 80

Dopóki istnieje obiekt, każda operacja, która całkowicie usuwa poprzedni krok, odpowiada unikalnemu przeznaczeniu.

Change.composition Change.lean 88

Wyślij wszystko do A, a potem wykonaj operację. Cel jest tam, gdzie ta operacja wysyła A.

Change.determined Change.lean 90

Jeśli dwie operacje są zgodne po każdym zresetowaniu, są to ta sama operacja.

Change.closed Change.lean 99

W świecie niepróżnym resety tworzą niepróżną grupę operacji. Umieszczenie jakiejkolwiek operacji przed lub po resetowaniu nadal daje reset.

Change.least Change.lean 105

Każdy niepusty zestaw operacji, który pozostaje zamknięty podczas dodawania jakiejkolwiek operacji przed lub po jej członkach, zawiera wszystkie resety.

Change.exceptional Change.lean 112

W pustym świecie nawet operacja tożsamości wymazuje każdy poprzedni krok, ale nie możemy znaleźć celu.

Change.collision Change.lean 117

Pusty świat i świat z tylko jednym obiektem mają pasujące tabele operacji, ale ich obiekty nie mogą być sparowane jeden do jednego.

## 56

**Rekonstrukcja świata wraz z każdym działaniem**

Obie tabele muszą być zgodne w poszczególnych pozycjach i zachować ich skład. Wyjątkowość dotyczy tego konkretnego dopasowania pomiędzy tabelami.

Recover.reverse Recover.lean 15

Jeśli dopasowanie operacji do przodu zachowuje kompozycję, dopasowanie ich do tyłu również ją zachowuje.

Recover.carries Recover.lean 22

Operacja, która usuwa każdy poprzedni krok w jednej tabeli, utrzymuje tę zdolność w tabeli pasującej.

Recover.transports Recover.lean 30

Przetłumacz reset do innej tabeli i spróbuj dowolnego wejścia, aby odczytać jego nowe przeznaczenie.

Recover.decoder\_left Recover.lean 34

Przetłumacz cel resetu do drugiej tabeli i z powrotem. Odzyskamy oryginalny przedmiot.

Recover.acts Recover.lean 44

Dopasowanie, które odzyskujemy z resetów, zgadza się nawet z tym, co każda operacja robi z każdym obiektem.

Recover.unique Recover.lean 50

Jeśli dwa sposoby sparowania obiektów wyjaśniają to samo dopasowanie pomiędzy tabelami operacji, dwa sparowania muszą się zgadzać.

Recover.reconstruction Recover.lean 59

Kiedy obie strony są niepuste, każda para operacji, która zachowuje kompozycję, pochodzi dokładnie z jednej pary obiektów.

Recover.lifting Recover.lean 70

Biorąc pod uwagę pary obiektów, przetłumaczyć z powrotem do starej nazwy, wykonać operację i przetłumaczyć do przodu. To daje odpowiednią tabelę operacji.

Recover.forced Recover.lean 78

Gdy dopasujemy, jak każda operacja działa na każdy obiekt, przekład pomiędzy tabelami jest ustalony.

Recover. exact\_correspondence Recover.lean 86

Dla dwóch niepustych światów dane tłumaczenie operacji zachowuje kompozycję dokładnie wtedy, gdy pochodzi z unikalnej zmiany nazwy obiektów.

## 57

**Czy relacja może wskazywać w jednym kierunku?**

Wymagaj, aby relacja pozostała niezmieniona przy każdej zmianie nazwy jeden-do-jednego. Tutaj nie mamy stałego punktu wyjścia, który musi pozostać na swoim miejscu.

Symmetry.swap Symmetry.lean 8

Wybierz dwa dowolne obiekty. Możemy zamienić tylko ich nazwiska i zachować wszystkie inne nazwiska.

Symmetry.pair Symmetry.lean 23

Weź dowolne dwie uporządkowane pary, z których każda zawiera różne przedmioty. Możemy jednocześnie dopasować pierwszego do pierwszego i drugiego do drugiego.

Symmetry.equal\_cases Symmetry.lean 40

Relacja niezmieniona przez zmianę nazwy daje tę samą odpowiedź, gdy porównujemy obiekt z samym sobą.

Symmetry.distinct\_cases Symmetry.lean 45

Zgodnie z tą samą zasadą, kiedy te dwa końce się różnią, otrzymujemy tę samą odpowiedź, niezależnie od tego, którą parę wybierzemy.

Symmetry.classification Symmetry.lean 50

Relacja binarna niezmieniona przez przemianę nazwy ma dokładnie cztery możliwe formy. Może ona obowiązywać dla żadnych par, dla równych par, dla różnych par lub dla wszystkich par.

Symmetry.mirror Symmetry.lean 80

Dla relacji binarnej niezależnej od nazw, odwrócenie porządku dwóch obiektów zachowuje prawdę relacji.

Symmetry.no\_strict Symmetry.lean 84

Załóżmy, że relacja nigdy nie może trwać odwrotnie, gdy trwa do przodu. Jeśli każda zmiana nazwy ją zachowa, to nic nie da.

Symmetry.no\_favorite Symmetry.lean 88

Obiekt pozostaje na swoim miejscu pod każdą zmianą nazwy dokładnie wtedy, gdy każdy obiekt jest równy temu obiektowi.

## 58

**Sama przemiana nazwy i arbitralne przekształcenia**

Pierwsze cztery wyniki dotyczą zmiany nazw w jednym świecie. Kolejne cztery wymagają zgody, gdy tworzymy listy i grupujemy ludzi w dowolnej kolejności, nawet w grupach o różnej wielkości.

Intrinsic.table\_bound Intrinsic.lean 15

Nawet jeśli możemy skonsultować całą tablicę operacji, pozostają tylko cztery rodzaje relacji między resetowanymi miejscami przeznaczenia, gdy nazwy na tabeli nie otrzymują preferencji.

Intrinsic.choices Intrinsic.lean 25

Funkcja z zestawu do samego siebie, która respektuje każdą zmianę nazwy, albo zostawia wszystko na swoim miejscu, albo wysyła każdy obiekt do swojego unikalnego drugiego.

Intrinsic.two\_only Intrinsic.lean 47

Jeśli każdy obiekt ma dokładnie jedno miejsce przeznaczenia inne niż on sam, to od dowolnego punktu cały zestaw składa się z tego punktu i jego partnera.

Intrinsic.flip\_example Intrinsic.lean 54

Odwracanie prawdziwych i fałszywych komut z każdą zmianą nazwy, ale nie musi komutować z każdą funkcją z zestawu do samego siebie.

Pick.impartial Pick.lean 13

Pozwól też na zmianę pozycji wejściowych, a jedyne listy, które zostaną, to pusta lista, wszyscy wymienieni lub wszyscy w grupie.

Pick.projection Pick.lean 34

W każdej niepustej grupie wybór dokładnie jednej osoby w sposób respektujący każdą fuzję jest równoznaczny z kopiowaniem określonej stałej pozycji.

Pick.no\_slot Pick.lean 60

Jeżeli wynik musi być unikatowy, wszystkie pozycje równe i reguła zgodna z połączeniem, może istnieć tylko jedna pozycja wejściowa.

Pick.unpointed Pick.lean 67

Bez żadnych pozycji wejściowych, żaden taki sposób wyboru jednej osoby nie działa dla wszystkich niepustej grupy.

## 59

**Posiadając wszystkie właściwości, których nie można uniknąć**

„Nieuniknione” oznacza tylko, że w każdej scenie coś ma właściwość. Możemy przetestować każdą właściwość, nawet taką, która wyklucza konkretnego kandydata.

Bearer.excludes Bearer.lean 23

Z kimś w każdej scenie, "zawsze możemy znaleźć kogoś innego" nie działa dokładnie wtedy, gdy jest scena z tą osobą samą.

Bearer.characterization Bearer.lean 36

Obiekt ma wszystkie właściwości, które ma ktoś w każdej scenie, jeśli i tylko jeśli istnieje scena, w której tylko on jest obecny.

Bearer.fixed\_iff Bearer.lean 43

Bycie zawsze obecnym i posiadanie wszystkich nieuniknionych właściwości wymaga, aby osoba pojawiła się w każdej scenie i pojawiła się sama w co najmniej jednej.

Bearer.one Bearer.lean 47

Kiedy ktoś jest zawsze obecny i ma wszystkie nieuniknione właściwości, każda inna osoba zawsze obecna musi być tą samą osobą.

Bearer.unique Bearer.lean 51

Posiadanie dokładnie jednej takiej osoby jest równoznaczne z tym, że ktoś nigdy nie jest nieobecny i jest w stanie pojawić się sam na scenie.

Bearer.interchange Bearer.lean 59

Możemy połączyć dowolną kolekcję nieuniknionych właściwości w każdej scenie dokładnie wtedy, gdy każda scena zawiera kogoś, kto może pojawić się sam.

Bearer.conjunction Bearer.lean 69

Jeśli możemy połączyć dowolną liczbę nieuniknionych właściwości jednocześnie, z pewnością możemy połączyć dowolne dwa.

Bearer.uniform Bearer.lean 74

Posiadanie jednego unikalnego stałego nośnika jest równoznaczne z posiadaniem obiektu, którego właściwości są dokładnie właściwościami nieuniknionymi.

## 60

**Skończona lista i nieskończony próg**

Scena może mieć wiele obiektów. Pytanie brzmi, czy jeden obiekt w każdej scenie może spotkać całą listę na raz.

Conjunction.finite\_list Conjunction.lean 10

Jeśli każda scena jest niepusta i możemy połączyć dowolne dwie nieuniknione właściwości, możemy również połączyć dowolną listę skończoną.

Conjunction.finite\_scene Conjunction.lean 29

W scenie z skończoną liczbą kandydatów, możliwość łączenia właściwości w parach pozwala nam znaleźć jednego kandydata, który ma wszystkie właściwości naraz.

Conjunction. finite\_equivalence Conjunction.lean 53

Jeśli każda scena ma skończony, niepusty obsada, łączenie dowolnych dwóch właściwości jest równoważne do łączenia dowolnej liczby z nich.

Conjunction.filled Conjunction.lean 67

Kontrprzykład pozwala tylko na sceny zawierające dowolnie duże liczby naturalne. Każda taka scena jest rzeczywiście niepusta.

Conjunction.eventually Conjunction.lean 72

W tym przykładzie właściwość należy do kogoś w każdej scenie dokładnie wtedy, gdy każda liczba powyżej pewnego progu ma ją.

Conjunction.jointly Conjunction.lean 89

Możemy przejść dwa progi razem, więc każde dwa takie właściwości mogą być spełnione jednocześnie.

Conjunction.none\_all Conjunction.lean 95

Dla każdej liczby kandydatów istnieje próg, którego nie udaje się wyczyścić, że ktoś zawsze wyczyści.

Conjunction.finite\_only Conjunction.lean 101

Zasada łączenia dwóch właściwości może obowiązywać nawet wtedy, gdy łączenie wszystkich właściwości jest błędne.

## 61

**Widzenie tego samego koloru i rozpoznawanie tej samej osoby**

Jeżeli pytania zależą wyłącznie od koloru odznaki, wszyscy obecni mogą podać tylko jeden rodzaj odczytu. Później na tej stronie pozwolimy na wszystkie niepuste listy.

Resolution.image Resolution.lean 14

Gdy widoczny jest tylko jeden odczyt, pytanie o ten odczyt daje taki sam wynik jak pytanie o obiekt, który wyprodukował odczyt.

Resolution.class\_only Resolution.lean 24

Posiadanie wszystkich widocznych nieuniknionych właściwości jest równoznaczne z istnieniem sceny, w której wszyscy obecni dają ten sam odczyt co ten obiekt.

Resolution.recovers Resolution.lean 39

Jeżeli odczyty odróżniają dwie osoby, testy oparte na odczytach są równie skuteczne jak bezpośrednie testy osób.

Resolution.blurred Resolution.lean 49

Dwie osoby zawsze pojawiają się razem z odznakami tego samego koloru. Obydwa spełniają warunki wynikające z koloru, ale żadne z nich nie posiada wszystkich nieuniknionych cech jednostki.

Resolution.bare Resolution.lean 64

Pozwól na każdą niepuste listę. Ktoś na każdej liście posiadający nieruchomość oznacza, że każdy ją ma.

Resolution.everybody Resolution.lean 74

Gdy wszystkie niepuste listy są dozwolone, każdy obiekt ma wszystkie nieuniknione właściwości.

Resolution. unavoidable\_person Resolution.lean 76

Kiedy wszystkie niepuste listy są dozwolone, ktoś nigdy nie jest nieobecny dokładnie wtedy, gdy nie ma nikogo innego.

Resolution.no\_name Resolution.lean 85

Biorąc pod uwagę przynajmniej jedną scenę do sprawdzenia, własność niezmieniona przez każdą zmianę nazwy, którą ktoś ma w każdej scenie, musi należeć do wszystkich.

## 62

**Warunek, aby nigdy nie być nieobecnym**

Tutaj A zależy od B oznacza tylko to, że B jest obecne zawsze, gdy jest A. Kiedy zestaw występów ściśle rośnie, nowa osoba pojawia się w co najmniej jednej dodatkowej scenie.

Support.chain Support.lean 19

Jeśli A nie może być obecne bez B, a B nie może być obecne Bez C, to A nie może być obecny bez C.

Support.profiles Support.lean 22

Dwoje ludzi zależy od siebie w ich występach dokładnie wtedy, gdy ich zapisy zgadzają się scena po scenie.

Support.ground Support.lean 29

Z kimś w każdej scenie, ludzie, od których każdy zależy są dokładnie tymi, którzy są obecni w każdej scenie.

Support.prevailing Support.lean 36

Jeśli każda para ma wspólną zależność, ludzie, których zestawy nie mogą być powiększone, są dokładnie tymi, od których wszyscy zależą.

Support.climb\_from Support.lean 44

Jeśli zestaw pozorów każdego obiektu może być ściśle powiększony, możemy zacząć od dowolnego obiektu i zbudować niekończący się łańcuch wznoszący.

Support.either Support.lean 50

Biorąc pod uwagę współzależność dla każdej pary, albo ktoś nigdy nie przegapi sceny, albo możemy zacząć od wybranego obiektu i rozszerzyć zestaw występów na zawsze.

Support.criterion Support.lean 62

Biorąc pod uwagę kandydata, brak pustych scen i niekończące się powiększanie, ktoś zawsze jest obecny dokładnie wtedy, gdy każda para ma wspólną zależność.

Support.one\_profile Support.lean 73

Kiedy ktoś jest zawsze obecny, istnieje tylko jeden wzorzec wyglądu wspólny dla wszystkich takich ludzi.

Support.individuals Support.lean 80

Biorąc pod uwagę kogoś, kto jest zawsze obecny, wyjątkowość wymaga również, aby dwaj członkowie tej grupy byli identyczni.

Support.collapse Support.lean 89

Załóżmy, że ktoś nigdy nie przegapi sceny. Ich obecność gwarantuje obecność wszystkich dokładnie wtedy, gdy wszyscy są zawsze obecni.

## 63

**Koszt testowania wspólnej zależności**

Pierwsze dwa wyniki pytają, które listy zachowują wszystkie zależności. Następnie podajemy kontrprzykłady i budujemy model, w którym dowolna liczba osób dzieli jeden zapis występów.

Scenes.generated Scenes.lean 13

Nowe listy, które zachowują każdą regułę w formie "jeśli A jest obecne, B jest obecne", są dokładnie tymi, które powstają poprzez wzięcie wspólnych członków zestawów scen, a następnie połączenie uzyskanych grup.

Scenes.robust Scenes.lean 25

Z kimś w każdej scenie, każdy zawsze obecny również pojawia się na każdej niepustej nowej liście, która zachowuje oryginalne zależności.

Scenes.unbounded Scenes.lean 34

W każdej scenie niech pojawią się liczby powyżej jej progu. Każda para ma wspólną zależność, a jednak zestawy pozorów mogą rosnąć wiecznie i nikt nie jest zawsze obecny.

Scenes.separated Scenes.lean 49

Pozwól, by dwie osoby pojawiły się pojedynczo. Nieskończony wzrost jest niemożliwy, ale nie ma współzależności.

Scenes.common Scenes.lean 63

Wybierz dowolną grupę ludzi i utrzymuj ich obecność. Dodaj jednego odwiedzającego. Oba dodatkowe warunki nadal obowiązują.

Scenes.exact\_copies Scenes.lean 83

W tych przykładach ludzie zawsze obecni pasują do wybranej grupy jeden do jednego, niezależnie od grupy.

## 64

**Dlaczego dwa wejścia implikują trzecią osobę?**

Za każdym razem wracaj jedną osobę z tej samej grupy. Zamiana danych wejściowych zachowuje odpowiedź, a zmiana nazwy wszystkich jeden do jednego odpowiednio zmienia odpowiedź. Operacja nikogo z góry nie wyróżnia.

Pairing.neither Pairing.lean 22

Jeśli kolejność i nazwy nie dają żadnej korzyści zgodnie z zasadą, zamiana dwóch różnych danych wejściowych pokazuje, że żaden z danych wejściowych nie może być odpowiedzią.

Pairing.no\_fourth Pairing.lean 34

Jeśli odpowiedź jest poza dwoma wejściami, każdy kandydat poza nimi musi być równy tej odpowiedzi.

Pairing.trio Pairing.lean 41

Dwa odrębne wejścia wraz z wyjściem już wykazują całą grupę, która spełnia zasady.

Pairing.size Pairing.lean 50

Biorąc pod uwagę dwa odrębne obiekty i operację, która respektuje zamianę i przemianę nazwy w ten sposób, istnieją dokładnie trzy obiekty.

Pairing.diagonal Pairing.lean 54

Wprowadź ten sam obiekt dwa razy i jedynym możliwym wynikiem jest ten sam obiekt.

Pairing.value Pairing.lean 61

Dla równych wejść zwraca wejście. Dla odrębnych wejść powrót jednej osoby pozostałej.

Pairing.determined Pairing.lean 66

W tej samej grupie co najwyżej jedna operacja o jednej wartości może spełnić oba wymagania.

Pairing.recovers Pairing.lean 74

Sparuj jedno wejście z pierwszą odpowiedzią, a odzyskamy drugie oryginalne wejście.

Pairing.nonassoc Pairing.lean 81

W przypadku więcej niż jednej osoby, zmiana nawiasów w sekwencji operacji może zmienić odpowiedź poprzez zmianę pary, którą użyjemy jako pierwszą.

Pairing.no\_anchor Pairing.lean 89

Nawet jeśli zmiana nazwy musi zachować pełną tabelę operacji, nadal możemy przenieść każdą osobę, którą nazwiemy z wyprzedzeniem.

## 65

**Praca wstecz od trzech osób do operacji**

Teraz pracuj wstecz. Przy więcej niż jednej osobie wymaganie istnienia tej operacji jest logicznie równoznaczne z wymaganiem trzech osób.

Cardinal.transport Cardinal.lean 9

Jeśli trzy różne osoby tworzą całą grupę, nadal mają po każdej zmianie nazwy jeden do jednego.

Cardinal.any\_pair Cardinal.lean 19

W grupie trzech osób, wybierz dwie osoby. Zawsze możemy dostarczyć trzeciego.

Cardinal.answer Cardinal.lean 25

Z trzema osobami reguła "oddaj dane wejściowe, jeśli obie osoby się zgadzają, w przeciwnym razie oddaj pozostałą osobę" zawsze ma unikalną odpowiedź.

Cardinal.construct Cardinal.lean 38

Grupa dokładnie trzech zawsze przyznaje się do wyjątkowej operacji, która ignoruje porządek i nie daje preferencji nazwom.

Cardinal.exact\_three Cardinal.lean 59

Gdy jest więcej niż jedna osoba, istnienie takiej operacji jest równoznaczne z istnieniem dokładnie trzech.

Cardinal.unrestricted Cardinal.lean 62

Włącz nawet pustą grupę. Unikalna operacja tego rodzaju istnieje dokładnie wtedy, gdy jest co najwyżej jeden członek lub dokładnie trzy.

Cardinal.few\_names Cardinal.lean 74

Użyj blank, no i yes do zbudowania przykładu z dokładnie trzema możliwościami.

Cardinal.not\_two Cardinal.lean 78

Żadna operacja o jednej wartości na grupie składającej się tylko z dwóch osób nie spełnia obu wymagań.

Cardinal.independent Cardinal.lean 85

Przy dwóch osobach możemy spełnić oba wymagania oddzielnie, ale żadna operacja nie spełnia obu wymagań.

Cardinal.actual\_model Cardinal.lean 89

Konkretny model ma wspólne zależności, bez niekończącego się wzrostu, trzy osoby zawsze obecne i unikalną operację tego rodzaju.

Cardinal.single\_profile Cardinal.lean 100

Jeśli więcej niż jedna osoba jest zawsze obecna i operacja istnieje, otrzymujemy jeden wzór pojawiania się z trzema osobami dzielącymi go. Ludzie pozostają różni.

## 66

**Co jeśli możemy zwrócić listę?**

Lista może zawierać kilka osób. Zachować wymagania dotyczące arbitralnej zmiany nazwy i wymiany dwóch wejść. Na końcu będziemy musieli ponownie dokonać wyboru.

Options.inclusive Options.lean 14

Jeśli możemy wymienić oba wejścia jako odpowiedź, nie możemy nadać preferencji nazwom ani porządkowi w grupie dowolnego rozmiaru.

Options.inputs Options.lean 19

Dla danej pary lista, która respektuje zamiany i zmiany nazw, musi zawierać oba wejścia lub żadne z nich.

Options.outsiders Options.lean 25

Dla tej samej pary wejściowej lista musi również zawierać wszystkie inne osoby lub żadną z nich.

Options.four Options.lean 31

Każda para pozwala zatem tylko na cztery formy listy, nikt, dwa wejścia, wszyscy inni lub wszyscy.

Options.single Options.lean 57

Jeśli lista fair dla każdej pary wejściowej ma dokładnie jedną osobę, możemy odzyskać operację o jednej wartości, która spełnia obie reguły.

Options.no\_input\_only Options.lean 66

Jeśli jest więcej niż jedna osoba, operacja nie zawsze może wybrać odpowiedź z dwóch danych wejściowych.

Options.no\_enlarging Options.lean 71

Jeśli istnieje już kilka osób i jest możliwa ta operacja z jednym wyborem, dodanie jednego nowego obiektu uniemożliwia spełnienie tych samych wymagań.

## 67

**Możemy podać nazwiska tych trzech osób?**

Wiedza o tym, kto wypełnia każdą z dwóch ról, idzie dalej niż identyfikacja tylko pierwszej z góry. Operacja na parach nie może samodzielnie dostarczyć drugiej tożsamości.

Names.labels Names.lean 13

Możemy dopasować uporządkowaną listę trzech osób jeden do jednego za pomocą trzech różnych symboli.

Names.match\_three Names.lean 35

Biorąc pod uwagę pełną, uporządkowaną listę po trzy na każdej stronie, istnieje tylko jeden sposób na sparowanie ich w kolejności.

Names.two\_anchors Names.lean 45

Po dopasowaniu dwóch odrębnych nazwisk w każdej z dwóch grup po trzech, trzecia nazwa i cała tabela dopasowania są ustalone.

Names.one\_anchor Names.lean 59

Jeśli dopasujemy tylko pierwsze imię, mamy dwa różne sposoby dopasowania pozostałych.

Names.operation\_natural Names.lean 67

Każde sparowanie jeden do jednego między grupami spełniającymi reguły automatycznie zachowuje operację.

Names.order\_matters Names.lean 75

Nawet jeśli operacja musi zostać zachowana, ustalenie pierwszej osoby pozostawia dwie pary, które nie zgadzają się co do drugiej.

## 68

**Dbanie o siebie i troska o wszystkich**

Nasz dodatkowy warunek wymaga tego samego wyniku, czy gromadzimy ludzi przed sporządzeniem listy, czy najpierw sporządzamy listę, a następnie łączymy grupy. Dostanie się na listę jest jedną ilustracją związku.

Scope.renames Scope.lean 20

Jeśli tworzenie list zgadza się z każdym sposobem łączenia grup, prosta zmiana nazw również zachowuje regułę.

Scope.test Scope.lean 25

Połóż osobę, o której mowa, w jednej grupie, a resztę w innej. To sprawdza członkostwo na liście, używając tylko dwóch grup.

Scope.other Scope.lean 38

Kiedy osoba, która jest rozważana, różni się od tej, która sporządza listę, każda grupa wydaje taki sam wyrok, jak jeden test dwóch osób.

Scope.two\_to\_one Scope.lean 43

Jeśli można wybrać inną osobę, połączenie tej osoby z osobą tworzącą listę musi umieścić ich własną grupę na liście.

Scope.self Scope.lean 54

Przykład dwóch osób mówi nam, czy ktoś włączy siebie. Nawet grupa z jedną osobą podąża za tym samym osądem.

Scope.universal Scope.lean 70

Jeśli listy zawsze się zgadzają po połączeniu, wybór kogoś innego nawet raz zmusza regułę do wyboru wszystkich w każdej grupie.

Scope.classification Scope.lean 78

Dokładnie trzy rodzaje reguły działają pod każdym połączeniem. Wybrać nikogo, wybrać tylko siebie lub wybrać wszystkich.

Scope.selfish Scope.lean 100

Wyliczanie samego siebie przechodzi wszystkie testy grupujące i nadal zostawia kogoś w grupie dwóch.

Scope.others\_fail Scope.lean 104

Wymienianie tylko innych osób nie daje preferencji nazwom, ale łączenie nazw może zmienić wybrane grupy.

## 69

**Dowolna liczba osób wydających zaproszenia**

Może być nieskończenie wiele pozycji wejściowych lub żadnych. Jedna osoba może zajmować kilka. Nawet jeśli liczba osób się zmienia, listy muszą się zgadzać przed i po pogrupowaniu.

Lists.unnamed Lists.lean 20

Weźmy dwa obiekty, które nie mają nazwisk. Jeśli jeden zostanie wybrany, drugi też.

Lists.extra\_copies Lists.lean 29

W badaniu z oddzielną etykietą w każdej pozycji, jeśli wybrany zostanie dodatkowy obiekt, wybrana zostanie dowolna liczba dodatkowych obiektów.

Lists.generic Lists.lean 40

Aby sprawdzić, która pozycja wejściowa zostanie skopiowana, jedna anonimowa osoba do porównania działa równie dobrze jak każda liczba.

Lists.formula Lists.lean 58

Możemy zrekonstruować listę na podstawie dwóch faktów. Czy wliczamy nieznaną osobę? Które pozycje wejściowe skopiować?

Lists.classification Lists.lean 78

Sposób wyliczania osób, który działa z każdą grupą, albo zawsze wybiera wszystkich, albo kopiuje tylko stały zestaw pozycji.

Lists.no\_accidental\_extra Lists.lean 96

Zasada wybiera kogoś, kto nigdy nie został nazwany przynajmniej w jednym przypadku dokładnie wtedy, gdy zawsze wybiera wszystkich.

Lists.unique\_positions Lists.lean 107

Jeśli reguła zawsze kopuje stały zestaw pozycji wejściowych, możemy zidentyfikować ten zestaw unikalnie.

## 70

**Łączenie odpowiedzi wszystkich**

Powtórzenie sprawozdania tego samego rodzaju pozostawia decyzję bez zmian. Głosowanie "tak" lub "nie" musi również respektować jednomyślne porozumienie w grupie niepustej.

Judgment.range\_test Judgment.lean 13

Wyrok nie uwzględnia powtarzających się doniesień dokładnie wtedy, gdy zależy tylko od tego, które odrębne doniesienia występują.

Judgment.mixed Judgment.lean 40

Zawsze, gdy niektórzy głosują na tak, a inni na nie, łączenie powtórzeń redukuje sprawę do jednego tak i jednego nie.

Judgment.signs Judgment.lean 54

Przekazanie jednogłośnego zatwierdzenia i odrzucenie jednogłośnego sprzeciwu już stawiają próg gdzieś pomiędzy jednym tak i wszystkim mówiąc tak.

Judgment.classification Judgment.lean 68

Jeśli przejdzie jedno tak i jedno nie, wystarczy jedno tak. Jeśli przegrają, przechodzi tylko jednogłośne tak.

Judgment.alternatives Judgment.lean 85

We wszystkich niepustych grupach te dwa warunki pozostawiają tylko te dwa sposoby podejmowania decyzji.

Judgment.some\_rule Judgment.lean 92

Przechodzenie, gdy ktokolwiek mówi tak, szanuje zarówno jednomyślność, jak i łączenie powtórzeń. Jeden głos w każdą stronę przechodzi.

Judgment.all\_rule Judgment.lean 103

Wymaganie od wszystkich, by powiedzieli "tak", spełnia również oba te wymagania. Każdy przegrywa jednym głosem.

Judgment. reversal\_impossible Judgment.lean 114

Nie możemy wymagać od ogólnej odpowiedzi odwrócenia, gdy wszystkie indywidualne odpowiedzi odwracają się i jednocześnie swobodnie łączą powtarzane raporty.

## 71

**Szukam jednej osoby w odpowiedziach**

Tutaj zezwalamy na dowolne pytanie prawdziwe lub fałszywe dotyczące obiektu. W „Czy przynajmniej jedna się trzyma?” lista alternatyw może mieć dowolną długość.

Answer.order Answer.lean 18

Konsekwentne odpowiedzi na każde "przynajmniej jedno" pytanie wymagają akceptacji wszystkiego, co wynika z akceptowanego przez nas twierdzenia.

Answer.pinpoint Answer.lean 33

Akceptuj „to jest A” i szanuj negację i implikację. Każda odpowiedź zgadza się wtedy z pytaniem bezpośrednio o właściwości A.

Answer.identifiable Answer.lean 43

Jeśli jeden pełny zestaw odpowiedzi reprezentuje zarówno A, jak i B, muszą to być te same obiekty.

Answer.exact\_point Answer.lean 46

Zgodnie z regułami negacji i implikacji, odpowiedź twierdząca na pytanie wymieniające tylko jedną osobę jest równoznaczna z jednoznaczną identyfikacją reprezentowanej osoby.

Answer.coverage Answer.lean 54

Spójność z negacją i arbitralnymi pytaniami "przynajmniej jedno" zmusza do odpowiedzi "tak" na co najmniej jedno pytanie o pojedynczą osobę.

Answer.representation Answer.lean 64

Spełnienie tych dwóch wymagań dotyczących odpowiedzi jest równoznaczne z posiadaniem dokładnie jednego obiektu, którego właściwości zgadzają się z każdą odpowiedzią.

Answer.no\_privilege Answer.lean 75

Jeśli potrzebujemy również każdej zmiany nazwy, aby zachować te odpowiedzi, musi być dokładnie jeden obiekt. Twierdzenie odwrotne również jest prawdziwe.

Answer.diagonal Answer.lean 89

Przypisz każdemu obiektowi tylko jedno pytanie o "tak" lub "nie". Zadaj każde pytanie o własny obiekt i odwróć odpowiedź. To daje pytanie brakujące z listy.

## 72

**Transkrypcja i numeracja wewnętrzna**

Pierwsze cztery wyniki rozszerzają odpowiedzi "tak" lub "nie" na dowolne odczyty. Następne siedem sprawdza ile pytań możemy umieścić w tabeli, która daje każdemu obiektowi numer pytania.

Readout.recode\_iff Readout.lean 13

Sposób przekazywania odczytów respektuje wszystkie późniejsze konwersje dokładnie wtedy, gdy każdy punkt odbioru zawsze pobiera swoją wartość z jednego stałego źródła.

Readout.reports Readout.lean 26

Sposób przekazywania odpowiedzi "tak" lub "nie" respektuje negację i każde "przynajmniej jedno" pytanie dokładnie wtedy, gdy pochodzi ono z unikalnej tabeli źródeł.

Readout.extend Readout.lean 39

Taka zasada dotycząca odpowiedzi "tak" lub "nie" rozciąga się wyłącznie na zasadę dotyczącą wszystkich rodzajów odczytów, która respektuje konwersję.

Readout.reverse\_comp Readout.lean 63

Raport przechodzi od A do B, a następnie do C. Aby prześledzić odczyt z powrotem do jego źródła, zacznij od C, wróć przez B i zakończ na A.

Inside.fixed Inside.lean 13

Zadaj każde pytanie o własny przedmiot i zmieniaj odpowiedzi według tej samej zasady. Jeżeli w tabeli znajduje się również pytanie, które z tego wynika, reguła musi pozostawić przynajmniej jedną odpowiedź bez zmian.

Inside.smaller Inside.lean 18

Jeśli zasada zmienia każdą odpowiedź, pytanie, które tworzymy z własnych wpisów tabeli przy użyciu tej reguły, musi brakować.

Inside.two\_answers Inside.lean 24

Przy dwóch różnych możliwych odpowiedziach jeden numer pytania na przedmiot nie może obejmować wszystkich pytań.

Inside.capacity Inside.lean 35

Biorąc pod uwagę obiekty, które możemy ponumerować, wewnętrzna tabela tego rodzaju może wymienić wszystkie pytania dokładnie wtedy, gdy wszystkie możliwe odpowiedzi są identyczne.

Inside.cannot\_close Inside.lean 44

Załóżmy, że wewnętrzna tabela zawiera listę wszystkich pytań w klasie zamkniętej pod negatywą. Pytanie złożone przez zadawanie każdej pozycji o jej własny numer nie może również należeć do tej klasy.

Inside.self\_allowed Inside.lean 53

Każdy może zapytać: "Czy to ja?" Trudność wynika z próby dopasowania wszystkich możliwych pytań do tabeli.

Inside.outside Inside.lean 56

Pozwólmy, by same pytania służyły jako zewnętrzne etykiety, a każde pytanie ma etykietę.

## 73

**Nagrywanie każdej akcji**

Zasada ta musi mieć zastosowanie do każdego systemu z punktem wyjścia i działaniami. Tłumaczenie zachowujące działania musi zachować wynik. W kodzie ostatnia akcja jest na początku listy.

Word.commutes Word.lean 25

Jeśli tłumaczenie zachowuje to, co robi każda akcja, tłumaczenie po dowolnej sekwencji akcji również daje dopasowany wynik.

Word.universal Word.lean 31

Wyślij pusty zapis do punktu wyjścia i uszanuj każdą akcję. To jednoznacznie określa, jak przetłumaczyć każdą sekwencję na stan.

Word.remembers Word.lean 39

Na maszynie, która tylko rejestruje akcje, każda sekwencja z pustego zapisu pozostawia tę sekwencję w pliku.

Word.read Word.lean 44

Jeśli powszechna metoda po prostu wykonuje sekwencję akcji, wypróbowanie jej raz na rejestratorze ujawnia sekwencję.

Word.action Word.lean 47

Zasada, która respektuje wszystkie działania zachowujące tłumaczenie, jest równoznaczna z wykonaniem unikalnej, ustalonej, skończonej sekwencji działań.

Word.every\_word Word.lean 58

Każda skończona sekwencja ustalona z wyprzedzeniem naprawdę działa konsekwentnie w różnych maszynach.

Word.rename Word.lean 64

Przemiana nazwy działań w rejestratorze i powstająca sekwencja następuje po zmianie nazwy wpisów.

Word.only\_silence Word.lean 69

Przy co najmniej dwóch rodzajach akcji, wspólna zasada, która szanuje tłumaczenia, a także nie faworyzuje nazwy akcji, może wykonywać tylko pustą sekwencję.

Word.no\_labels Word.lean 82

Kiedy nie ma żadnych rodzajów działań, konsekwentna metoda po prostu zostawia nas w punkcie wyjścia.

## 74

**Jakakolwiek liczba dni w ustalonym tempie**

Pierwsze pięć wyników dotyczy tego, czy jeden sposób wyboru czasu może działać wszędzie. Następne pięć naprawi maszynę i punkt wyjścia. Odczyty zależą tylko od stanu całkowitego, ale możemy zmieniać test.

Policy.clock Policy.lean 13

Spróbuj zegarka liczenia liczb naturalnych raz. Wykazuje unikalną stałą liczbę kroków dla każdej reguły, która respektuje wszystkie tłumaczenia zachowujące kroki.

Policy.all\_numbers Policy.lean 23

Każda stała, nieujemna liczba cała kroków spełnia ten wymóg spójności.

Policy.not\_forced Policy.lean 27

Nazwij dowolną liczbę kroków. Inna spójna reguła może wykonywać inną liczbę kroków.

Policy.double Policy.lean 36

Przejdź od dodawania jednego do dodawania dwóch. Zaczynając od zera i wykonując taką samą liczbę kroków, otrzymujemy teraz dwa razy większy wynik.

Policy.neutral\_pace Policy.lean 43

Jeśli nawet połączenie dwóch kroków w jeden musi zachować wynik tej samej reguły, może ona tylko zwrócić punkt wyjścia.

Trace.test Trace.lean 20

Test stały może wygenerować kompletny zapis, jeśli i tylko jeśli każda wizyta w danym stanie kompletnym daje tę samą odpowiedź.

Trace.unrestricted Trace.lean 30

Jedna ścieżka może obsługiwać dowolny zapis odczytów dokładnie wtedy, gdy odwiedza inny stan kompletny każdego dnia.

Trace.single Trace.lean 43

Biorąc pod uwagę regułę i ścieżkę, wcześniejsze obserwacje ustalają odczyt dokładnie wtedy, gdy już zaobserwowaliśmy stan tego dnia.

Trace.future Trace.lean 63

Po obserwacji przez szczelinę k, znamy wszystkie odczyty dokładnie, kiedy następna szczelina powróci do pełnego stanu, który widzieliśmy wcześniej.

Trace.reachable\_known Trace.lean 79

Dwa testy tworzą ten sam kompletny zapis dokładnie wtedy, gdy zgadzają się co do każdego stanu, który faktycznie odwiedził.

## 75

**Przesuwanie czasu jeden krok po drugim**

Możemy stosować tę samą zasadę wielokrotnie. Powtórzenie oznacza ponowne pojawienie się kompletnego stanu. Powrót do początku oznacza, że stan ten jest w miejscu zerowym.

Step.add Step.lean 17

Zrób jeden krok, a potem kolejny. Dotarliśmy do tego samego punktu, co ich łączna liczba kroków od samego początku.

Step.move Step.lean 22

Z dwóch identycznych stanów kompletnych, wykonując tę samą liczbę kolejnych kroków, nadal uzyskuje się identyczne wyniki.

Step.push Step.lean 26

Tłumaczenie, które zachowuje jeden krok, zachowuje również wynik dowolnej liczby kolejnych kroków od początku.

Step.count Step.lean 32

Zacznij od zera i dodawaj za każdym razem jeden. Odczyt jest równy liczbie wykonanych kroków.

Step.injective Step.lean 37

Jeśli jeden krok nigdy nie łączy odrębnych stanów, żadna skończona liczba kroków też ich nie łączy.

Step.forward Step.lean 42

Jeśli kompletny stan powraca, każdy stan osiągnięty później wzdłuż tej ścieżki powraca również.

Step.no\_early\_repeat Step.lean 50

Jeśli stan w szczelinie k nigdy nie powraca, ani ta szczelina, ani żadna wcześniejsza szczelina nie może mieć swojego stanu powracającego później.

Step.cycle Step.lean 58

Kiedy jeden krok nigdy nie łączy stanów, powtórzenie w dowolnym miejscu na ścieżce jest równoważne z powrotem do stanu początkowego.

Step.far Step.lean 68

Jeśli stan początkowy powróci raz, powróci po jakimkolwiek wyznaczonym przez nas terminie.

Step.rare Step.lean 77

Kiedy jeden krok nigdy nie łączy stanów, stan w wybranym czasie nigdy nie powracający oznacza dokładnie, że cała ścieżka jest wolna od powtórzeń.

## 76

**Pojawiając się ponownie i znów znikając**

Zacznij od "tak", a potem "nie" od szczeliny 1 do szczeliny k. Za każdym razem, gdy wynik wymaga, aby zapis był możliwy, należy wyraźnie określić ten warunek.

Again.earliest Again.lean 24

Z początkową odpowiedzią "tak" i k "nie" w rzędzie, żaden z tych k slotów nie może mieć stanu początkowego.

Again.minimal Again.lean 31

Tak długo, jak stan początkowy pozostanie w odstępie podczas przerwy, mówiąc "tak" tylko w stanie początkowym odtwarza rekord.

Again.admissible Again.lean 33

Początkowa odpowiedź "tak", po której następuje k odpowiedzi "nie", jest możliwa dokładnie wtedy, gdy maszyna unika stanu początkowego podczas tego odcinka.

Again.at\_time Again.lean 38

Biorąc pod uwagę ten zapis, każdy dozwolony test mówi "tak" w określonym czasie, dokładnie wtedy, gdy maszyna jest w stanie początkowym.

Again.infinitely Again.lean 47

Jeśli stan wyjściowy daje tak i powtarza się, pojawi się późniejsze tak bez względu na to, jak długo będziemy czekać.

Again.weak Again.lean 52

Biorąc pod uwagę możliwy zapis przerwy, każde dozwolone badanie musi ponownie odpowiedzieć "tak" dokładnie wtedy, gdy powraca stan początkowy.

Again.often\_iff Again.lean 60

Zgodnie z tym samym założeniem warunki gwarantujące kolejne "tak" gwarantują również późniejsze "tak" po jakimkolwiek terminie.

Again.after\_loss Again.lean 65

Każdy test, który zaczyna się od "tak" i nie daje ani jednego kroku później, musi ponownie powiedzieć "tak" dokładnie wtedy, gdy powtarza się stan początkowy.

Again.relapse Again.lean 75

Jeżeli przerwanie trwa co najmniej jeden okres i powtarza się stan początkowy, po każdym terminie również powtarza się brak odpowiedzi.

Again.incompatible Again.lean 85

Jeśli "nie" może wystąpić po każdym terminie, nie ma czasu, od którego odpowiedź pozostanie "tak" na zawsze.

Again.no\_law Again.lean 90

Sama reguła i ewentualne przerwanie pozytywnej długości nie mogą zmusić każdego ustalonego testu, by ostatecznie powiedział "tak" na zawsze.

Again.split Again.lean 97

Albo wszystkie dozwolone testy mówią "tak" wielokrotnie, nie pozostając "tak", albo niektóre dozwolone testy nigdy więcej nie mówią "tak".

## 77

**Stan w ostatnim dniu przerwy**

Czytaj nie od gniazda 1 przez gniazdo k i tak na zawsze potem. Dla dodatniego k stan przy ostatnim no określa, czy odczyt ten jest możliwy.

Restoration.unpack Restoration.lean 14

Kalendarz, który zaczyna się od "tak", przerywa się na kilka szczelin, a następnie pozostaje "tak", ma zarówno przerwę, jak i ewentualną ciągłość.

Restoration.forbid Restoration.lean 21

Jeśli stałe "tak" w końcu nastąpi po przerwie, kompletny stan jego końcowego miejsca nie może nigdy powrócić.

Restoration.optimistic Restoration.lean 32

Jeśli ten ostatni stan nigdy nie powróci, wyklucz wszystkie stany odwiedzone podczas przerwania. Wtedy każdy slot od następnego wzwyż daje tak.

Restoration.pessimistic Restoration.lean 44

Pod tym samym warunkiem, pozwalając tylko początkowy stan liczyć jako tak daje kalendarz z tylko jednym tak w miejscu zerowym.

Restoration.criterion Restoration.lean 54

Po co najmniej jednym kolejnym nie, stałe odzyskanie w określonym dniu jest możliwe dokładnie wtedy, gdy ostateczny stan przerwy nigdy nie powraca.

Restoration.eventual Restoration.lean 60

Jeśli część czytania ostatecznie odzyska trwałe po przerwie, istnieje czytanie, które odzyskuje trwałe, gdy tylko przerwa się zakończy.

Restoration.alternatives Restoration.lean 67

Zawsze, gdy możliwe jest uzyskanie stałego odzysku, ta sama zasada pozwala również na kolejny odczyt, który po przerwie nigdy więcej nie mówi "tak".

Restoration. never\_compelled Restoration.lean 76

Biorąc pod uwagę ewentualną przerwę, sama zasada nie może sprawić, że każde odczyty zostaną odzyskane na stałe natychmiast po tym.

Restoration.all\_lengths Restoration.lean 81

Jeśli jeden krok nigdy nie łączy stanów i jeden zapis trwałego odzysku po pozytywnej przerwie jest możliwy, to każdy zapis jest możliwy.

Restoration.shorter Restoration.lean 85

Jeśli po dłuższej przerwie możliwe jest trwałe odzyskanie, inny odczyt może również wywołać krótszą przerwę.

Restoration.boundary Restoration.lean 89

Przy przerwie o długości zerowej, pojedynczy punkt stacjonarny może dać stałe "tak". Nie potrzebujemy już ostatniego stanu, żeby trzymać się z daleka.

## 78

**Liczenie stanów kompletnych**

Licz tylko odrębne stany rzeczywiście osiągalne z wybranego punktu wyjścia. Identyczne odczyty mogą pochodzić z różnych stanów w różnych dniach.

Size.count\_bound Size.lean 14

Lista zawierająca sekwencję odrębnych stanów musi być co najmniej tak długa, jak ta sekwencja.

Size.segment Size.lean 28

Jeśli stany w odcinku ścieżki są wszystkie odrębne, każda górna granica liczby dla całej ścieżki musi wynosić co najmniej długość tego odcinka.

Size.grow Size.lean 35

Ważna górna granica liczby stanów pozostaje ważna, jeśli ją zwiększymy.

Size.collision Size.lean 39

Jeśli maksymalnie n stanów można osiągnąć, co najmniej dwa przedziały od zera do n już dzielą stan.

Size.forced\_cycle Size.lean 47

Przy ograniczonej liczbie stanów osiągalnych i bez łączenia się w jednym kroku, stan początkowy musi powtarzać się.

Size.two\_signs Size.lean 51

W takim skończonym systemie, gdy "tak" ustępuje miejsca "nie", oba odczyty powtarzają się poza przyszłą datą.

Size.minimum Size.lean 57

Stałe odzyskanie po przerwaniu k kolejnych szczelin wymaga co najmniej k plus 2 stanów kompletnych.

Size.merging Size.lean 61

Jeśli skończone liczby stanów osiągalnych wytwarzają stałe odzyskiwanie, funkcja krokowa nie może być jedna do jednej na całej przestrzeni stanu.

Size.autonomous\_cover Size.lean 68

Jeśli szczelina j powtórzy wcześniejszy stan, żaden nowy stan nigdy nie pojawi się później. Widzimy najwyżej j stanów w całości.

Size.exact\_cap Size.lean 81

Granica n obejmuje wszystkie możliwe do osiągnięcia stany, jeśli i tylko jeśli jakiś stan powtarza się już w pierwszych n plus 1 szczelinach.

## 79

**Co ograniczona próbka może nam powiedzieć o przyszłości?**

Niech k liczy kolejne odpowiedzi "nie" i m kolejne odpowiedzi "tak", które widzieliśmy później. O ile nie powiemy inaczej, widzieliśmy już przynajmniej jedno "tak" po przerwaniu.

Window.from\_forever Window.lean 15

Jeśli początkowa odpowiedź brzmi tak i każdy slot po przerwie daje tak, cały kalendarz spełnia docelowy wzorzec.

Window.across Window.lean 27

Kiedy widzimy odzysk, pełny stan w dowolnym miejscu przerwy różni się od każdego późniejszego stanu w próbce.

Window.loop Window.lean 42

Jeśli stan kompletny powtarza się podczas biegu odpowiedzi "tak" po odzyskaniu, odpowiedź pozostanie "tak" na zawsze.

Window.cost Window.lean 58

Po k kolejnych odpowiedzi "nie", po których następuje m kolejnych odpowiedzi "tak", późniejsze "nie" wymaga co najmniej k plus m pełnych stanów.

Window.guarantee Window.lean 66

Biorąc pod uwagę pozytywny odcinek obserwowanego odzysku, górna granica ściśle poniżej k plus m gwarantuje trwały odzysk.

Window.universal Window.lean 70

Ta ścisła nierówność działa dla każdej maszyny, którą zdefiniowaliśmy. Nie potrzebujemy schematu przewodów dla żadnej konkretnej maszyny.

Window.three\_observations Window.lean 73

Z maksymalnie czterema stanami, dwa dni "nie" i "tak" od trzeciego do piątego dnia gwarantują "tak" na zawsze.

## 80

**Obracająca się tarcza i licznik, który się zatrzymuje**

Jeden przykład idzie ciemno ponownie tuż po zakończeniu próbki. Druga pozostaje zapalona później. Pokazują one granice, jak długo musimy oglądać i ile stanów potrzebujemy, aby wyprodukować rekord.

Wheel.position Wheel.lean 14

Pokrętło przesuwa się o jedną pozycję do przodu. Podziel całkowitą liczbę kroków przez liczbę pozycji, a reszta powie nam, gdzie jesteśmy.

Wheel.wheel\_size Wheel.lean 21

Pokrętło o dodatniej liczbie pozycji odwiedza je wszystkie. Wszelkie ograniczenia obejmujące go muszą być co najmniej liczbą pozycji.

Wheel.sample Wheel.lean 32

Pokrętło z tylko k plus m pozycji może dać początkowe tak, a następnie k nie odpowiedzi, a następnie m tak odpowiedzi.

Wheel.fails\_next Wheel.lean 48

Następnego dnia po ostatnim znanym "tak" ten wybiórek wraca do "nie".

Wheel.sharp Wheel.lean 54

W przypadku dodatnich k i m próba gwarantuje "tak" od tego momentu dla wszystkich dozwolonych maszyn dokładnie wtedy, gdy górna granica jest niższa niż k plus m.

Wheel.stops Wheel.lean 64

Inny licznik przesuwa się o jedną pozycję i zatrzymuje się na zawsze w pozycji k plus 1.

Wheel.lasts Wheel.lean 71

Ten licznik zatrzymania tworzy cały rekord dokładnie k ciemnych szczelin, po których następuje "tak na zawsze".

Wheel.hold\_size Wheel.lean 78

Zaczynanie od zera i zatrzymanie się na końcu zajmuje tylko k plus 2 stany na całej drodze.

Wheel.attainable Wheel.lean 81

Przynajmniej jedna ciemna szczelina jest przykładem stałego odzysku dokładnie wtedy, gdy dopuszczamy co najmniej k plus 2 stanów.

Wheel.twin Wheel.lean 88

Tarcza i licznik zatrzymujący się zgadzają się przy każdym gnieździe poprzez koniec obserwacji. W następnym gnieździe jeden ciemnieje, a drugi pozostaje oświetlony.

Wheel.threshold Wheel.lean 104

Przy limicie czterech stanów, tak w dniu trzecim i czwartym nie wystarcza. Widząc tak przez dzień piąty wystarczy.

Strony · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Dalej · 81](book-3-3.md#81)

[Przewodnik po czytaniu](README.md) · [Czytajmy razem (5)](lessons.md) · [Pase Bibliczne (66)](scripture.md) · [Pytania biblijne (265)](questions.md) · [Przesłanki (144)](premises.md) · [Wnioski (49)](claims.md)
