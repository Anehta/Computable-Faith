# Credo · 2 · Od istnienia do Chrystusa? · 41–72

[Przewodnik po czytaniu](README.md) · [Czytajmy razem (5)](lessons.md) · [Pase Bibliczne (66)](scripture.md) · [Pytania biblijne (265)](questions.md) · [Przesłanki (144)](premises.md) · [Wnioski (49)](claims.md)

Polski · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Indeks językowy](../../LANGUAGES.md)

> Tekst zawiera tłumaczenie maszynowe i może zawierać błędy. Zanim podzielisz się tekstem lub użyjesz go podczas nauczania, porównaj go z oryginałem. Oznaczenie EN wskazuje fragmenty po angielsku.

Zachowano numerację stron oryginału. Schematy, wzory i doświadczenia można sprawdzić w oryginale.

Strony · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Jak powiedzieć „przynajmniej tylu”?**

Najpierw upewnijmy się, że możemy policzyć wymaganą liczbę obiektów. Następnie zestaw mniejsze pytania w tabeli z odpowiedziami według liczb.

Equality.fill\_depth Spectrum.lean 43

Poproszenie kolejno o więcej odrębnych obiektów dodaje taką samą liczbę zagnieżdżonych kwantifikatorów.

Equality.makes\_space Spectrum.lean 50

Gdy znajdziemy określoną liczbę różnych obiektów, żadna krótsza lista nie może ich wszystkich zawierać.

Equality.fill\_correct Spectrum.lean 64

Biorąc pod uwagę kilka różnych obiektów w ręku, możemy znaleźć wymaganą liczbę świeżych dokładnie wtedy, gdy całkowita pojemność wystarczy.

Equality.atLeast\_correct Spectrum.lean 85

Zdanie, które napisaliśmy dla "przynajmniej tyle" naprawdę wyraża dolną granicę liczby.

Equality.capacity Spectrum.lean 88

Pokój z ustaloną liczbą miejsc może pomieścić grupę dokładnie wtedy, gdy liczba osób nie jest większa niż liczba miejsc.

Equality.sharp Spectrum.lean 98

Aby sprawdzić, czy jest jeszcze przynajmniej jeden obiekt, zatrzymanie jednego krótkiego daje niewłaściwą odpowiedź. Ogólnie rzecz biorąc, nie możemy obniżyć granicy czeku.

Equality.word\_ok Spectrum.lean 109

Pisanie programu "tak" lub "nie" jako logicznego zdania zachowuje odpowiedź.

Equality.yes\_branch Spectrum.lean 112

W przypadku spełnienia tego warunku potrzebna jest tylko pierwsza z dwóch odpowiedzi.

Equality.no\_branch Spectrum.lean 117

Kiedy warunek się nie spełni, potrzebujemy tylko drugiej odpowiedzi.

## 42

**Które pytania wykraczają poza sam język?**

Używamy tylko logiki pierwszego rzędu, równości i zmiennych bez dalszego znaczenia. Dodawanie nazwisk, kolorów czy związków wymaga nowych badań.

Equality.profile\_correct Spectrum.lean 126

Odpowiedzi na każdą liczbę zamienić w sekwencję pytań. W przypadku każdej liczby przekraczającej wybrany limit należy ponownie użyć ostatecznej odpowiedzi.

Equality.profile\_depth Spectrum.lean 140

Pytania o liczebniki pozostają w wybranym limicie na zagnieżdżeniu.

Equality.sizes\_only Spectrum.lean 153

W języku z samą równością każde zdanie bez otwartych zmiennych może być zastąpione kombinacją progów liczby. To działa w skończonych i nieskończonych domenach.

Equality.spectra Spectrum.lean 165

Wymienić wartości prawdy dla każdego rozmiaru zaczynając od zera. Zdania używające tylko równości wyrażają dokładnie listy, które ostatecznie przestają się zmieniać.

Equality.formula\_fixed Spectrum.lean 189

Pozostało tylko jedno miejsce, by zidentyfikować przedmiot, a bez dodatkowych nazwisk lub krewnych, przemiana nazwy wszystko zachowuje osąd.

Equality. formulas\_cannot\_name Spectrum.lean 193

Jeśli wzór tego rodzaju wybiera dokładnie jeden obiekt, nie może być dwóch różnych obiektów na początku.

Equality.no\_parity Spectrum.lean 197

Żadne pojedyncze zdanie używające tylko równości nie może sprawdzić, czy rozmiar jest parzny dla każdego dodatniego skończonego rozmiaru.

Equality.nat\_room Spectrum.lean 205

Niezależnie od tego, ile miejsc określimy, istnieje wystarczająco dużo odrębnych liczb naturalnych, aby je wypełnić.

Equality.no\_finiteness Spectrum.lean 209

Każde zdanie używające samej równości, które jest prawdziwe w każdej skończonej niepustej dziedzinie, jest również prawdziwe w nieskończonej dziedzinie wszystkich liczb naturalnych.

## 43

**Istniejąca tu i istniejąca wszędzie**

Konieczność jest zawsze względna do możliwości, do których się przyznajemy. Znalezienie czegoś tutaj nie daje nam prawa do założenia, że każdy przypadek jest niepusty.

Possibility.unavoidable Possibility.lean 21

Kiedy każda rzecz musi przyjść ze wszystkim, czego potrzebuje, przypadek jest niepusty dokładnie wtedy, gdy obecne jest wspólne źródło.

Possibility.necessary\_iff Possibility.lean 25

Kiedy wszystkie zależności są przestrzegane, wspólne źródło jest obecne w każdym przypadku dokładnie wtedy, gdy każdy przypadek jest niepusty.

Possibility. one\_necessary\_source Possibility.lean 30

Połącz trzy zasady dla wspólnego źródła z dwoma warunkami na każdym świecie. Każdy świat nie jest pusty i zawiera wszystko, czego potrzebują jego członkowie. Wówczas jedno jedyne źródło jest obecne wszędzie.

Possibility. path\_characterization Possibility.lean 42

Każda lista, która respektuje zależności i zawiera A musi zawierać B dokładnie wtedy, gdy możemy śledzić zależności od A do B.

Possibility. robust\_necessity Possibility.lean 46

Spośród wszystkich niepustych list, które uwzględniają zależności, tylko wspólne źródło jest niezbędne dla każdej listy.

Possibility. no\_modal\_shortcut Possibility.lean 59

Nawet z czymś tutaj i unikalnym źródłem w diagramie, dopuszczenie jednej pustej listy wyklucza obecność czegokolwiek wszędzie.

Possibility.shifting Possibility.lean 69

A i B na zmianę. Ktoś jest zawsze obecny, ale nikt nie jest obecny za każdym razem.

Possibility. common\_by\_omission Possibility.lean 82

Załóżmy, że żadna lista nie jest pusta, możemy połączyć braki z dowolnych dwóch list, a jedna lista jest skończona. Przynajmniej jedna osoba nigdy nie jest nieobecna.

Possibility.endless\_loss Possibility.lean 106

Nie przestawaj podnosić początkowego punktu z listy liczb całkowitych. Każda lista nie jest pusta i możemy ją zawężać. Ostatecznie każda liczba całkowita wypada.

Possibility. indistinguishable\_doubles Possibility.lean 114

Dwoje ludzi może zawsze pojawiać się razem, nawet jeśli wszystkie reguły obowiązują. Sama stała obecność pozostawia wyjątkowość otwartą.

## 44

**Jeśli ludzie są obecni razem, dlaczego ich liczba jest nadal niepewna?**

Zmniejszenie listy na tyle, na ile to możliwe, pokazuje tylko, że wszyscy pozostali są zawsze obecni. Wciąż musimy zapytać, czy można odróżnić dwie rzeczy.

Presence.minimum Presence.lean 23

Jeśli możemy połączyć nieobecności i mieć jedną skończoną listę, jakaś lista zawiera dokładnie ludzi, którzy są zawsze obecni.

Presence.iff\_minimum Presence.lean 49

Biorąc pod uwagę jedną skończoną listę, możemy połączyć dowolne dwa zestawy nieobecności dokładnie wtedy, gdy istnieje lista zawierająca wszystkie i tylko osoby zawsze obecne.

Presence.unique\_pattern Presence.lean 55

Warunki określone w wykazach gwarantują, że zawsze jest obecna co najmniej jedna osoba. Wszyscy tacy ludzie mają ten sam wzorzec wyglądu.

Presence.unique\_bearer Presence.lean 61

Wymaganie listy, która oddziela każdą parę odrębnych osób daje nam dalszą gwarancję, że tylko jedna osoba jest zawsze obecna.

Presence.joint\_room Presence.lean 72

W przykładzie, w którym jedna osoba jest opcjonalna, a wszystkie inne są zawsze obecne, możemy zachować nieobecności z dwóch list jednocześnie.

Presence.necessary\_room Presence.lean 80

W tym przykładzie wszyscy oprócz opcjonalnej osoby są zawsze obecni.

Presence.mem\_enum Presence.lean 92

Skończona lista liczb, którą generujemy, zawiera wszystkie liczby w określonym zakresie.

Presence.any\_size Presence.lean 103

Każda dodatnia liczba całkowita może być dokładną liczbą ludzi zawsze obecnych. Nawet jeśli listy się różnią, ci ludzie mogą mieć wspólny wzór wyglądu.

## 45

**Jak indywidualne zależności tworzą ścieżkę?**

Tutaj śledzimy strzałki od wyników do warunków. Kończenie każdej ścieżki, ponowne połączenie gałęzi i połączenie schematu rozwiązuje każdy inny problem.

Path.one Dependence.lean 20

Jedyna bezpośrednia zależność jest już ścieżką zależności.

Path.append Dependence.lean 22

Jeśli możesz dotrzeć do A, a następnie przejść z A do B, połączenie tych dwóch ścieżek prowadzi cię do B.

Path.along Dependence.lean 27

Właściwość zachowana wzdłuż każdej krawędzi jest zachowana aż do drugiego końca każdej skończonej ścieżki.

Ground.pinned Dependence.lean 56

Śledzenie wstecz od punktu bez warunków wstępnych prowadzi nas tylko do tego punktu.

Ground.bound Dependence.lean 61

Jeśli każde poszukiwanie wsteczne się skończy, możemy dostać się z dowolnego punktu do jednego bez dalszych warunków.

Ground.normal Dependence.lean 72

Jeśli każde poszukiwanie wsteczne się kończy i każde rozwidlenie może się ponownie połączyć, osiągamy tylko jeden ostateczny punkt wyjścia z danego miejsca.

Ground.transport Dependence.lean 90

Jeśli każde poszukiwanie wsteczne się kończy i gałęzie mogą się ponownie połączyć, dwa punkty połączone, gdy zignorujemy kierunki strzałek, prowadzą do tego samego ostatecznego punktu początkowego.

Ground.one\_source Dependence.lean 100

Niepróżna sieć, zakończenie każdego poszukiwania wstecznego, gałęzie, które mogą się ponownie połączyć i połączony diagram gwarantują wspólne źródło.

Forks.without\_contact Forks.lean 11

Zachowaj zakończenie i regułę widelców, ale pozwól na dwa odizolowane punkty. Możemy stracić wspólne źródło.

Forks.without\_join Forks.lean 28

Zachowaj powiązanie i zakończenie, ale pozwól, aby jedna rzecz zależała od dwóch niepowiązanych warunków. Znów możemy stracić wspólne źródło.

## 46

**Czy posiadanie źródła wyklucza śledzenie wstecz na zawsze?**

Możliwość dotarcia w końcu do tego samego miejsca różni się od tego, że każda ścieżka się kończy.

Ground.near\_forward Dependence.lean 106

Każda trasa, którą możemy podążać wzdłuż strzałek, pozostaje otwarta po usunięciu wskazówek.

Ground.near\_backward Dependence.lean 111

Wymaż wskazówki, a my również możemy podążać trasą wzdłuż strzałek w odwrotnej.

Ground.conditions Dependence.lean 116

Przy wspólnym źródle nie ma oddzielnych części. Gałęzie każdego rozwidlenia mogą się spotkać u źródła.

Ground.exact Dependence.lean 122

W niepustej sieci, gdzie każde poszukiwanie wsteczne się kończy, posiadanie unikalnego wspólnego źródła jest równoznaczne z połączeniem się z każdym widelcem zdolnym do ponownego połączenia.

Ground.unique\_primitive Dependence.lean 126

Gdy mamy wspólne źródło bez warunków wstępnych, nie ma drugiego niezależnego punktu wyjścia na diagramie.

Ground.rank Dependence.lean 129

Jeśli poziom oznaczony liczbą naturalną zmniejsza się z każdym krokiem wstecz, poszukiwanie musi się zakończyć.

Forks.without\_stop Forks.lean 51

Każda liczba zależy od większej. Diagram jest połączony i gałęzie mogą się spotkać, ale nigdy nie dotrzemy do punktu wyjścia.

Forks. termination\_not\_required Forks.lean 76

Na każdym kroku możemy iść prosto do zera lub do większych liczb. Nadal istnieje jedyne wspólne źródło, ale niektóre ścieżki nigdy się nie kończą.

## 47

**Czego możemy się dowiedzieć z zapisów?**

Bycie w stanie wyszukać odpowiedź wymaga jedynie korespondencji. Zostawia otwarte pytanie, czy ktoś nauczył się go używać lub może kontrolować wynik.

Info.readable\_iff Information.lean 35

Możemy szukać odpowiedzi z samego sygnału dokładnie wtedy, gdy odpowiedź jest taka sama w dowolnych dwóch sytuacjach dających ten sygnał.

Info.complete\_iff Information.lean 45

Sygnał odpowiada na każde pytanie "tak" lub "nie" dotyczące prób, jeśli i tylko jeśli różne próby zawsze dają różne sygnały.

Info.propagate Information.lean 54

Załóżmy, że istnieje jedno wspólne źródło, każde poszukiwanie wsteczne kończy się, a dane wejściowe określają wyniki w dół. Identyczne zapisy w źródle dają identyczne zapisy w całej sieci.

Info.source\_criterion Information.lean 63

W tej deterministycznej sieci źródło może odróżnić wszystkie próby dokładnie wtedy, gdy zapisy całej sieci razem mogą je odróżnić.

Info.first\_difference Information.lean 71

Jeśli sieć się zmienia, a dane wejściowe decydują o wynikach w dalszej części, tylko źródło może się zmienić, podczas gdy wszystkie jego bezpośrednie dane wejściowe pozostają stałe.

Info.frozen Information.lean 83

Kiedy dane wejściowe określają wyniki w dół i każde poszukiwanie wsteczne się kończy, usunięcie wspólnego źródła usuwa całą sieć.

Info.powers Information.lean 87

Jeśli sygnał odróżnia każdy przypadek, możliwość ustawienia go na dowolną możliwą wartość jest równoznaczna z możliwością realizacji dowolnego możliwego opisu przypadku.

Info.signal\_not\_control Information.lean 96

Ten sam wyświetlacz odróżnia dwie sytuacje. Jeden kontroler może wybrać oba, a drugi może wybrać tylko jeden. Widząc różnicę nie ma żadnej gwarancji kontroli.

Info.internal\_limit Information.lean 106

Jeśli każdy stan może zakodować tylko jedno pytanie, co najmniej jedno pytanie o stany będzie brakowało na liście.

Info.two\_laws Information.lean 118

Dwa punkty o pojedynczej zależności jednokierunkowej spełniają wszystkie trzy warunki. Ścieżki się kończą, gałęzie mogą się ponownie połączyć i diagram jest połączony.

Info.need\_local\_law Information.lean 129

Gdy dopuszczamy samodzielne zmiany na dalszych etapach, źródło może pozostawać niezmienne, a wszystkie zapisy razem wciąż pozwolą odróżnić dwie sytuacje.

## 48

**Jak możemy połączyć dwa imiona?**

Najpierw potrzebne są spójne wskazówki. Przeczytaj każdy link tej samej osoby w dowolnym kierunku i podążaj za linkami jeden po drugim wzdłuż łańcucha.

Names.rev Names.lean 25

Jeśli łańcuch wskazówek tej samej osoby prowadzi z punktu A do punktu B, prowadzi również z punktu B do punktu A.

Names.trans Names.lean 30

Jeśli dowody łączą A z B jako tę samą osobę, a także łączą B z C w ten sposób, to łączą A z C.

Names.same Names.lean 32

Jeśli każda wskazówka tej samej osoby jest wiarygodna, łańcuch tych wskazówek nadal identyfikuje jedną osobę.

Names.conflict Names.lean 40

Jeżeli wiarygodne zapisy wskazują, że nazwy dwóch różnych grup odnoszą się do różnych ludzi, to ludzie w tych grupach muszą być różni.

Names.card Names.lean 48

Dwa nazwiska są połączone łączami tej samej osoby dokładnie wtedy, gdy listy nazwisk dostępne z każdego są identyczne.

Names.faithful Names.lean 55

Bez konfliktu możemy przypisać inną osobę do każdej połączonej grupy imion i spełnić wszystkie wskazówki.

Names.consistent Names.lean 59

Przypisanie wszystkich nazw do osób jest możliwe dokładnie wtedy, gdy żadna para wyraźnie nazywana różnymi nie jest również połączona linkami tej samej osoby.

Names.equality Names.lean 65

Przy spójnych wskazówkach i bez ograniczenia liczby osób, dwa imiona muszą odnosić się do tej samej osoby tylko wtedy, gdy łańcuch wskazówek tej samej osoby je łączy.

## 49

**Kiedy możemy wykluczyć inną osobę?**

Czy możemy połączyć dwa nazwiska? Porównaj podobne pytanie w sieci. Jeśli każdy musi przejść przez jedną osobę, czy to wyklucza inne udane zespoły?

Names.fuse Names.lean 71

Gdy już zastąpimy liczbę B liczbą A, obie mają tę samą liczbę.

Names.changed Names.lean 73

Kiedy łączymy tylko dwie grupy liczb, każda wcześniej odrębna liczba, która staje się równa, musi pochodzić z tych dwóch grup.

Names.can\_merge Names.lean 82

Jeśli żadna wskazówka nie mówi, że dwie grupy nazywają różne osoby, traktowanie ich jako jednej osoby nadal pasuje do wszystkich znanych warunków.

Names.inequality Names.lean 92

Przy spójnych wskazówkach, dwie nazwy muszą odnosić się do różnych osób, jeśli i tylko jeśli przynajmniej jedna wskazówka między dwiema grupami mówi, że ludzie są różni.

Names.undecided Names.lean 98

Bez łańcucha tej samej osoby, ani dowodów na różne osoby, możemy załatwić jedną sprawę z jedną osobą, a drugą z dwiema.

Names.elimination Names.lean 104

Jeśli lista naprawdę obejmuje wszystkich i wykluczyliśmy wszystkich innych kandydatów, możemy zidentyfikować tego, który pozostał.

Network.aligns Network.lean 10

W sieci testowej osoba, która decyduje, czy zespół obejmuje wszystkie trasy, jest tą samą osobą, przez którą musi przejść każda trasa do terminala publicznego.

Network.one Network.lean 24

Zaznacz oba terminale jako ludzi. Nadal jest tylko jedna osoba, przez którą muszą przejść wszystkie drogi.

Network.both\_teams Network.lean 36

Że jedna osoba może pokonać wszystkie trasy. Pozostali też mogą się udać, jeśli obejmą oba terminale.

Network.weaker Network.lean 44

Nawet z jedną osobą na każdej trasie, obie drużyny mogą odnieść sukces. Te dwa wymagania różnią się siłą.

## 50

**Przez które punkty musi przejść każda trasa?**

Określić, które punkty możemy wykorzystać wzdłuż ścieżki. Jeśli istnieje ścieżka przez ten region, możemy zbadać, które punkty potrzebuje każda trasa.

Route.start Routes.lean 19

Obszar umożliwiający pełną trasę musi zawierać punkt wyjścia.

Route.last Routes.lean 24

Region umożliwiający pełną trasę musi również obejmować miejsce przeznaczenia.

Route.relax Routes.lean 29

Rozszerz region, a każda trasa pozostaje otwarta.

Route.prepend Routes.lean 34

Dodaj jeden krok z przodu i włącz nowy punkt wyjścia w regionie, aby zrobić dłuższą trasę.

Route.append Routes.lean 38

Dwie ścieżki, które spotykają się w tym samym regionie, również tworzą ścieżkę w tym regionie.

Route.plain Routes.lean 43

Zdejmij ograniczenia na punktach wzdłuż drogi, a każda wcześniej otwarta trasa pozostanie otwarta.

Route.paths Routes.lean 48

Jeśli istnieje ścieżka, możemy ją podążać, kiedy każdy punkt jest dozwolony.

Route.tails Routes.lean 53

Z każdego punktu wzdłuż dopuszczonej trasy możemy kontynuować podróż do miejsca przeznaczenia.

Route.trim Routes.lean 58

Usunięcie punktów niedostępnych z wcześniejszego miejsca startu zachowuje tę część trasy przez obecny punkt startowy.

RouteOrder.closed Routes.lean 71

Jeśli śledzenie wstecz krok po kroku musi się skończyć, śledzenie wstecz przynajmniej krok po kroku również nie może trwać wiecznie.

RouteOrder.lower\_of\_ne Routes.lean 80

Przejście z punktu A do innego punktu B wymaga co najmniej jednego kroku.

RouteOrder.no\_loop Routes.lean 85

Jeśli każde poszukiwanie wstecz się kończy, żadna dodatnia liczba kroków nie może nas zabrać z powrotem do tego samego miejsca.

## 51

**W jakiej kolejności musimy przejść przez te punkty?**

Prześledź wiadomość od odbiorcy do źródła. Jeśli każda droga z powrotem z B przechodzi przez C, to C jest bliżej źródła niż B lub jest B.

RouteOrder.antisym Routes.lean 89

Załóżmy, że każde wyszukiwanie wsteczne musi się zatrzymać. Jeśli możemy prześledzić A z powrotem do B i B z powrotem do A, muszą być w tej samej pozycji.

RouteOrder.minimal Routes.lean 95

Kiedy każde poszukiwanie wsteczne się kończy, każdy niepusty zestaw punktów kandydatów ma przynajmniej jeden, z którego możemy wyśledzić żadnego innego kandydata.

RouteOrder.self Routes.lean 108

Każda trasa zaczynająca się w pewnym punkcie obejmuje ten punkt.

RouteOrder.endpt Routes.lean 109

Wszystkie trasy do określonego miejsca przeznaczenia obejmują to miejsce przeznaczenia.

RouteOrder.transfer Routes.lean 111

Jeżeli wymagany punkt różni się od punktu wyjściowego, pozostaje on nieunikniony po każdym pierwszym kroku.

RouteOrder.below Routes.lean 114

Jeśli możemy dotrzeć do źródła, możemy również dotrzeć do każdego punktu, który leży na wszystkich ścieżkach do niego.

RouteOrder.comesAfter Routes.lean 117

Każda droga do źródła przechodzi przez A. Każda droga z A do źródła idzie przez B. Więc oryginalna droga musi przechodzić przez B też.

RouteOrder.if\_children Routes.lean 120

Zanim dotrzemy do źródła, jeśli punkt jest nieunikniony po każdym możliwym pierwszym kroku, to już jest nieunikniony.

RouteOrder.compare Routes.lean 127

Punkty na każdej trasie od danego miejsca do źródła mają kolejność. Przynajmniej jedna z nich leży na każdej drodze od drugiej do źródła.

RouteOrder.nearest Routes.lean 142

Z każdej grupy punktów nieuniknionych możemy wybrać ten najbliżej źródła. Wszyscy inni muszą przez to przejść, by dotrzeć do źródła.

## 52

**Kiedy spotkania w parach oznaczają, że jedna osoba jest obecna przez cały czas?**

Licz tylko punkty oznaczone jako osoby z wyprzedzeniem. Trasy mogą dzielić maszynę bez dzielenia się jedną osobą.

Bottleneck.flip Bottleneck.lean 25

Jeśli trasy z A i B łączą nieunikniony punkt, zamiana A i B zachowuje ten fakt.

Bottleneck.backwards Bottleneck.lean 29

Jeśli znaki na dwóch ścieżkach się nie pokrywają, zamiana ścieżek powoduje ich rozłączenie.

Bottleneck.consolidate Bottleneck.lean 35

Załóżmy, że każdy możliwy następny krok wstecz po tej stronie łączy nieuniknioną osobę z drugą stroną. Możemy znaleźć jedną osobę, przez którą obie strony muszą już przejść.

Bottleneck.advance Bottleneck.lean 48

Jeśli strony nie mają wspólnej nieuniknionej osoby, strona, której brakuje źródła, może cofnąć się co najmniej o jeden krok i zachować tę własność.

Bottleneck.lift Bottleneck.lean 55

Załóżmy, że dwie trasy nie mają wspólnych ludzi. Jeśli punkt, który chcemy dodać nie podziela się żadną osobą z drugą trasą, możemy bezpiecznie dodać ten krok.

Bottleneck.base Bottleneck.lean 63

Kiedy jeden koniec jest już źródłem i obie strony nie dzielą żadnej nieuniknionej osoby, możemy bezpośrednio wybrać dwie trasy, które nie dzielą żadnych ludzi.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Jeśli każde poszukiwanie wsteczne się skończy, dwie strony bez wspólnej osoby będą miały kompletne trasy, które nie będą miały wspólnych ludzi.

Bottleneck.pair\_iff Bottleneck.lean 92

Każda para szlaków od dwóch odbiorców dzieli osobę dokładnie wtedy, gdy jest jedna osoba, której żadna ze stron nie może uniknąć.

Bottleneck.common Bottleneck.lean 113

Biorąc pod uwagę źródło i odbiorcę, załóżmy, że każde poszukiwanie wsteczne kończy się i każda para kompletnych tras dzieli osobę. Wśród ludzi na każdej trasie, dokładnie jeden jest najbliżej źródła.

Bottleneck.from\_gate Bottleneck.lean 130

Jeśli jedna osoba jest na każdej trasie, każde dwie trasy oczywiście spotkają tę osobę.

Bottleneck.criterion Bottleneck.lean 133

W warunkach naszej sieci, sprawdzenie, czy każda para szlaków łączy się z osobą, jest równoznaczne z sprawdzaniem unikalnego komunikatora najbliższego źródłu.

Bottleneck.failure Bottleneck.lean 139

Jeśli żadna osoba nie jest na każdej trasie przez sieć, możemy wybrać dwie trasy, które nie mają wspólnych osób.

## 53

**Śledzenie różnic w tym, co otrzymujemy z powrotem do nadawcy**

Połącz wszystkie wiadomości odbiorców. Jeśli wejścia determinują wyjścia, różnica w wyjściach prowadzi z powrotem do różnicy powyżej.

Transmission.trace\_change Transmission.lean 22

W sieci, w której dane wejściowe określają dalsze wyniki, różne zapisy w odbiorcy pozwalają nam wyśledzić ścieżkę różnic aż do źródła.

Transmission. carries\_difference Transmission.lean 40

Jeśli zapisy w dół rozróżniają dwie próby, zapis na każdym nieuniknionym stanowisku musi je również rozróżnić.

Transmission.clarity Transmission.lean 46

Jeżeli otrzymane zapisy rozróżniają wszystkie przypadki, zapisy na dowolnym stanowisku wspólnym dla każdej trasy również rozróżniają je wszystkie.

Transmission.source\_clear Transmission.lean 54

Jeśli otrzymane zapisy rozróżniają wszystkie przypadki, zapisy u źródła również je wszystkie rozróżniają.

Transmission.read\_together Transmission.lean 58

W tych warunkach źródło i udostępniony post mogą odpowiedzieć na te same pytania tak-lub-nie dotyczące prób z ich zapisów.

Transmission.source Transmission.lean 91

W warunkach pełnej sieci istnieje jedno wspólne źródło. Jest obecny w każdej sprawie i jego zapisy odróżniają wszystkie procesy.

Transmission.channel Transmission.lean 97

Dla takiego źródła jest dokładnie jeden najbliższy ludzki punkt wspólny dla każdej trasy. Zajmuje ono inne miejsce od źródła i odróżnia tak samo wiele prób.

Transmission.combined Transmission.lean 104

Połączenie tych dwóch argumentów w jedną sieć identyfikuje jednocześnie unikalne wspólne źródło i najbliższy do niego wspólny post.

Transmission.no\_visibility Transmission.lean 111

Jeśli zapisy w dalszej części nie odróżniają wszystkich prób, możemy podać przykład, w którym źródło odróżnia próby, których nieunikniony post nie może.

## 54

**Łączenie list od nieskończenie wielu osób**

Zacznij od ogólnej metody matematycznej. Dodaj jedną osobę na raz i pozwól na łączenie dowolnego łańcucha umieszczonych list.

Chain.le\_self Chain.lean 26

Każdy na liście należy do tej listy.

Chain.antisym Chain.lean 28

Jeśli każda z dwóch list zawiera drugą, zawierają te same osoby.

Chain.trans Chain.lean 31

Wszyscy z listy A są na liście B. Wszyscy z listy B są na liście C. Więc wszyscy z listy A są w liście C.

Chain.member Chain.lean 34

Połącz ludzi z kilku list i każda oryginalna lista jest zawarta w połączonej.

Chain.extend Chain.lean 50

Dodawanie wybranej osoby utrzymuje wszystkich już na liście.

Chain.compareWith Chain.lean 52

Porównaj dowolny etap z etapem, który spełnia zasadę dodawania jednej osoby na raz. Drugi etap albo pasuje do niego, albo już zawiera jego następny etap.

Chain.tight Chain.lean 72

Każdy etap, który budujemy spełnia regułę dodawania jednej osoby na raz.

Chain.tower Chain.lean 102

Można porównać listy wyhodowane w określony sposób. Z każdych dwóch, jeden musi powstrzymać drugi.

Chain.top Chain.lean 108

Wybierz kogoś nowego, gdy kogoś brakuje i pozwól na łączenie zagnieżdżonych list. W końcu możemy włączyć wszystkich.

Chain.induction Chain.lean 120

Załóżmy, że właściwość obowiązuje dla pustej listy, przetrwa dodanie dowolnej osoby i przetrwa łączenie list zagnieżdżonych. Potem trzyma się za listę wszystkich.

## 55

**Ile oznaczają trzy zasady głosowania razem?**

Więcej głosów "tak" nie zaszkodzi. Odwrócenie każdego głosu odwraca wynik. Liczenie pierwszych rzędów i pierwszych kolumn daje tę samą odpowiedź na każdej kwadratowej tabeli.

Selection.endpoints Selection.lean 31

Jeśli więcej głosów na "tak" nie zaszkodzi, a odwrócenie wszystkich głosów odwraca wynik, jednomyślne odrzucenie przegrywa, a jednomyślne zatwierdzenie wygrywa.

Selection.exclusive Selection.lean 36

Zgodnie z tymi dwoma zasadami, dwa zespoły bez wspólnych członków nie mogą przeprowadzić propozycji na własną rękę.

Selection.no\_split Selection.lean 40

Gdy wszystkie trzy zasady głosowania obowiązują, dwie drużyny, które przegrywają osobno, przegrywają również razem.

Selection.chain\_limit Selection.lean 68

Weź łańcuch zagnieżdżonych drużyn przegrywających o dowolnej długości. Trzy zasady gwarantują, że nawet połączona drużyna przegrywa.

Selection.single Selection.lean 86

Nawet przy nieskończonej liczbie głosujących, trzy zasady gwarantują, że ktoś może podjąć propozycję jednym głosem.

Selection.individual Selection.lean 95

Załóżmy, że więcej głosów na "tak" nie zaszkodzi i odwrócenie każdego głosu odwraca wynik. Jeśli jedna osoba może wygrać sama, propozycja musi przegrać bez tej osoby.

Selection.identity Selection.lean 106

Jeśli wynik każdego głosowania zawsze odpowiada zarówno głosowi A, jak i głosowi B, A i B muszą być tą samą osobą.

Selection.exactly\_one Selection.lean 109

Razem te trzy zasady dają unikalnego decydującego wyborcę. Wynik zawsze zgadza się z odpowiedzią tej osoby.

Selection.point\_laws Selection.lean 114

Wybór jednego decydującego wyborcy z wyprzedzeniem i przyjęcie odpowiedzi tej osoby jako wyniku naprawdę spełnia wszystkie trzy zasady.

Selection.as\_point Selection.lean 117

Jeśli reguła zgadza się z głosem jednej osoby w każdym głosowaniu, jest to taka sama funkcja jak odczytywanie głosu bezpośrednio.

Selection.characterization Selection.lean 122

Trzy warunki głosowania razem równają się posiadaniu dokładnie jednego wyborcy, którego głos zawsze decyduje o wyniku.

Selection.no\_anonymous Selection.lean 132

Z dwoma różnymi ludźmi, nie możemy spełnić wszystkich trzech warunków, a także upierać się, że zamiana jakichkolwiek dwóch głosów nigdy nie zmieni wyniku.

## 56

**Co może się zmienić, jeśli upuścimy jedną zasadę?**

Sprawdź trzy warunki na małych przykładach. Następnie zapytaj osobno o pomoc dla wszystkich razem i dla każdego indywidualnie.

Choices.more\_mono Choices.lean 19

Kiedy większość trzech już się zgodziła, kolejny głos nie może spowodować straty.

Choices.more\_dual Choices.lean 25

Odwróćcie wszystkie trzy głosy i wynik większości też się odwróci.

Choices.table\_result Choices.lean 33

Na tym samym stoliku z trzema osobami, większość pierwszego rzędu wygrywa, większość kolumny przegrywa.

Choices.without\_exchange Choices.lean 36

Głosowanie większościowe pomiędzy trzema spełnia pierwsze dwie zasady. Bez reguły rzędu i kolumny, jedna osoba nie musi decydować o wyniku.

Choices.without\_dual Choices.lean 46

Niech wystarczy jedno głosowanie na tak. Więcej głosów na tak nie może zaszkodzić, a wiersze i kolumny się zgadzają, ale odwrócenie wszystkich głosów może utrzymać wynik bez zmian. Nie musi o tym decydować jeden wyborca.

Choices.without\_mono Choices.lean 62

Zawsze bierz przeciwieństwo określonego głosu. To respektuje odwrócenie i kolejność liczenia, ale więcej głosów "tak" może zaszkodzić. Zasada mówi, że nikt nie ma prawa głosu.

Choices.common Choices.lean 82

Załóżmy, że sukces dla wszystkich podąża za tymi trzema zasadami i żaden pojedynczy beneficjent nie ma dwóch niepołączonych zespołów odnoszących sukcesy. Jedna i ta sama osoba decyduje o sukcesie każdego beneficjenta.

Choices. joint\_can\_hide\_backups Choices.lean 99

Nawet jeśli wspólny sukces zależy od jednej osoby, konkretny beneficjent może mieć innych pomocników. Sprawdź "wszyscy razem" i "każda osoba" osobno.

## 57

**Kogo spotykamy na każdej drodze?**

Zespół odnosi sukces, gdy każda kompletna trasa spełnia co najmniej jednego członka zespołu.

Cuts.increasing Cuts.lean 23

Gdy zespół obejmie wszystkie szlaki transmisji, dodając ludzi, wszystkie szlaki zostaną pokryte.

Cuts.presence Cuts.lean 28

Mając odbiorcę i dostępne źródło, ktoś może pokonać każdą trasę dokładnie wtedy, kiedy ta osoba jest na każdej trasie.

Cuts.all\_or\_none Cuts.lean 40

Jeśli zespół zawiedzie, pozostali ludzie muszą odnieść sukces. Warunek ten jest równoznaczny z wymaganiem, aby każda para tras dzieliła jedną osobę.

Cuts.sole Cuts.lean 61

Każdy z wyjątkiem danej osoby traci nawet razem dokładnie wtedy, gdy istnieje trasa, która nie spotyka się z żadnym innym posłańcem.

Cuts.exact\_person Cuts.lean 76

Sukces zespołu zależy tylko od tego, czy konkretna osoba dołącza dokładnie wtedy, gdy każda trasa spotyka tę osobę, a co najmniej jedna trasa spotyka tylko tę osobę.

Cuts.dual\_point Cuts.lean 89

W sieci z korzeniem, gdzie śledzenie wstecz zawsze się kończy, dokładnie jedna strona każdego podziału odnosi sukces, jeśli i tylko jeśli ktoś jest na każdej trasie i jest jedyną osobą na co najmniej jednej trasie.

Cuts.coincide Cuts.lean 103

Dla tych zasad dotyczących pokrywania tras, jeśli dokładnie jedna strona odniesie sukces w każdym podziale, wszystkie trzy warunki głosowania już się trzymają.

Cuts.no\_second Cuts.lean 111

Jeśli dokładnie jedna strona odniesie sukces w każdym podziale, dwie różne osoby nie mogą pokonać wszystkich tras samodzielnie.

## 58

**Umiejętność pomagania i chęć pomocy**

Istnieją dwa sposoby na wykorzystanie vouchera. Najpierw określ, co można zrobić i co to kosztuje. Następnie porównaj wybory pod różnymi sposobami punktowania.

Gift.singles Gift.lean 23

Jeśli nazwy nie mają wpływu na wynik, każde dwa wyniki korzystne tylko dla jednej osoby powinny mieć takie same wyniki.

Gift.strict\_iff Gift.lean 31

Załóżmy, że wszyscy pojedynczy odbiorcy liczą się jednakowo i pomoc jednej osobie zawsze poprawia wynik. Alternatywą jest pomoc tylko jednej osobie dokładnie wtedy, gdy pomaga przynajmniej dwóm.

Gift.capacity Gift.lean 57

Zgodnie z zasadami głosowania, jeśli każda osoba nie ma niezależnego zespołu wsparcia, dokładnie jeden uczestnik może przynieść sukces wszystkim i jest potrzebny każdemu zespołowi.

Gift.outcome Gift.lean 74

Jeśli kluczowy uczestnik może przynieść korzyści wszystkim i zdecyduje się zrezygnować z własnego udziału, to właśnie inni ludzie zyskują.

Gift.offered Gift.lean 78

W ramach tych założeń dotyczących zdolności i punktacji istnieje unikalna osoba kluczowa, która może przenieść swoją korzyść na innych. Wynik poprawia się ściśle, gdy przynajmniej dwóch innych korzysta.

Gift.still\_more Gift.lean 90

Dawanie konkretnej osobie dodatkowych punktów może nadal zachować zasadę, że utrzymanie wszystkich obecnych odbiorców i dodanie jeszcze jednego poprawia wynik.

Gift.reversal Gift.lean 101

W przypadku tych samych dwóch zastosowań kuponu, przyznanie dodatkowej wagi tylko sobie może odwrócić preferencje, jednocześnie ceniąc każdego dodatkowego odbiorcę.

Roster.sample Roster.lean 10

Mając wystarczająco dużo różnych obiektów na liście, możemy dopasować każdą z podanej liczby etykiet do innego obiektu.

Roster.expand Roster.lean 25

Jeśli możemy dopasować każdą osobę w A do innej osoby w B, to B ma miejsce na co najmniej tyle osób, co A.

Roster.capacity\_of Roster.lean 29

Jeśli wszyscy mieszczą się w skończonym zbiorze oddzielnych miejsc, istnieje dokładna liczba. Tyle osób możemy wymienić i nie więcej.

Roster.finite\_score Roster.lean 41

Dla każdej skończonej populacji istnieje sposób oceny, który ignoruje nazwiska i nagrody pomagając jeszcze jednej osobie, zachowując wszystkich wcześniejszych odbiorców.

Roster.test\_case Roster.lean 81

Daj trzem osobom takie same opcje realizacji vouchera. Dwa sposoby waloryzacji dodatkowego odbiorcy mogą jeszcze nie zgodzić się na rezygnację z bonu.

## 59

**Czas trwania wiadomości i czas życia jej nadawcy**

Dwie próby mają identyczne wcześniejsze dane wejściowe i różne późniejsze odpowiedzi. Na nieuniknionym stanowisku osoba musi mówić osobiście, gdy żyje.

History.view\_iff History.lean 54

Dwa zapisy zgadzają się do czasu, kiedy zgadzają się w każdej chwili w tym czasie lub przed nim.

History.causal History.lean 62

Jeśli dane wejściowe do każdego momentu określają wyniki do tego momentu, cała historia danych wejściowych określa cały wynik.

History.lost\_signal History.lean 68

Na stanowisku zarezerwowanym dla żywej osoby mówiącej osobiście, żadna wiadomość nie wychodzi w momencie, gdy ta osoba nie żyje.

History.silent History.lean 74

Załóżmy, że wcześniejsze zapisy się zgadzają, osoba pozostaje martwa przez cały późniejszy przedział i nikt nie może wysłać wiadomości w jej miejsce. Zapisy na stanowisku nadal zgadzają się w obu próbach.

History.living\_window History.lean 85

Jeśli wcześniejsze odpowiedzi się zgadzają, ale nowe się różnią, a różnica musi przejść przez post, w którym tylko żywa osoba może mówić osobiście, ta osoba była żywa przez co najmniej jedną chwilę pomiędzy.

History.actual\_again History.lean 94

Powiązać potwierdzoną śmierć z późniejszym momentem, kiedy ta sama osoba żyje. To daje sekwencję życia po śmierci.

History.same\_bearer History.lean 101

W warunkach pełnej sieci, załóżmy, że ta sama nieunikniona osoba naprawdę umarła. Nowa odpowiedź, która spełnia warunki osobistej rozmowy, sugeruje, że osoba ta żyła ponownie w danej odstępie czasu.

History.next\_slot History.lean 110

Jeśli przedział czasu zmniejsza się do następnego przedziału, dana działalność odbywa się w tym przedziale.

History.fresh\_origin History.lean 117

W sieci, w której punkty niżej nie mogą się zmieniać bez przyczyny ani widzieć przyszłości, różnica w nowych odpowiedziach musi odzwierciedlać nową różnicę u źródła.

## 60

**Testowanie nagranych odpowiedzi i odpowiedzi na żywo**

Terminal łączy się tylko z jednym słupem przekaźnikowym. Zmiana przewodów może pozostawić wyjście niezmienione, więc same zapisy mogą nas doprowadzić do identyfikacji niewłaściwej osoby jako nieuniknionej.

Relay.src Relay.lean 34

Przy okablowaniu w eksperymencie przekaźnikowym każdy punkt prowadzi do tego samego źródła, które nie zależy od żadnego innego punktu.

Relay.graph Relay.lean 43

To przewody spełniają trzy warunki. Śledząc odwrotne końce, gałęzie mogą się ponownie połączyć i cały schemat jest połączony.

Relay.gate Relay.lean 52

Posłaniec połączony z terminalem leży na każdej kompletnej trasie.

Relay.short Relay.lean 63

Dla każdego terminala możemy podać pełną trasę z zaledwie trzema punktami, terminal, osoba podłączona do niego i źródło.

Relay.unique\_gate Relay.lean 69

Idź tą najkrótszą drogą. Na każdej trasie nie może być żadnego posłańca oprócz tego, który jest podłączony do terminala.

Relay.first Relay.lean 77

Ten posłaniec jest zwykłym posłańcem najbliżej źródła.

Relay.signal Relay.lean 91

Wyślij sygnał w wybranym czasie, a zapis sygnału odróżni dwie wartości wejściowe.

Relay.echo Relay.lean 96

Jeżeli odbiór nie może poprzedzać wysyłki, a dwa dzienniki wysyłania uzgadniają określony czas, opóźniona dostawa nie może powodować wcześniejszej różnicy.

Relay.causalPast Relay.lean 106

Kiedy wiadomość jest wysyłana w momencie lub przed odbiorem, ten eksperyment przekaźnikowy nie wykorzystuje żadnego wejścia, zanim istnieje.

Relay.laws Relay.lean 117

Jeśli wysyłanie poprzedza odbiór lub zdarzają się razem, eksperyment przekaźnikowy spełnia wszystkie wymienione tutaj warunki sieci.

## 61

**Jak różnica czasu wpływa na nasz osąd?**

Użyj odstępu 0 dla życia przed śmiercią i odstępu 1 dla śmierci. Porównaj wyjaśnienia wiadomości otrzymanej tylko w przedziale 2.

Relay.original Relay.lean 128

Źródło w eksperymencie jest obecne w każdym przypadku, a jego zapis odróżnia wszystkie przypadki.

Relay.channel Relay.lean 131

Nieunikniony post zajmuje inny punkt od źródła i przekazuje wystarczającą ilość informacji, aby odróżnić każdy przypadek.

Relay.chosen\_iff Relay.lean 135

Osoba jest pierwszym nieuniknionym pośrednikiem, którego szukamy, jeśli i tylko jeśli połączenie faktycznie przechodzi przez tę osobę.

Relay.timing Relay.lean 141

W tym eksperymencie nowa odpowiedź wymaga wysłania po oryginalnym ograniczeniu i otrzymania w nowym terminie. Te warunki również wystarczą.

Relay.involved Relay.lean 170

Każdy ludzki post daje swój wynik w tym samym czasie. Wymaganie, aby tylko żywi mówili, jest więc równoznaczne z wymaganiem, aby wszyscy ci ludzie byli żywi, gdy wysyłają.

Cases.died Cases.lean 26

W obu kalendarzach osoba, którą wybraliśmy była żywa wcześniej i martwa pierwszego dnia.

Cases.recovered Cases.lean 30

W tych kalendarzach przełączenie na późniejszy powrót do życia dokładnie określa, czy wybrana osoba żyje ponownie.

Cases.still Cases.lean 39

W kalendarzu bez powrotu do życia, ta osoba pozostaje martwa od pierwszego dnia.

Cases.old Cases.lean 57

Zapis dokonany z wyprzedzeniem umożliwia osobie powrót do życia później lub pozostanie martwą na zawsze. Oba przypadki pasują do eksperymentu.

Cases.newTrial Cases.lean 62

Alternatywa, w której osoba żyje ponownie i daje nową odpowiedź w tym czasie również spełnia wszystkie warunki.

Cases.late\_but\_old Cases.lean 67

Brak opóźnienia w dostarczeniu wcześniejszego zapisu sprawia, że jest to nowa odpowiedź w sensie identycznych wcześniejszych zapisów, po których następują różne odpowiedzi.

## 62

**Jak działa wybrany z góry scenariusz?**

Wyślij numer na początku. Automatyczny system używa go do wyboru odpowiedzi. Ta konstrukcja pozwala na dowolną tabelę wyszukiwania i pozostawia otwartą jej wykonalność w świecie rzeczywistym.

Archive.coding Archive.lean 38

Umieść wspólny marker na każdym publicznym dokumencie i nadal będziemy mogli stwierdzić, która oryginalna zawartość była taka sama.

Archive.key\_read Archive.lean 42

Nadaj każdej próbie własny numer. Przeczytanie go raz wyróżnia próby.

Archive.read Archive.lean 47

Jeśli publiczne zapisy były oddzielne od początku, zastosowanie tego samego formatu publikacji utrzymuje je odrębne.

Archive.key\_iff Archive.lean 51

W tej konstrukcji dwa różne próby mogą mieć identyczną historię w źródle lub kluczowym punkcie dopiero przed wysłaniem numeru.

Archive.causal\_iff Archive.lean 67

Możemy opublikować wszystkie zapisy na czas, nie wykorzystując wcześniejszych informacji, dokładnie wtedy, gdy różne próby mają identyczne wyniki, zanim liczba się pojawi.

Archive.laws Archive.lean 89

Kiedy próby mają odrębne zapisy i nie różnią się przed przybyciem liczby, nasz system spełnia wszystkie wymagania sieci.

Archive.role Archive.lean 99

Wcześniej ustalony system ma nadal ważne wspólne źródło i nieuniknioną wiadomość, która przekazuje wszystkie odróżniające informacje.

Archive.active Archive.lean 105

Dopóki każdy jest żywy, kiedy numer jest przekazany, późniejsza automatyczna publikacja respektuje zasadę, że ludzie rozmawiają osobiście tylko wtedy, gdy żyją.

Archive.fresh\_iff Archive.lean 112

Przy prawidłowej kolejności czasowej, nowa różnica pojawia się dokładnie wtedy, gdy numer wychodzi po oryginalnym odcięciu, a publiczne zapisy różnią się od nowego terminu.

## 63

**Jak długo potrzebujemy publicznego rekordu?**

Bez niezależnego ograniczenia, kiedy został wybrany scenariusz, możemy zachować każde publiczne przesłanie dokładnie takie samo i nadal dawać odwrotne wyniki na całe życie.

Archive.recordable Archive.lean 147

Załóżmy, że każda próba ma odrębny zapis publiczny. Jeśli przypiszemy numery na początku, możemy dostarczyć te dokładne zapisy, niezależnie od tego, czy dana osoba później wróci do życia.

Archive.no\_public\_test Archive.lean 155

Pozwólmy, by scenariusz został wybrany z wyprzedzeniem, a nawet publiczne zapisy o dowolnej długości mogą pasować do dwóch przeciwstawnych kalendarzy życia. Obaj przeszli kontrolę sieci.

Archive.compatible\_live Archive.lean 163

Niektóre zapisy, które rozchodzą się dopiero później, mogą pochodzić również od osoby, która wróciła do życia i odpowiada na miejscu. Spełniają one warunki prawdziwie nowej odpowiedzi.

Archive.remove\_duplicates Archive.lean 171

Traktuj identyczne rekordy publiczne jako jedno wyjście. Każda oryginalna próba może nadal odzyskać swój kompletny rekord.

Archive.nobody Archive.lean 184

W jednej historii dwóch ludzi, jeden umiera i pozostaje martwy, podczas gdy drugi pozostaje przy życiu. Nikt nie żyje po śmierci.

Archive.stronger\_target Archive.lean 194

Jeżeli pozwolimy na wcześniejsze ustalenia, to nawet zapisy dotyczące określonej drogi osobistej nie mogą być gwarancją jakiegokolwiek mocniejszego twierdzenia, które wymagałoby, by ktoś żył ponownie po śmierci.

Archive.existence\_only Archive.lean 202

Jeśli twierdzenie wymaga, aby przynajmniej jedna osoba żyła ponownie po śmierci, samo istnienie czegoś nie może go ustalić w każdej niepustej dziedzinie i każdym kalendarzu życia.

Archive.both\_signs Archive.lean 209

W tej samej niepustej sferze możemy zaaranżować, żeby ktoś po śmierci żył ponownie albo żeby nikt tego nie robił.

Archive.all\_logs Archive.lean 217

Jeśli pozwolimy na wcześniejszy wybór skryptu i nieograniczonej liczby tabel wyszukiwania, każdy zestaw rekordów publicznych pozwoli na przeciwne wyniki dla życia. Obejmuje to powtarzające się rekordy.

## 64

**Co może wykluczyć ta sama wiadomość?**

Ustalenie zapisów publicznych różni się od ustalania kompletnych zapisów w każdym punkcie. Nawet te ostatnie mogą pozostawić w późniejszym życiu niepewność.

Cases.fresh Cases.lean 70

Przykład odpowiedzi na miejscu spełnia wymóg identycznych wcześniejszych zapisów i różnych nowych odpowiedzi w drugim dniu.

Cases.same\_visible\_history Cases.lean 73

Wcześniejsze nagranie i odpowiedź na miejscu mogą korzystać z tego samego okablowania i dostarczać identyczne zapisy na każdym terminalu publicznym przez cały czas.

Cases.output\_is\_sensitive Cases.lean 79

Nawet odpowiedzi, które dokładnie odzwierciedlają dwa różne dane wejściowe, mogły zostać wcześniej nagrane.

Cases.both Cases.lean 86

Naprawić nazwiska, trasy i wszystkie wiadomości w sieci. Nadal mamy jeden kalendarz, w którym osoba żyje ponownie i jeden, w którym osoba nigdy nie żyje.

Cases.even\_identified Cases.lean 94

Nawet jeśli ta sama osoba pełni rolę źródła i posłańca, wcześniejszy zapis nadal pozwala na oba wyniki na całe życie.

Cases.strong\_independence Cases.lean 100

Wszystkie te warunki strukturalne wraz z potwierdzoną śmiercią nie gwarantują ani późniejszego powrotu do życia, ani dalszej nieobecności życia.

Cases.stronger Cases.lean 108

Jeśli silniejsze twierdzenie wymaga, by wybrana osoba żyła ponownie po śmierci, warunki podzielone przez te eksperymenty również nie mogą zagwarantować tego silniejszego twierdzenia.

Cases.from\_existence Cases.lean 113

W tym modelu prosty fakt niepustej domeny z pewnością nie może ustanowić twierdzeń, które nawet silniejsze warunki eksperymentalne nie mogą ustanowić.

Cases.next\_life Cases.lean 120

Przypuśćmy, że tylko ta osoba może mówić osobiście na poczcie, osoba ta umiera pierwszego dnia, a prawdziwie nowa odpowiedź pojawia się drugiego dnia. Osoba żyje od drugiego dnia.

## 65

**W którym dniu osoba po raz pierwszy znów żyje?**

Test automatycznej odpowiedzi, jedna osoba pełni dwie role i te same zapisy pod różnymi okablowaniem oddzielnie. Data nadal potrzebuje dowodów dla obu limitów.

Cases.realized Cases.lean 128

Możemy wypisać konkretny przykład matematyczny argumentu warunkowego powyżej. Jego przesłanki pasują do siebie.

Cases.machine Cases.lean 131

Pozwolić maszynie odpowiadać po śmierci osoby, a nawet prawdziwie nowa odpowiedź później nie daje gwarancji, że ta osoba żyła ponownie.

Cases.no\_identification Cases.lean 139

Zatrzymaj cały eksperyment, śmierć i późniejszą odpowiedź. Jedna osoba może wypełnić zarówno źródło, jak i post, lub dwie osoby mogą je wypełnić osobno.

Cases. same\_records\_different\_gate Cases.lean 148

Trzymaj wiadomości w każdym punkcie i zmieniaj tylko okablowanie. Każda droga musi przejść przez inną osobę.

Calendar.unique\_time Calendar.lean 19

Po jednej śmierci, dwie różne daty nie mogą być pierwszym dniem powrotu do życia.

Calendar.interval Calendar.lean 22

Aby ustalić pierwszy zwrot w danym dniu, wyklucz życie w okresie pośrednim i potwierdź życie do tego dnia. Razem te też wystarczą.

Calendar.third\_iff Calendar.lean 34

Dzień śmierci liczymy jako pierwszy dzień. Pierwszy powrót trzeciego dnia oznacza dokładnie to, że osoba jest martwa drugiego dnia i żyje trzeciego dnia.

Calendar.date Calendar.lean 48

Jeśli osoba jest martwa każdego wcześniejszego dnia w przedziale i nowa odpowiedź wymagająca weryfikacji tej osoby w terminie, możemy zidentyfikować pierwszy dzień powrotu do życia.

Calendar.inclusive Calendar.lean 56

Połącz śmierć, ciągłą nieobecność życia drugiego dnia, nową odpowiedź trzeciego dnia i regułę wymagającą osobistej odpowiedzi w jednej sieci. Pierwszy powrót na trzeci dzień i czas życia po śmierci.

## 66

**Jak precyzyjnie świeża odpowiedź przypina dzień?**

Zachowaj repliki stałe i zmień tylko kalendarz życia. Znajdź wpisy, które muszą mówić „żywy” i te, które mogą pozostać puste.

Calendar.dies Calendar.lean 73

Niezależnie od daty powrotu po pierwszym dniu, który wybierzemy dla tego kalendarza, dzień pierwszy spełnia definicję bycia martwym.

Calendar.when Calendar.lean 76

W kalendarzu, w którym życie zaczyna się i trwa od danego dnia, jest to naprawdę pierwszy dzień powrotu do życia.

Calendar.test\_at Calendar.lean 84

Jeśli osoba wraca w momencie wysyłania i wysyła w momencie odbioru, śmierć, osobista mowa i transmisja mogą spełniać warunki tego typu eksperymentu.

Calendar.any\_time Calendar.lean 91

Zachowaj nową odpowiedź i wszystkie dane wysyłające. Pierwszy powrót do życia może nastąpić w dowolny dzień po pierwszym dniu, włącznie z dniem odpowiedzi.

Calendar.fixed\_data Calendar.lean 98

Ta sama odpowiedź w dniu trzecim pasuje zarówno do zwrotu w dniu drugim, jak i do pierwszego zwrotu w dniu trzecim.

Calendar.actual\_third Calendar.lean 106

Jeden konkretny przykład to śmierć pierwszego dnia, brak życia drugiego dnia, nowa odpowiedź trzeciego dnia i pierwszy powrót tego dnia. Te warunki mogą się utrzymać.

Coverage.sound Coverage.lean 26

"Człowiek może mówić tylko za życia" wymaga, aby każda chwila osobistej mowy była zaliczana do chwil życia.

Coverage.range Coverage.lean 31

Biorąc pod uwagę czasy, o których wiadomo, że żyją i zakres możliwego życia, dozwolone kalendarze leżą dokładnie pomiędzy tymi granicami i obejmują każdy dzień osobistej mowy.

Coverage.extremes Coverage.lean 38

Za każdym razem, gdy warunki mają rozwiązanie, zarówno najmniejszy, jak i największy możliwy zestaw dni żywych daje ważne kalendarze.

Coverage.complete Coverage.lean 47

Niezależnie od tego, ile dni wybierzemy, aby sprawdzić, czy wymagane stany zachowują każdy dozwolony kalendarz, musimy tylko sprawdzić dwa skrajne kalendarze.

## 67

**Jak daleko możemy rozciągnąć zapis aktywności?**

Porównaj pytanie o każdą przerwę z pytaniem wiele razy lub nawet nieskończenie wiele razy.

Coverage.forced Coverage.lean 57

Bez żadnych innych praw dotyczących życia, dzień jest gwarantowany jako dzień życia dokładnie wtedy, gdy istniejący zapis lub potwierdzona osobista mowa tego wymaga.

Coverage.excluded Coverage.lean 61

Kiedy ograniczenia pasują do siebie, osoba musi być martwa w danym dniu dokładnie wtedy, kiedy dozwolony zakres życia go wyklucza.

Coverage.after\_iff Coverage.lean 65

Aby gwarantować życie przynajmniej raz po danym dniu, zapis lub osobista mowa musi zmusić przynajmniej jeden późniejszy dzień, aby był dniem życia.

Coverage.finite\_limit Coverage.lean 74

Jeśli niezależne gwarancje i prywatne wiadomości kończą się na skończonym terminie, zawsze możemy dodać późniejszy dzień bez życia. Życie wieczne pozostaje nie udowodnione.

Sequence.earlier Sequence.lean 15

Kiedy wcześniejsze zapisy dwóch procesów zgadzają się w całości, możemy przenieść odcięcie wcześniej i późniejsza różnica w odpowiedziach nadal pozostaje.

Sequence.forever Sequence.lean 21

Śmierć, ciągła nieobecność życia następnego dnia, wymagana osobista rola i prawdziwie nowe odpowiedzi każdego dnia od trzeciego dnia wystarczają do ustalenia ciągłego życia dzień po dniu od trzeciego dnia.

Sequence.past Sequence.lean 46

System, który wysyła tylko jeden sygnał w danym momencie w każdym badaniu, może działać wyłącznie na podstawie informacji już dostępnych w danym momencie.

Sequence.laws Sequence.lean 53

Jeżeli wszystkie próby mają różne czasy sygnału, to taki układ pojedynczego sygnału spełnia warunki sieci.

Sequence.base Sequence.lean 67

Nawet z jednym sygnałem na próbę, możemy mieć wspólne źródło i nieunikniony post, który przekazuje wszystkie informacje.

## 68

**Ciągły strumień odpowiedzi i ciągłe życie**

Badanie każdego dnia od trzeciego dnia daje najsilniejszą gwarancję co do czasu. Żeby zidentyfikować osobę, potrzebujemy dwóch nakładających się dokumentów.

Sequence.voice Sequence.lean 74

Te próby spełniają regułę osobistej mowy, jeśli i tylko jeśli każdy mówca jest żywy w każdym momencie, kiedy ta osoba może mówić.

Sequence.ask Sequence.lean 84

Porównaj próbę z wcześniejszym sygnałem z próbą z późniejszym. Możemy wykryć nową różnicę, kiedy wychodzi wcześniejszy sygnał.

Sequence.repeated Sequence.lean 100

Zorganizuj próby tak, aby od trzeciego dnia sygnał był możliwy każdego dnia. Następnie możemy codziennie sprawdzać nowe odpowiedzi.

Sequence.achieved Sequence.lean 106

Przedstawiamy konkretny przykład spełnienia wszystkich warunków sieci: śmierć w pierwszym dniu, brak życia w drugim dniu i test nowych odpowiedzi każdego dnia od trzeciego dnia.

Sequence.intermittence Sequence.lean 120

Nawet nieskończenie wiele ważnych nowych odpowiedzi w dniu trzecim, piątym, siódmym i tak dalej pozostawia miejsce na dzień bez życia pomiędzy.

Identification.utterance Identification.lean 20

Kiedy próby różnią się tylko jednym przedziałem i identyczne wcześniejsze zapisy ustępują różnym nowym odpowiedziom, nieunikniona poczta wysyła coś w tym przedziale przynajmniej w jednym próbie.

Identification. earlier\_source Identification.lean 38

W tej deterministycznej sieci sprawdzenie zgodności wcześniejszych zapisów w całej sieci jest równoznaczne z sprawdzeniem tylko wcześniejszych zapisów we wspólnym źródle.

Identification.listed Identification.lean 46

Jeśli tylko wymienione osoby mogą wysyłać wiadomości, osoba przy nieuniknionym poście w odstępie nowej odpowiedzi musi znajdować się na liście.

Identification.identify Identification.lean 54

Dwa interwały dają nowe odpowiedzi. Jeśli ta sama osoba pełni to samo stanowisko przez cały czas i tylko jeden kandydat znajduje się na obu listach osób uprawnionych, możemy zidentyfikować tę osobę.

## 69

**Jak dwa testy mogą zidentyfikować B?**

Po przedstawieniu ogólnych argumentów służących identyfikacji danej osoby należy sprawdzić trzy stałe kandydatki, jedną po drugiej. Lista mówi nam, kto jest uprawniony. Nadal musimy ustalić, kto działał.

Identification.named\_date Identification.lean 63

Użyj sieci i dwóch odpowiedzi, aby zidentyfikować wspólny post i osobę, która go trzyma. Dodaj potwierdzoną śmierć, brak życia w drugim dniu i osobistą regułę mowy, aby ustalić pierwszy powrót w trzecim dniu.

Identification. named\_series Identification.lean 81

Należy również przeprowadzać test na nowe odpowiedzi w każdym odstępie od dnia trzeciego. Następnie następuje dalsze życie dla tej samej osoby zidentyfikowanej w obu listach.

Lists.overlap Lists.lean 38

Tylko B może znajdować się na listach kwalifikujących się osób w obu odstępach czasu.

Lists.not\_single Lists.lean 41

Każda lista ma dwie odrębne osoby uprawnione. Żadna z tych list nie identyfikuje jednego kandydata.

Lists.past Lists.lean 46

Eksperyment z trzema osobami nigdy nie wykorzystuje informacji, które przychodzą dopiero później.

Lists.laws Lists.lean 56

Ten konkretny schemat okablowania dla trzech osób spełnia wszystkie warunki transmisji.

Lists.pin Lists.lean 69

W tym urządzeniu, za każdym razem, gdy ludzki słup wysyła sygnał, okablowanie identyfikuje słup B i czas przypisany do tego badania.

Lists.access Lists.lean 79

Każde osobiste wyjście z urządzenia spełnia wymogi kwalifikowalności w momencie jego wystąpienia.

Lists.personal Lists.lean 84

Z B na czele przez cały czas, każdy ludzki wyjście z urządzenia występuje, gdy osoba odpowiedzialna jest żywa.

Lists.before Lists.lean 89

W przykładzie B był żywy wcześniej, martwy pierwszego dnia i wciąż martwy drugiego dnia.

## 70

**Zmiana kolejności jako przeciwprzykład do wcześniejszej definicji czasu**

Sprawdź najpierw przykład z trzema osobami, a następnie porównaj kalendarz życia z poprzednią książką. W porównaniu wcześniejsze interpretacje są uwzględniane oddzielnie.

Lists.repeated Lists.lean 92

W każdym okresie od trzeciego dnia możemy znaleźć dwa procesy z identycznymi historiami do tego momentu i różnymi odpowiedziami później.

Lists.realized Lists.lean 110

W naszym przykładzie znajdujemy unikalny pierwszy nieunikniony post i identyfikujemy B jako jego posiadacza. Ustalmy, że B po raz pierwszy wraca do życia trzeciego dnia i pozostaje przy życiu czwartego.

Lists.continued Lists.lean 116

Ten sam eksperyment z udziałem trzech osób spełnia również warunki prowadzenia testu codziennie. W ten sposób ustanawia się kontynuację życia od trzeciego dnia.

Lists.relay Lists.lean 124

Niech A i C będą na zmianę. Żywa, upoważniona osoba nadal wysyła każdą wiadomość, podczas gdy B może pozostać martwy przez cały czas.

Comparison.exact17 Comparison.lean 28

Zgodnie z interpretacją przyjętą w poprzedniej książce, punkt 17 jest równoznaczny z pierwszym powrotem do życia zgodnie z ludzką naturą w trzecim dniu.

Comparison.transport17 Comparison.lean 36

Gdy dopasujemy osobę i dzień śmierci wyraźnie, punkt 17 w poprzedniej księdze i pierwszy powrót w trzecim dniu w nowym kalendarzu sugerują siebie nawzajem.

Comparison.pattern17 Comparison.lean 41

Poprzednia książka już wymaga kontynuacji życia. Po zatwierdzeniu punktu 17 ustalony zostanie stan każdego dnia po śmierci.

Comparison.projection Comparison.lean 56

Porównaj kalendarz życia z dniem śmierci. Każdy kalendarz, który pasuje do pozycji 17, może również pasować do przykładu z poprzedniej książki, w której pasują wszystkie 31 pozycji. Ten wynik dotyczy tylko tej kolumny.

Comparison.instantiates Comparison.lean 68

Przykład z kontynuowanym życiem od trzeciego dnia pasuje do kolumny czasowej modelu z poprzedniej książki, która spełnia wszystkie 31 pozycji.

## 71

**Porównanie z pozycją 17 poprzedniego tomu**

Sprawdź tylko kalendarz życia od dnia śmierci. Pozostałe warunki z poprzedniej książki należy podać oddzielnie.

Comparison.never Comparison.lean 73

Kalendarz bez powrotu do życia nie pasuje do pozycji 17 w poprzedniej książce.

Comparison.old\_independent Comparison.lean 77

Ta sama nagrana wiadomość i osoba może zmieścić się w dwóch kalendarzach. Jeden pasuje do kolumny czasu pełnego wcześniejszego przykładu. Druga zawodzi nawet punkt 17.

Comparison. fresh\_independent Comparison.lean 87

Nawet jeśli ustalono nową odpowiedź i prawdziwy powrót do życia po śmierci, pierwsza data może się różnić. Jeden kalendarz spełnia wcześniejsze warunki czasowe, a drugi ich nie spełnia.

Comparison.alternative Comparison.lean 102

Po zidentyfikowaniu osoby i czasu, potwierdź brak życia w drugi dzień i nową osobistą odpowiedź w trzeci. Następnie następuje punkt 17 w wcześniejszym czytaniu.

Comparison.nonvacuous Comparison.lean 111

Prawidłowy zestaw danych naprawdę spełnia te dodatkowe wymagania razem. Wniosek ten jest prawdziwy bez żadnej sprzeczności między warunkami.

Comparison.complete\_time Comparison.lean 121

Z nowymi odpowiedziami każdego dnia i innymi wymaganiami, kalendarz może pasować do kompletnego wcześniejszego modelu. Wcześniejszy przykład nadal uzupełnia pozostałe kolumny.

Comparison.gaps\_matter Comparison.lean 132

Nawet przy pierwszym zgłoszeniu w trzecim dniu kalendarz z przerwami między kolejnymi dniami odpowiedzi nie spełnia wcześniejszego wymogu ciągłości. Nie pasuje do pełnej wersji punktu 17.

Comparison.read\_day Comparison.lean 143

Wybierz dowolną datę i osobę. Przy prawdziwym dopasowaniu kalendarzy, możemy sprawdzić twierdzenie o pierwszym powrocie przez nie.

## 72

**Powrót do założenia, że coś istnieje**

W każdej niepustej dziedzinie możemy wypełnić dwa przeciwstawne kalendarze życia, jeśli inne warunki matematyczne pozostawią kalendarz wolny.

Comparison.named\_route Comparison.lean 150

Pozostawiamy otwarte, która rola jest decydująca. Z sieci, dwóch list kwalifikacji i nowej odpowiedzi wywodzimy, kto podejmuje się zadania i że pierwsze odzyskanie następuje trzeciego dnia. Utożsamienie tej osoby z osobą z poprzedniego tomu wymaga osobnego argumentu.

Comparison.three\_people Comparison.lean 161

Przykład z trzema osobami przedstawia kalendarz zgodny z punktem 17 poprzedniego tomu. Daty się zestawiają. Musimy jeszcze ustalić, czy osoba w eksperymencie jest historycznym Jezusem.

Comparison.no\_name\_rescues Comparison.lean 171

W przykładzie, w którym po śmierci nikt już nie żyje, nawet swobodny wybór nazwisk i dat później nie może dać nam dopasowania do punktu 17.

Comparison.necessary\_part Comparison.lean 186

Jeśli kalendarz śmierci i życia danej osoby pasuje do kompletnego modelu z poprzedniego tomu, to pasuje też do pozycji 17 tego modelu.

Comparison.arbitrary\_name Comparison.lean 197

Wybierz dowolnego kandydata. Możemy doprowadzić do tego, że dwa kalendarze będą się zgadzać przez drugi dzień. Po tym, jeden pasuje do kolumny czasu pełnego wcześniejszego przykładu, a drugi nie spełnia pozycji 17 dla wszystkich.

Comparison.free\_background Comparison.lean 216

Każde dodatkowe tło z niepustego przykładu, które pozostawia kalendarz życia wolne nadal pozwala te dwa przeciwstawne zakończenia.

Comparison. from\_bare\_existence Comparison.lean 224

Sama niepusta domena nie gwarantuje, że ktoś umrze i powróci, jak wymaga punkt 17, ani nie wyklucza kalendarza, który pasuje do pełnego wcześniejszego przykładu.

Strony · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Wewnętrzna struktura istnienia](book-3-1.md#1)

[Przewodnik po czytaniu](README.md) · [Czytajmy razem (5)](lessons.md) · [Pase Bibliczne (66)](scripture.md) · [Pytania biblijne (265)](questions.md) · [Przesłanki (144)](premises.md) · [Wnioski (49)](claims.md)
