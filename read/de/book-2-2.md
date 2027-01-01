# Credo · 2 · Vom Dasein zu Christus? · 41–72

[Lesehandbuch](README.md) · [Gemeinsam lesen (5)](lessons.md) · [Bibelstellen (66)](scripture.md) · [Bibelfragen (265)](questions.md) · [Voraussetzungen (144)](premises.md) · [Schlüsse (49)](claims.md)

Deutsch · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Sprachindex](../../LANGUAGES.md)

> Diese Übersetzung wurde teilweise maschinell erstellt und kann Fehler enthalten. Vergleiche den Text mit dem Original, bevor du ihn im Unterricht verwendest oder weitergibst. EN kennzeichnet englische Textstellen.

Diese Lesefassung behält die ursprünglichen Seitenzahlen bei. Abbildungen, Formeln und Versuche findest du im Original.

Seiten · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Wie sagen wir "mindestens so viele"?**

Zuerst stellen wir sicher, dass wir die erforderliche Anzahl von Objekten zählen können. Dann kombiniere kleinere Fragen zu einer Tabelle mit Antworten nach Zahlen.

Equality.fill\_depth Spectrum.lean 43

Wenn man mehrere verschiedene Objekte hintereinander fragt, ergibt sich die gleiche Anzahl von verschachtelten Quantifikatoren.

Equality.makes\_space Spectrum.lean 50

Sobald wir eine bestimmte Anzahl verschiedener Objekte gefunden haben, kann keine kürzere Liste sie alle enthalten.

Equality.fill\_correct Spectrum.lean 64

Angesichts einiger unterschiedlicher Gegenstände in der Hand können wir die erforderliche Anzahl von frischen genau dann finden, wenn die Gesamtkapazität ausreicht.

Equality.atLeast\_correct Spectrum.lean 85

Der Satz, den wir für "mindestens so viele" geschrieben haben, drückt wirklich eine untere Grenze der Zählung aus.

Equality.capacity Spectrum.lean 88

Ein Raum mit einer festen Anzahl von Plätzen kann eine Gruppe genau dann beherbergen, wenn die Personen nicht zahlreicher sind als die Plätze.

Equality.sharp Spectrum.lean 98

Um zu prüfen, ob es mindestens ein weiteres Objekt gibt, gibt ein kurzer Stopp eine falsche Antwort. Im allgemeinen können wir die Grenze auf dem Scheck nicht senken.

Equality.word\_ok Spectrum.lean 109

Das Schreiben eines Programms mit Ja oder Nein als logischer Satz bewahrt seine Antwort.

Equality.yes\_branch Spectrum.lean 112

Wenn die Bedingung gilt, benötigen wir nur die erste der beiden Antworten.

Equality.no\_branch Spectrum.lean 117

Wenn die Bedingung fehlschlägt, brauchen wir nur die zweite Antwort.

## 42

**Welche Fragen liegen jenseits der Sprache selbst?**

Wir verwenden nur Logik erster Ordnung, Gleichheit und Variablen ohne weitere Bedeutung. Das Hinzufügen von Namen, Farben oder Beziehungen erfordert eine neue Studie.

Equality.profile\_correct Spectrum.lean 126

Verwandeln Sie die Antworten für jede Zählung in eine Reihe von Fragen. Bei jeder Überschreitung der gewählten Grenze wird die endgültige Antwort erneut verwendet.

Equality.profile\_depth Spectrum.lean 140

Die Fragen über die Zählungen bleiben innerhalb der gewählten Grenze für das Nisten.

Equality.sizes\_only Spectrum.lean 153

In einer Sprache mit Gleichheit allein kann jeder Satz ohne offene Variablen durch eine Kombination von Schwellenwerten auf der Zählung ersetzt werden. Das funktioniert in endlichen und unendlichen Bereichen.

Equality.spectra Spectrum.lean 165

Liste der Wahrheitswerte für jede Größe ab Null auf. Sätze, die nur Gleichheit verwenden, drücken genau die Listen aus, die sich schließlich nicht mehr ändern.

Equality.formula\_fixed Spectrum.lean 189

Da nur noch eine Stelle übrig ist, um ein Objekt zu identifizieren, und es keine zusätzlichen Namen oder Verwandtschaft gibt, bewahrt das Umbenennen alles das Urteil.

Equality. formulas\_cannot\_name Spectrum.lean 193

Wenn eine Formel dieser Art genau ein Objekt auswählt, kann es zu Beginn nicht zwei verschiedene Objekte gegeben haben.

Equality.no\_parity Spectrum.lean 197

Kein einziger Satz, der nur Gleichheit verwendet, kann testen, ob die Größe für jede positive endliche Größe gerade ist.

Equality.nat\_room Spectrum.lean 205

Wie viele Stellen wir auch benennen, es gibt genügend eindeutige natürliche Zahlen, um sie zu füllen.

Equality.no\_finiteness Spectrum.lean 209

Jeder Satz mit Gleichheit allein, der in jeder endlichen nichtleeren Domäne gilt, gilt auch in der unendlichen Domäne aller natürlichen Zahlen.

## 43

**Hier existieren und überall existieren**

Notwendigkeit ist immer relativ zu den Möglichkeiten, die wir zugeben. Etwas hier zu finden, gibt uns nicht das Recht anzunehmen, dass jeder Fall nicht leer ist.

Possibility.unavoidable Possibility.lean 21

Da jedes Ding alles mitbringen muss, was es braucht, ist ein Fall nicht leer, wenn die gemeinsame Quelle vorhanden ist.

Possibility.necessary\_iff Possibility.lean 25

Wenn alle Abhängigkeiten eingehalten werden, ist die gemeinsame Quelle in jedem Fall genau dann vorhanden, wenn jeder Fall nicht leer ist.

Possibility. one\_necessary\_source Possibility.lean 30

Kombinieren Sie die drei Regeln für eine gemeinsame Quelle mit zwei Bedingungen auf jeder Welt. Jede Welt ist nicht leer und enthält alles, was ihre Mitglieder brauchen. Dann ist überall eine einzigartige Quelle vorhanden.

Possibility. path\_characterization Possibility.lean 42

Jede Liste, die die Abhängigkeiten respektiert und A einschließt, muss B genau einschließen, wenn wir Abhängigkeiten von A nach B verfolgen können.

Possibility. robust\_necessity Possibility.lean 46

Unter allen nicht leeren Listen, die die Abhängigkeiten respektieren, ist die gemeinsame Quelle allein für jede Liste unentbehrlich.

Possibility. no\_modal\_shortcut Possibility.lean 59

Selbst mit etwas hier und einer einzigartigen Quelle im Diagramm schließt eine leere Liste aus, dass irgendetwas überall vorhanden ist.

Possibility.shifting Possibility.lean 69

A und B wechseln sich ab. Jemand ist immer anwesend, aber niemand ist immer anwesend.

Possibility. common\_by\_omission Possibility.lean 82

Angenommen, keine Liste ist leer, können wir die Abwesenheiten aus zwei beliebigen Listen kombinieren, und eine Liste ist endlich. Zumindest eine Person ist nie abwesend.

Possibility.endless\_loss Possibility.lean 106

Erhöhen Sie den Startpunkt der Liste der ganzen Zahlen weiter. Jede Liste ist nonempty und wir können sie immer weiter eingrenzen. Irgendwann fällt jede ganze Zahl aus.

Possibility. indistinguishable\_doubles Possibility.lean 114

Zwei Menschen können immer zusammen erscheinen, auch wenn alle Regeln gelten. Die ständige Präsenz allein lässt die Einzigartigkeit offen.

## 44

**Wenn Menschen zusammen anwesend sind, warum ist ihre Zahl noch unsicher?**

Wenn man die Liste so weit wie möglich einschränkt, zeigt sich nur, daß jeder, der noch da ist, immer anwesend ist. Wir müssen uns noch fragen, ob man zwei von einander unterscheiden kann.

Presence.minimum Presence.lean 23

Wenn wir Abwesenheiten kombinieren können und eine endliche Liste haben, enthält eine Liste genau die Leute, die immer anwesend sind.

Presence.iff\_minimum Presence.lean 49

Angesichts einer endlichen Liste können wir zwei beliebige Abwesenheitssätze kombinieren, wenn eine Liste existiert, die alle und nur die immer anwesenden Personen enthält.

Presence.unique\_pattern Presence.lean 55

Die Bedingungen auf den Listen gewährleisten, dass immer mindestens eine Person anwesend ist. All diese Menschen haben ein gemeinsames Erscheinungsbild.

Presence.unique\_bearer Presence.lean 61

Die Notwendigkeit einer Liste, die jedes Paar verschiedener Personen voneinander trennt, gibt uns die weitere Garantie, daß immer nur eine Person anwesend ist.

Presence.joint\_room Presence.lean 72

In dem Beispiel, in dem eine Person optional ist und alle anderen immer anwesend sind, können wir die Abwesenheiten aus zwei Listen gleichzeitig bewahren.

Presence.necessary\_room Presence.lean 80

In diesem Beispiel ist jeder außer der optionalen Person immer anwesend.

Presence.mem\_enum Presence.lean 92

Die endliche Liste der Zahlen, die wir generieren, enthält wirklich jede Zahl im angegebenen Bereich.

Presence.any\_size Presence.lean 103

Jede positive ganze Zahl kann die genaue Anzahl der Menschen sein, die immer anwesend sind. Auch wenn die Listen variieren, können diese Menschen ein einziges Erscheinungsmuster teilen.

## 45

**Wie bilden individuelle Abhängigkeiten einen Pfad?**

Hier folgen wir den Pfeilen von den Ergebnissen zurück zu den Bedingungen. Das Ende jedes Weges, die Wiedervereinigung der Zweige und die Verbindung des Diagramms lösen jeweils ein anderes Problem.

Path.one Dependence.lean 20

Eine einzelne direkte Abhängigkeit ist bereits ein Weg der Abhängigkeit.

Path.append Dependence.lean 22

Wenn du zu A gelangen kannst und anschließend von A nach B gehst, bringt dich das Verbinden der beiden Wege zu B.

Path.along Dependence.lean 27

Eine Eigenschaft, die entlang jeder Kante erhalten bleibt, bleibt bis zum anderen Ende eines beliebigen endlichen Pfades erhalten.

Ground.pinned Dependence.lean 56

Die Rückverfolgung von einem Punkt ohne Voraussetzungen führt uns nur zu diesem Punkt selbst.

Ground.bound Dependence.lean 61

Wenn jede Rückwärtssuche endet, können wir von jedem Punkt zu einem ohne weitere Voraussetzungen kommen.

Ground.normal Dependence.lean 72

Wenn jede rückwärts gerichtete Suche endet und jede Gabel sich wieder vereinen kann, erreichen wir nur einen ultimativen Ausgangspunkt von einem bestimmten Ort.

Ground.transport Dependence.lean 90

Wenn jede rückwärts gerichtete Suche endet und Zweige sich wieder verbinden können, führen zwei Punkte, die miteinander verbunden sind, wenn wir die Pfeilrichtungen ignorieren, zu demselben endgültigen Ausgangspunkt zurück.

Ground.one\_source Dependence.lean 100

Ein nicht leeres Netzwerk, die Beendigung jeder Rückwärtssuche, Zweige, die sich wieder verbinden können, und ein miteinander verbundenes Diagramm garantieren eine einzigartige gemeinsame Quelle.

Forks.without\_contact Forks.lean 11

Bewahren Sie die Endung und die Regel für Gabeln bei, lassen Sie jedoch zwei isolierte Punkte zu. Wir können die gemeinsame Quelle verlieren.

Forks.without\_join Forks.lean 28

Halten Sie Verbundenheit und Beendigung, aber lassen Sie eine Sache von zwei unabhängigen Bedingungen abhängen. Wir können die gemeinsame Quelle wieder verlieren.

## 46

**Schließt eine Quelle die Rückverfolgung für immer aus?**

Den gleichen Ort zu erreichen, ist etwas anderes als alle Wege zu einem Ende zu bringen.

Ground.near\_forward Dependence.lean 106

Jede Route, die wir entlang der Pfeile folgen könnten, bleibt offen, nachdem wir die Richtungen gelöscht haben.

Ground.near\_backward Dependence.lean 111

Löschen Sie die Richtungen und wir können auch eine Route entlang der Pfeile in umgekehrter Richtung folgen.

Ground.conditions Dependence.lean 116

Mit einer gemeinsamen Quelle gibt es keine isolierten Teile. Die Zweige jeder Gabel können sich an der Quelle treffen.

Ground.exact Dependence.lean 122

In einem nicht leeren Netzwerk, in dem jede rückwärtige Suche endet, ist eine einzigartige gemeinsame Quelle gleichbedeutend damit, mit jeder Gabel verbunden zu sein, die sich wieder anschließen kann.

Ground.unique\_primitive Dependence.lean 126

Sobald wir eine gemeinsame Quelle ohne Voraussetzungen haben, gibt es keinen zweiten unabhängigen Ausgangspunkt im Diagramm.

Ground.rank Dependence.lean 129

Wenn ein durch eine natürliche Zahl gekennzeichnetes Niveau mit jedem Rückschritt strikt abnimmt, muss die Suche beendet werden.

Forks.without\_stop Forks.lean 51

Jede Zahl hängt von einer größeren ab. Das Diagramm ist verbunden und die Zweige können sich treffen, aber wir erreichen nie einen Ausgangspunkt.

Forks. termination\_not\_required Forks.lean 76

Bei jedem Schritt können wir direkt auf Null gehen oder weiter zu größeren Zahlen gehen. Es gibt immer noch eine einzigartige gemeinsame Quelle, doch einige Wege enden nie.

## 47

**Was können wir aus den Aufzeichnungen lernen?**

Um eine Antwort nachschlagen zu können, bedarf es nur einer Korrespondenz. Es bleibt offen, ob jemand gelernt hat, es zu benutzen oder das Ergebnis kontrollieren kann.

Info.readable\_iff Information.lean 35

Wir können eine Antwort aus einem Signal allein genau dann suchen, wenn die Antwort in zwei beliebigen Situationen, die dieses Signal geben, die gleiche ist.

Info.complete\_iff Information.lean 45

Ein Signal beantwortet jede Ja-oder-Nein-Frage über die Versuche, wenn und nur wenn unterschiedliche Versuche immer unterschiedliche Signale geben.

Info.propagate Information.lean 54

Angenommen, es gibt eine gemeinsame Quelle, jede Rückwärtssuche endet und die Eingaben bestimmen die nachgelagerten Ergebnisse. Identische Datensätze an der Quelle ergeben dann identische Datensätze im gesamten Netzwerk.

Info.source\_criterion Information.lean 63

In diesem deterministischen Netzwerk kann die Quelle alle Versuche genau dann unterscheiden, wenn die Aufzeichnungen des gesamten Netzwerks sie gemeinsam unterscheiden können.

Info.first\_difference Information.lean 71

Wenn sich das Netzwerk ändert und die Eingänge die nachgelagerten Ergebnisse bestimmen, kann sich nur die Quelle ändern, während alle direkten Eingänge konstant bleiben.

Info.frozen Information.lean 83

Wenn Eingänge die nachgelagerten Ergebnisse bestimmen und jede Rückwärtssuche endet, fixiert die gemeinsame Quelle das gesamte Netzwerk.

Info.powers Information.lean 87

Wenn das Signal jeden Fall unterscheidet, ist die Fähigkeit, es auf jeden möglichen Wert einzustellen, gleichbedeutend mit der Fähigkeit, jede erreichbare Beschreibung eines Falles zu realisieren.

Info.signal\_not\_control Information.lean 96

Die gleiche Darstellung unterscheidet zwei Situationen. Ein Controller kann beides auswählen und ein anderer nur eines. Der Unterschied zu sehen, garantiert keine Kontrolle.

Info.internal\_limit Information.lean 106

Wenn jeder Staat nur eine Frage kodieren kann, wird mindestens eine Ja-oder-Nein-Frage über die Staaten in der Liste fehlen.

Info.two\_laws Information.lean 118

Zwei Punkte mit einer einzigen einseitigen Abhängigkeit erfüllen alle drei Bedingungen. Pfade enden, Zweige können sich wieder verbinden und das Diagramm ist verbunden.

Info.need\_local\_law Information.lean 129

Lassen Sie einen nachgelagerten Punkt sich von selbst verändern. Die Quelle kann feststehen, während die kombinierten Aufzeichnungen immer noch zwei Fälle voneinander unterscheiden.

## 48

**Wie können wir zwei Namen verbinden?**

Zuerst benötigen Sie konsistente Hinweise. Lesen Sie jede Verbindung derselben Person in jede Richtung und folgen Sie den Verbindungen einer nach der anderen entlang einer Kette.

Names.rev Names.lean 25

Wenn eine Kette von Hinweisen auf dieselbe Person von A nach B führt, führt sie auch von B nach A.

Names.trans Names.lean 30

Wenn die Belege A mit B als dieselbe Person verbinden und auch B auf diese Weise mit C verbinden, dann verbinden sie A mit C.

Names.same Names.lean 32

Wenn jeder Hinweis auf dieselbe Person zuverlässig ist, identifiziert eine Kette dieser Hinweise immer noch eine Person.

Names.conflict Names.lean 40

Wenn ein zuverlässiger Bericht sagt, daß Namen aus zwei verschiedenen Gruppen auf verschiedene Personen verweisen, müssen die Personen in diesen Gruppen verschieden sein.

Names.card Names.lean 48

Zwei Namen werden durch Verbindungen zur selben Person genau dann verbunden, wenn die von beiden erreichbaren Namenslisten identisch sind.

Names.faithful Names.lean 55

Ohne Konflikt können wir jeder verbundenen Gruppe von Namen eine andere Person zuweisen und alle Hinweise befriedigen.

Names.consistent Names.lean 59

Die Zuordnung aller Namen zu Personen ist möglich, wenn kein explizit unterschiedlich bezeichnetes Paar auch durch Verbindungen derselben Person verbunden ist.

Names.equality Names.lean 65

Bei konsistenten Hinweisen und ohne Begrenzung der Anzahl der Personen müssen sich zwei Namen nur auf dieselbe Person beziehen, wenn eine Kette von Hinweisen auf dieselbe Person sie verbindet.

## 49

**Wann können wir eine andere Person ausschließen?**

Können wir zwei Namen zusammenführen? Vergleichen Sie eine ähnliche Frage im Netzwerk. Wenn jeder durch eine Person gehen muss, schließt das andere erfolgreiche Teams aus?

Names.fuse Names.lean 71

Sobald wir die Zahl von B durch die von A ersetzen, haben beide die gleiche Zahl.

Names.changed Names.lean 73

Wenn wir nur zwei Gruppen von Zahlen verschmelzen, müssen alle zuvor getrennten Zahlen, die gleich werden, aus diesen beiden Gruppen stammen.

Names.can\_merge Names.lean 82

Wenn kein Hinweis darauf hindeutet, dass die beiden Gruppen verschiedene Personen benennen, passt es immer noch zu jeder bekannten Bedingung, sie als eine Person zu behandeln.

Names.inequality Names.lean 92

Bei konsistenten Hinweisen müssen sich zwei Namen auf verschiedene Personen beziehen, wenn und nur wenn mindestens ein Hinweis zwischen den beiden Gruppen besagt, dass die Personen unterschiedlich sind.

Names.undecided Names.lean 98

Da es weder eine Personkette noch Beweise für verschiedene Personen gibt, können wir einen Fall mit einer Person und einen anderen mit zwei Personen arrangieren.

Names.elimination Names.lean 104

Wenn die Liste wirklich alle einschließt und wir alle anderen Kandidaten ausgeschlossen haben, können wir denjenigen identifizieren, der übrig bleibt.

Network.aligns Network.lean 10

Im Testnetz ist die Person, die entscheidet, ob das Team alle Strecken abdeckt, genau die Person, durch die jede Strecke zu einem öffentlichen Terminal passieren muss.

Network.one Network.lean 24

Markieren Sie beide Terminals auch als Menschen. Es gibt immer noch nur eine Person, durch die alle Wege gehen müssen.

Network.both\_teams Network.lean 36

Dass eine Person alle Routen abdecken kann. Die anderen können auch erfolgreich sein, indem sie beide Terminals abdecken.

Network.weaker Network.lean 44

Selbst mit nur einer Person auf jeder Strecke können beide Teams in einer Division erfolgreich sein. Die beiden Anforderungen unterscheiden sich in ihrer Stärke.

## 50

**Welche Punkte muss jede Route durchlaufen?**

Geben Sie an, welche Punkte wir entlang eines Weges verwenden können. Wenn ein Pfad durch diese Region existiert, können wir untersuchen, welche Punkte jede Route benötigt.

Route.start Routes.lean 19

Eine Region, die eine vollständige Strecke zulässt, muss ihren Ausgangspunkt enthalten.

Route.last Routes.lean 24

Eine Region, die eine vollständige Strecke zulässt, muss auch den Bestimmungsort umfassen.

Route.relax Routes.lean 29

Erweitern Sie die Region, und alle bisher geöffneten Routen bleiben geöffnet.

Route.prepend Routes.lean 34

Fügen Sie eine Stufe vorne hinzu und fügen Sie den neuen Ausgangspunkt in der Region ein, um eine längere Route zu machen.

Route.append Routes.lean 38

Zwei Pfade, die sich in derselben Region von Ende zu Ende treffen, bilden in dieser Region ebenfalls einen Pfad.

Route.plain Routes.lean 43

Entfernen Sie die Einschränkungen an Punkten entlang des Weges und jede zuvor geöffnete Strecke bleibt geöffnet.

Route.paths Routes.lean 48

Wenn ein Pfad existiert, können wir ihm folgen, wenn jeder Punkt erlaubt ist.

Route.tails Routes.lean 53

Von jedem Punkt entlang einer zugelassenen Route können wir zum ursprünglichen Ziel weiterfahren.

Route.trim Routes.lean 58

Durch das Entfernen von Punkten, die von einem früheren Startpunkt aus nicht erreichbar sind, wird dieser Teil der Strecke durch den aktuellen Startpunkt erhalten.

RouteOrder.closed Routes.lean 71

Wenn das Rückverfolgen eines Schrittes nach dem anderen ein Ende haben muß, kann das Rückverfolgen mindestens eines Schritts nach dem anderen auch nicht ewig andauern.

RouteOrder.lower\_of\_ne Routes.lean 80

Um von A zu einem anderen Punkt B zu gelangen, braucht man mindestens einen Schritt.

RouteOrder.no\_loop Routes.lean 85

Wenn jede Rückwärtssuche endet, kann keine positive Anzahl von Schritten uns an denselben Ort zurückbringen.

## 51

**In welcher Reihenfolge müssen wir diese Punkte durchlaufen?**

Verfolgen Sie eine Nachricht vom Empfänger bis zur Quelle. Wenn jeder Weg von B zurück durch C geht, dann ist C näher an der Quelle als B oder ist B selbst.

RouteOrder.antisym Routes.lean 89

Angenommen, jede rückwärts gerichtete Suche muss enden. Wenn wir A auf B zurückverfolgen können und B auf A, dann müssen sie dieselbe Position sein.

RouteOrder.minimal Routes.lean 95

Wenn jede Rückwärtssuche endet, hat jede nicht leere Gruppe von Kandidatenpunkten mindestens einen, von dem wir zu keinem anderen Kandidaten zurückverfolgen können.

RouteOrder.self Routes.lean 108

Jede Route, die an einem Punkt beginnt, beinhaltet diesen Punkt.

RouteOrder.endpt Routes.lean 109

Alle Strecken zu einem bestimmten Zielort beinhalten dieses Zielort.

RouteOrder.transfer Routes.lean 111

Ist ein erforderlicher Punkt anders als der Ausgangspunkt, so bleibt er nach jedem ersten Schritt unvermeidlich.

RouteOrder.below Routes.lean 114

Wenn wir die Quelle erreichen können, können wir auch jeden Punkt erreichen, der auf allen Pfaden zu ihr liegt.

RouteOrder.comesAfter Routes.lean 117

Jeder Pfad zur Quelle führt durch A. Jeder Pfad von A zur Quelle führt durch B. Also muss der ursprüngliche Pfad auch durch B gehen.

RouteOrder.if\_children Routes.lean 120

Wenn ein Punkt nach jedem möglichen ersten Schritt unvermeidlich ist, ist er bereits unvermeidlich, bevor wir die Quelle erreichen.

RouteOrder.compare Routes.lean 127

Die Punkte auf jeder Strecke von einem bestimmten Ort zur Quelle haben eine Ordnung. Mindestens eine von zwei liegt auf jedem Weg von der anderen zur Quelle.

RouteOrder.nearest Routes.lean 142

Aus jeder nicht leeren Gruppe von gemeinsamen unvermeidbaren Punkten können wir diejenige auswählen, die der Quelle am nächsten ist. Alle anderen müssen es durchschreiten, um zur Quelle zu gelangen.

## 52

**Wann bedeuten Paarbesprechungen, dass eine Person durchgehend anwesend ist?**

Zählen Sie nur Punkte, die als Personen im Voraus gekennzeichnet sind. Routen können eine Maschine teilen, ohne eine einzige Person zu teilen.

Bottleneck.flip Bottleneck.lean 25

Wenn die Routen von A und B einen unvermeidlichen Punkt teilen, bewahrt das Umtauschen von A und B diese Tatsache.

Bottleneck.backwards Bottleneck.lean 29

Wenn sich die Markierungen auf zwei Pfaden nicht überschneiden, lassen sie sich durch das Umtauschen der Pfade voneinander trennen.

Bottleneck.consolidate Bottleneck.lean 35

Nehmen wir an, jeder mögliche nächste Schritt zurück auf dieser Seite teilt eine unvermeidbare Person mit der anderen Seite. Wir können eine Person finden beide Seiten müssen bereits durchlaufen.

Bottleneck.advance Bottleneck.lean 48

Wenn die Seiten keine unvermeidbare Person gemeinsam haben, kann eine Seite, die noch nicht an der Quelle ist, mindestens einen Schritt zurückgehen und diese Eigenschaft behalten.

Bottleneck.lift Bottleneck.lean 55

Angenommen, zwei Routen teilen sich keine Menschen. Wenn der Punkt, den wir hinzufügen wollen, keine Person mit der anderen Route teilt, können wir diesen Schritt sicher hinzufügen.

Bottleneck.base Bottleneck.lean 63

Wenn ein Ende bereits die Quelle ist und die beiden Seiten keine unvermeidbare Person teilen, können wir direkt zwei Wege wählen, die keine Menschen teilen.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Wenn jede Rückwärtssuche endet, haben zwei Seiten ohne unvermeidliche gemeinsame Person komplette Routen, die überhaupt keine Menschen teilen.

Bottleneck.pair\_iff Bottleneck.lean 92

Jedes Paar von Routen, die von den beiden Empfängern zurückverfolgt werden, teilt eine Person genau dann, wenn es eine Person gibt, die keine Seite vermeiden kann.

Bottleneck.common Bottleneck.lean 113

Angesichts einer Quelle und eines Empfängers, nehmen wir an, dass jede Rückwärtssuche endet und jedes Paar vollständiger Routen eine Person teilt. Unter den Menschen auf jeder Strecke ist genau einer der Quelle am nächsten.

Bottleneck.from\_gate Bottleneck.lean 130

Wenn eine Person auf jeder Route ist, werden zwei beliebige Routen natürlich diese Person treffen.

Bottleneck.criterion Bottleneck.lean 133

Unter den Bedingungen unseres Netzwerks ist die Prüfung, ob jedes Paar von Routen eine Person teilt, gleichbedeutend mit der Prüfung auf einen einzigartigen gemeinsamen Boten, der der Quelle am nächsten ist.

Bottleneck.failure Bottleneck.lean 139

Wenn keine Person auf jeder Route durch das Netzwerk ist, können wir zwei Routen auswählen, die keine Personen teilen.

## 53

**Unterschiede in dem, was wir zurück zum Absender erhalten, nachverfolgen**

Legen Sie alle Empfänger-Nachrichten zusammen. Wenn Inputs die Outputs bestimmen, führt ein Unterschied in den Outputs zu einem Unterschied vorwärts.

Transmission.trace\_change Transmission.lean 22

In einem Netzwerk, in dem Eingänge die nachgelagerten Ergebnisse bestimmen, lassen uns verschiedene Aufzeichnungen am Empfänger einen Weg der Unterschiede bis zur Quelle zurückverfolgen.

Transmission. carries\_difference Transmission.lean 40

Wenn die nachgelagerten Aufzeichnungen zwei Versuche voneinander unterscheiden, müssen die Aufzeichnungen an jedem unvermeidlichen Posten diese ebenfalls unterscheiden.

Transmission.clarity Transmission.lean 46

Wenn die eingegangenen Aufzeichnungen alle Fälle unterscheiden, so unterscheidet auch die Aufzeichnung an jedem Posten, die für jede Strecke gemeinsam ist, alle Fälle.

Transmission.source\_clear Transmission.lean 54

Wenn die empfangenen Aufzeichnungen alle Fälle unterscheiden, unterscheidet auch die Aufzeichnung an der Quelle alle Fälle.

Transmission.read\_together Transmission.lean 58

Unter diesen Bedingungen können die Quelle und der geteilte Post die gleichen Ja-oder-Nein-Fragen zu den Studien aus ihren Aufzeichnungen beantworten.

Transmission.source Transmission.lean 91

Unter den Bedingungen des vollständigen Netzes gibt es eine einzige gemeinsame Quelle. Es ist in jedem Fall vorhanden und seine Aufzeichnungen unterscheiden alle Prozesse.

Transmission.channel Transmission.lean 97

Für eine solche Quelle gibt es genau einen nächsten menschlichen Posten, der jeder Route gemeinsam ist. Sie nimmt einen anderen Platz ein als die Quelle und unterscheidet ebenso viele Prüfungen.

Transmission.combined Transmission.lean 104

Durch die Zusammenführung der beiden Argumente in einem Netzwerk wird sowohl die einzigartige gemeinsame Quelle als auch der ihr am nächsten gelegene gemeinsame Post identifiziert.

Transmission.no\_visibility Transmission.lean 111

Wenn die nachgelagerten Aufzeichnungen nicht alle Versuche unterscheiden, können wir ein Beispiel geben, bei dem die Quelle Versuche unterscheidet, die der unvermeidliche Post nicht unterscheiden kann.

## 54

**Kombination von Listen von unendlich vielen Leuten**

Beginnen Sie mit einer allgemeinen mathematischen Methode. Fügen Sie jeweils eine Person hinzu und lassen Sie eine beliebige Kette von verschachtelten Listen kombinieren.

Chain.le\_self Chain.lean 26

Jeder auf einer Liste gehört zu dieser Liste.

Chain.antisym Chain.lean 28

Wenn jede der beiden Listen die andere enthält, werden dieselben Personen aufgeführt.

Chain.trans Chain.lean 31

Jeder auf Liste A ist auf Liste B. Jeder auf Liste B ist auf Liste C. Also ist jeder auf Liste A auf Liste C.

Chain.member Chain.lean 34

Kombinieren Sie die Personen aus mehreren Listen und jede ursprüngliche Liste ist in der kombinierten enthalten.

Chain.extend Chain.lean 50

Das Hinzufügen einer ausgewählten Person hält alle bereits auf der Liste.

Chain.compareWith Chain.lean 52

Vergleichen Sie jede Stufe mit einer Stufe, die die Regel für das Hinzufügen einer Person nach der anderen erfüllt. Die andere Stufe passt entweder hinein oder enthält bereits den nächsten Schritt.

Chain.tight Chain.lean 72

Jede Stufe, die wir bauen, entspricht der Regel, dass man eine Person nach der anderen hinzufügt.

Chain.tower Chain.lean 102

Auf diese Weise angebaute Listen können verglichen werden. Von beiden muss der eine den anderen einschließen.

Chain.top Chain.lean 108

Wählen Sie einen neuen Benutzer aus, wenn jemand fehlt, und lassen Sie verschachtelte Listen kombinieren. Irgendwann können wir alle einbeziehen.

Chain.induction Chain.lean 120

Angenommen, eine Eigenschaft gilt für die leere Liste, überlebt das Hinzufügen einer Person und überlebt das Kombinieren von verschachtelten Listen. Dann gilt es für die Liste aller.

## 55

**Wie viel bedeuten drei Abstimmungsregeln zusammen?**

Mehr Ja-Stimmen können nicht schaden. Jede Stimme umzukehren, ändert das Ergebnis. Wenn man zuerst die Zeilen und zuerst die Spalten zählt, erhält man auf jeder quadratischen Tabelle die gleiche Antwort.

Selection.endpoints Selection.lean 31

Wenn mehr Ja-Stimmen nicht schaden können und die Umkehrung aller Stimmen das Ergebnis umkehrt, verliert die einstimmige Ablehnung und gewinnt die einstimmige Zustimmung.

Selection.exclusive Selection.lean 36

Nach diesen beiden Regeln können zwei Teams, die keine gemeinsamen Mitglieder haben, den Vorschlag nicht alleine vorlegen.

Selection.no\_split Selection.lean 40

Wenn alle drei Abstimmungsregeln gelten, verlieren zwei Teams, die getrennt verlieren, auch zusammen.

Selection.chain\_limit Selection.lean 68

Nehmen Sie eine Kette von verschachtelten Verlierer-Teams jeder Länge. Die drei Regeln garantieren, dass auch das kombinierte Team verliert.

Selection.single Selection.lean 86

Selbst bei unendlich vielen Wählern stellen die drei Regeln sicher, dass jemand den Vorschlag mit einer einzigen Stimme durchsetzen kann.

Selection.individual Selection.lean 95

Angenommen, mehr Ja-Stimmen können nicht schaden, und jede Stimme umzukehren, ändert das Ergebnis. Wenn eine Person allein gewinnen kann, muss der Vorschlag ohne diese Person verlieren.

Selection.identity Selection.lean 106

Wenn das Ergebnis jeder Abstimmung stets sowohl mit A’s Stimme als auch mit B’s Stimme übereinstimmt, müssen A und B dieselbe Person sein.

Selection.exactly\_one Selection.lean 109

Zusammen ergibt die drei Regeln einen einzigartigen entscheidenden Wähler. Das Ergebnis stimmt immer mit der Antwort dieser Person überein.

Selection.point\_laws Selection.lean 114

Wenn man einen entscheidenden Wähler im Voraus auswählt und die Antwort dieser Person als Ergebnis nimmt, erfüllt man wirklich alle drei Regeln.

Selection.as\_point Selection.lean 117

Wenn eine Regel mit der Stimme einer Person in jedem Stimmzettel übereinstimmt, ist es die gleiche Funktion wie die direkte Lesung dieser Stimme.

Selection.characterization Selection.lean 122

Die drei Abstimmungsbedingungen zusammen sind gleichbedeutend mit genau einem Wähler, dessen Stimme immer das Ergebnis bestimmt.

Selection.no\_anonymous Selection.lean 132

Mit zwei verschiedenen Personen können wir nicht alle drei Bedingungen einhalten und auch darauf bestehen, dass das Austauschen von zwei Stimmen das Ergebnis niemals verändert.

## 56

**Was kann sich ändern, wenn wir eine Regel fallen lassen?**

Prüfen Sie die drei Bedingungen an kleinen Beispielen. Fragen Sie dann einzeln, ob Sie allen gemeinsam helfen können und ob Sie jedem Einzelnen helfen können.

Choices.more\_mono Choices.lean 19

Wenn eine Mehrheit von drei Stimmen bereits zustimmt, kann ein weiterer Ja-Votum keinen Verlust verursachen.

Choices.more\_dual Choices.lean 25

Wenn alle drei Stimmen umgekehrt werden, wird auch das Mehrheitsresultat umgekehrt.

Choices.table\_result Choices.lean 33

Auf dem gleichen drei-Personen-Quadrat-Tisch gewinnt derjenige, der die Mehrheit in der Reihe zuerst hat, und derjenige, der zuerst die Mehrheit in der Spalte hat, verliert.

Choices.without\_exchange Choices.lean 36

Die Mehrheit bei drei Stimmen entspricht den ersten beiden Regeln. Ohne die Reihe- und Spaltenregel muss eine Person nicht über das Ergebnis entscheiden.

Choices.without\_dual Choices.lean 46

Schon eine einzige Ja-Stimme genügt für die Annahme. Diese Regel ist monoton und verträgt das Vertauschen von Zeilen und Spalten. Doch die Umkehr aller Stimmen muss das Ergebnis nicht umkehren. Also muss die Regel auch keiner bestimmten Person folgen.

Choices.without\_mono Choices.lean 62

Nehmen Sie immer das Gegenteil einer bestimmten Abstimmung. Dies respektiert die Umkehrung und die Reihenfolge des Zählens, dennoch können mehr Ja-Stimmen schaden. Die Regel kopiert niemandes Abstimmung.

Choices.common Choices.lean 82

Angenommen, der Erfolg für alle zusammen folgt den drei Regeln und kein einzelner Begünstigter hat zwei unzusammenhängende erfolgreiche Teams. Eine und dieselbe Person entscheidet dann für den Erfolg jedes Begünstigten.

Choices. joint\_can\_hide\_backups Choices.lean 99

Selbst wenn der gemeinsame Erfolg von einer Person abhängt, kann ein bestimmter Begünstigter andere Helfer haben. Überprüfen Sie "alle zusammen" und "jede Person" einzeln.

## 57

**Wem begegnen wir auf jedem Weg?**

Ein Team ist erfolgreich, wenn jede vollständige Route mindestens einem Teammitglied entspricht.

Cuts.increasing Cuts.lean 23

Sobald ein Team alle Übertragungswege abdeckt, hält das Hinzufügen von Leuten jede Route abgedeckt.

Cuts.presence Cuts.lean 28

Mit einem Empfänger und einer erreichbaren Quelle kann jemand jede Route alleine genau abdecken, wenn diese Person auf jeder Route ist.

Cuts.all\_or\_none Cuts.lean 40

Wenn ein Team scheitert, müssen die übrigen Menschen Erfolg haben. Diese Bedingung ist gleichbedeutend mit der Forderung, dass jedes Paar von Routen eine Person teilt.

Cuts.sole Cuts.lean 61

Alle außer einer bestimmten Person scheitern sogar zusammen genau dann, wenn es eine Route gibt, die keinen anderen Boten trifft.

Cuts.exact\_person Cuts.lean 76

Der Erfolg eines Teams hängt nur davon ab, ob eine bestimmte Person genau dann beitritt, wenn jede Route auf diese Person trifft und mindestens eine Route nur auf diese Person trifft.

Cuts.dual\_point Cuts.lean 89

In einem Netzwerk mit einer Wurzel, in dem die Rückverfolgung immer endet, ist genau eine Seite jeder Abteilung erfolgreich, wenn und nur wenn jemand auf jeder Route ist und die einzige Person auf mindestens einer Route ist.

Cuts.coincide Cuts.lean 103

Für diese Regeln über die Abdeckung von Strecken, wenn genau eine Seite in jeder Division erfolgreich ist, gelten bereits alle drei Abstimmungsbedingungen.

Cuts.no\_second Cuts.lean 111

Wenn genau eine Seite in jeder Division erfolgreich ist, können zwei verschiedene Leute nicht alle Routen alleine abdecken.

## 58

**Hilfsbereit und hilfsbereit sein**

Es gibt zwei Möglichkeiten, einen Gutschein zu verwenden. Zunächst ist festzulegen, was getan werden kann und was es kostet. Dann vergleichen Sie die Auswahl unter verschiedenen Methoden der Bewertung.

Gift.singles Gift.lean 23

Wenn Namen keinen Unterschied zur Punktzahl bewirken, sollten zwei Ergebnisse, die nur einer Person zugute kommen, gleiche Punkte haben.

Gift.strict\_iff Gift.lean 31

Angenommen, alle einzelnen Empfänger zählen gleich und eine weitere Person zu helfen, verbessert immer das Ergebnis. Eine Alternative schlägt es ausdrücklich, nur einer Person zu helfen, wenn es mindestens zwei hilft.

Gift.capacity Gift.lean 57

Nach den Abstimmungsregeln, wenn jede Person kein unabhängiges Backup-Team hat, kann genau ein Teilnehmer alleine Erfolg bringen und wird von jedem erfolgreichen Team benötigt.

Gift.outcome Gift.lean 74

Wenn der Schlüsselteilnehmer alleine profitieren kann und seinen eigenen Anteil aufgibt, profitieren genau die anderen Leute.

Gift.offered Gift.lean 78

Unter diesen Annahmen über Fähigkeiten und Punkte gibt es eine einzigartige Schlüsselperson, die ihren Nutzen auf andere übertragen kann. Das Ergebnis wird nur dann verbessert, wenn mindestens zwei weitere Personen davon profitieren.

Gift.still\_more Gift.lean 90

Wenn man einer bestimmten Person zusätzliche Punkte gibt, kann man immer noch die Regel bewahren, dass alle aktuellen Empfänger beibehalten und ein weiterer hinzugefügt wird, um das Ergebnis zu verbessern.

Gift.reversal Gift.lean 101

Bei den gleichen beiden Verwendungen des Gutscheins kann die Präferenz dadurch umgekehrt werden, wenn man nur sich selbst zusätzliches Gewicht verleiht und gleichzeitig jeden zusätzlichen Empfänger wertschätzt.

Roster.sample Roster.lean 10

Mit genügend unterschiedlichen Objekten auf einer Liste können wir jede von einer gegebenen Anzahl von Etiketten mit einem anderen Objekt vergleichen.

Roster.expand Roster.lean 25

Wenn wir jede Person in A mit einer anderen Person in B zuordnen können, dann bietet B Platz für mindestens genauso viele Personen wie A.

Roster.capacity\_of Roster.lean 29

Wenn jeder in eine endliche Anzahl von separaten Sitzen passt, gibt es eine genaue Anzahl. Wir können so viele Leute auflisten und nicht mehr.

Roster.finite\_score Roster.lean 41

Für jede endliche Bevölkerung gibt es eine Methode der Bewertung, die Namen und Belohnungen ignoriert, die einer weiteren Person helfen, während alle früheren Empfänger beibehalten werden.

Roster.test\_case Roster.lean 81

Geben Sie drei Personen die gleichen Möglichkeiten, einen Gutschein einzulösen. Zwei Möglichkeiten, einen zusätzlichen Empfänger zu bewerten, können sich über die Aufgabe des Gutscheins noch widersprechen.

## 59

**Das Timing einer Nachricht und die Lebensdauer ihres Absenders**

Zwei Versuche haben identische frühere Eingaben und unterschiedliche spätere Antworten. Am unvermeidlichen Posten muss die Person noch lebend persönlich sprechen.

History.view\_iff History.lean 54

Zwei Datensätze stimmen bis zu einer Zeit überein, wenn sie in jedem Moment zu oder vor dieser Zeit übereinstimmen.

History.causal History.lean 62

Wenn Eingänge bis zu jedem Zeitpunkt die Ergebnisse bis zu diesem Zeitpunkt bestimmen, bestimmt die gesamte Eingabehistorie das gesamte Ergebnis.

History.lost\_signal History.lean 68

An einem Posten, der für eine lebende Person reserviert ist, die persönlich spricht, geht keine Nachricht aus, wenn diese Person tot ist.

History.silent History.lean 74

Angenommen, die früheren Aufzeichnungen stimmen überein, die Person bleibt während des späteren Intervalls tot und niemand kann an ihrer Stelle eine Nachricht senden. Die Aufzeichnungen am Posten stimmen in beiden Versuchen noch überein.

History.living\_window History.lean 85

Wenn frühere Eingaben übereinstimmen, aber neue Antworten sich unterscheiden, und der Unterschied muss durch einen Posten gehen, in dem nur eine lebende Person persönlich sprechen kann, war diese Person für mindestens einen Moment dazwischen am Leben.

History.actual\_again History.lean 94

Verknüpfen Sie einen bestätigten Tod mit einem späteren Moment, in dem dieselbe Person lebt. Dies gibt die Reihenfolge des Wiederlebens nach dem Tod an.

History.same\_bearer History.lean 101

Unter den Bedingungen des vollen Netzwerks, nehmen wir an, dass dieselbe unvermeidbare Person wirklich gestorben ist. Eine neue Antwort, die die Voraussetzungen für eine persönliche Rede erfüllt, deutet darauf hin, dass die Person innerhalb des angegebenen Zeitraums wieder am Leben war.

History.next\_slot History.lean 110

Wenn sich der Zeitabstand auf das nächste Intervall verkleinert, findet die betreffende Tätigkeit in diesem Intervall statt.

History.fresh\_origin History.lean 117

In einem Netzwerk, in dem sich nachgelagerte Punkte nicht ohne Grund ändern oder die Zukunft sehen können, muss eine Differenz in neuen Antworten eine neue Differenz an der Quelle widerspiegeln.

## 60

**Testen von voraufgezeichneten und Live-Antworten**

Ein Terminal ist nur mit einem Relaispfosten verbunden. Das Wechseln der Verdrahtung kann die Ausgabe unverändert lassen, also können Aufzeichnungen allein dazu führen, dass wir die falsche Person als unvermeidlich identifizieren.

Relay.src Relay.lean 34

Bei der Verdrahtung im Relais-Experiment führt jeder Punkt zu derselben Quelle zurück, die von keinem anderen Punkt abhängt.

Relay.graph Relay.lean 43

Diese Verdrahtung erfüllt die drei Bedingungen. Wenn man die Enden rückwärts verfolgt, können die Zweige wieder zusammengefügt werden und das ganze Diagramm ist verbunden.

Relay.gate Relay.lean 52

Der mit dem Terminal verbundene Messenger befindet sich auf jeder vollständigen Route.

Relay.short Relay.lean 63

Für jedes Terminal können wir eine vollständige Route mit nur drei Punkten angeben, dem Terminal, der Person, die damit verbunden ist, und der Quelle.

Relay.unique\_gate Relay.lean 69

Folgen Sie der kürzesten Route. Kein anderer Boten als der, der mit dem Terminal verbunden ist, kann auf jeder Route sein.

Relay.first Relay.lean 77

Dieser Boten ist der gemeinsame Boten, der der Quelle am nächsten ist.

Relay.signal Relay.lean 91

Senden Sie ein Signal zum gewählten Zeitpunkt, und die Signaldatei unterscheidet die beiden Eingangswerte.

Relay.echo Relay.lean 96

Wenn der Empfang dem Versand nicht vorangehen kann und zwei Versandprotokolle bis zu einem bestimmten Zeitpunkt übereinstimmen, kann eine verspätete Lieferung keinen früheren Unterschied erzeugen.

Relay.causalPast Relay.lean 106

Wenn eine Nachricht bei oder vor dem Empfang gesendet wird, verwendet dieses Relais-Experiment keine Eingabe, bevor sie existiert.

Relay.laws Relay.lean 117

Wenn das Senden dem Empfang vorangeht oder sie zusammen geschehen, erfüllt das Relais-Experiment alle hier aufgeführten Netzwerkbedingungen.

## 61

**Wie wirkt sich der Zeitunterschied auf unser Urteilsvermögen aus?**

Intervall 0 für das Leben vor dem Tod und Intervall 1 für den Tod. Vergleichen Sie die Erläuterungen einer Nachricht, die nur im Intervall 2 eingegangen ist.

Relay.original Relay.lean 128

Die Quelle im Experiment ist in jedem Fall vorhanden und ihre Aufzeichnung unterscheidet alle Fälle.

Relay.channel Relay.lean 131

Die unvermeidliche Post nimmt einen anderen Punkt als die Quelle ein und übermittelt genügend Informationen, um jeden Fall zu unterscheiden.

Relay.chosen\_iff Relay.lean 135

Eine Person ist der erste unvermeidliche Vermittler, den wir suchen, wenn und nur wenn die Verbindung tatsächlich durch diese Person geht.

Relay.timing Relay.lean 141

In diesem Experiment erfordert eine neue Antwort das Versenden nach der ursprünglichen Grenze und den Empfang innerhalb der neuen Frist. Diese Voraussetzungen sind ebenfalls ausreichend.

Relay.involved Relay.lean 170

Jeder menschliche Post gibt seine Ausgabe zur gleichen Zeit. Die Forderung, daß nur die Lebenden sprechen, ist daher gleichbedeutend mit der Forderung, daß alle diese Menschen leben, wenn sie senden.

Cases.died Cases.lean 26

In beiden Kalendern war die Person, die wir auswählten, schon früher am Leben und schon am ersten Tag tot.

Cases.recovered Cases.lean 30

In diesen Kalendern bestimmt der Wechsel auf eine spätere Wiederauferstehung genau, ob die auserwählte Person wieder lebt.

Cases.still Cases.lean 39

Auf dem Kalender ohne Wiederauferstehung bleibt diese Person vom ersten Tag an tot.

Cases.old Cases.lean 57

Eine im Voraus gemachte Aufzeichnung ermöglicht es dem Menschen, später wieder zu leben oder für immer tot zu bleiben. Beide Fälle passen zum Experiment.

Cases.newTrial Cases.lean 62

Die Alternative, in der die Person wieder lebt und zu diesem Zeitpunkt eine neue Antwort gibt, erfüllt ebenfalls alle Bedingungen.

Cases.late\_but\_old Cases.lean 67

Keine Verzögerung bei der Lieferung der früheren Aufzeichnung macht sie zu einer neuen Antwort im Sinne von identischen früheren Aufzeichnungen, auf die andere Antworten folgen.

## 62

**Wie funktioniert ein im Voraus ausgewähltes Skript?**

Schicken Sie mir zu Beginn eine Nummer. Ein automatisches System wählt damit eine Antwort aus. Diese Konstruktion erlaubt jede Suchtabelle und lässt ihre Realisierbarkeit offen.

Archive.coding Archive.lean 38

Setzen Sie einen gemeinsamen Formatmarker auf jede öffentliche Aufzeichnung und wir können immer noch sagen, welcher ursprüngliche Inhalt derselbe war.

Archive.key\_read Archive.lean 42

Geben Sie jedem Versuch eine eigene Nummer. Einmal gelesen unterscheidet es die Versuche.

Archive.read Archive.lean 47

Wenn die öffentlichen Aufzeichnungen von Anfang an voneinander getrennt waren, bleibt sie durch die Anwendung desselben Veröffentlichungsformats getrennt.

Archive.key\_iff Archive.lean 51

In dieser Konstruktion können zwei verschiedene Versuche bei der Quelle oder dem Schlüsselposten identische Historien haben, bevor die Nummer gesendet wird.

Archive.causal\_iff Archive.lean 67

Wir können alle Datensätze rechtzeitig veröffentlichen, ohne zukünftige Informationen frühzeitig zu verwenden, genau wenn verschiedene Studien identische Ergebnisse haben, bevor die Zahl ankommt.

Archive.laws Archive.lean 89

Wenn die Versuche eindeutige Aufzeichnungen haben und sich keine unterscheiden, bevor die Zahl ankommt, erfüllt unser System alle Anforderungen für das Netzwerk.

Archive.role Archive.lean 99

Das vorher vereinbarte System hat noch eine gültige gemeinsame Quelle und einen unvermeidlichen Posten, der alle unterscheidenden Informationen weitergibt.

Archive.active Archive.lean 105

Solange jeder noch lebt, wenn die Nummer übergeben wird, respektiert die spätere automatische Veröffentlichung die Regel, dass Menschen nur noch lebendig persönlich sprechen.

Archive.fresh\_iff Archive.lean 112

Mit der richtigen zeitlichen Reihenfolge erscheint ein neuer Unterschied genau dann, wenn die Zahl nach dem ursprünglichen Cut-Off ausgeht und die öffentlichen Aufzeichnungen durch die neue Frist abweichen.

## 63

**Wie lange brauchen wir eine öffentliche Aufzeichnung?**

Ohne eine unabhängige Begrenzung, wann das Skript gewählt wurde, können wir jede öffentliche Botschaft genau gleich halten und immer noch entgegengesetzte Ergebnisse für das Leben geben.

Archive.recordable Archive.lean 147

Angenommen, jeder Prozess hat eine eindeutige öffentliche Aufzeichnung. Wenn wir zu Beginn Nummern vergeben, können wir diese genauen Aufzeichnungen liefern, ob die Person später ins Leben zurückkehrt oder nicht.

Archive.no\_public\_test Archive.lean 155

Erlauben Sie, dass das Skript im Voraus gewählt wird, und sogar ein öffentlicher Datensatz beliebiger Länge kann zwei gegensätzliche Lebenskalender passen. Beide bestehen die Netzwerkprüfungen.

Archive.compatible\_live Archive.lean 163

Einige Aufzeichnungen, die erst später auseinandergehen, können auch von einer Person stammen, die zum Leben zurückgekehrt ist und vor Ort antwortet. Diese erfüllen die Voraussetzungen für eine wirklich neue Antwort.

Archive.remove\_duplicates Archive.lean 171

Behandeln Sie identische öffentliche Datensätze als eine einzige Ausgabe. Jeder ursprüngliche Versuch kann immer noch seinen vollständigen Datensatz wiederherstellen.

Archive.nobody Archive.lean 184

In einer Geschichte von zwei Menschen, stirbt einer und bleibt tot, während der andere am Leben bleibt. Niemand lebt nach dem Tod wieder.

Archive.stronger\_target Archive.lean 194

Wenn wir es zulassen, daß im Voraus Vorkehrungen getroffen werden, kann selbst eine Aufzeichnung, die einem bestimmten persönlichen Weg folgt, keine stärkere Behauptung garantieren, daß jemand nach dem Tod wieder leben muß.

Archive.existence\_only Archive.lean 202

Wenn ein Anspruch erfordert, dass mindestens eine Person nach dem Tod wieder lebt, kann die bloße Existenz von etwas sie nicht über jeden nicht leeren Bereich und jeden Kalender des Lebens hinweg etablieren.

Archive.both\_signs Archive.lean 209

In demselben nichtleeren Bereich können wir dafür sorgen, daß jemand nach dem Tod wieder lebt oder daß niemand dies tut.

Archive.all\_logs Archive.lean 217

Wenn wir die Vorauswahl eines Skripts und unbegrenzte Suchtabellen zulassen, erlaubt jeder Satz öffentlicher Aufzeichnungen entgegengesetzte Ergebnisse für das Leben. Dazu gehören auch wiederholte Aufzeichnungen.

## 64

**Was kann die gleiche Nachricht ausschließen?**

Die Feststellung der öffentlichen Aufzeichnungen unterscheidet sich von der Feststellung der vollständigen Aufzeichnungen an jedem Punkt. Selbst letzteres kann das spätere Leben unsicher machen.

Cases.fresh Cases.lean 70

Das Beispiel einer Antwort vor Ort erfüllt die Anforderung identischer früherer Aufzeichnungen und unterschiedlicher neuer Antworten am zweiten Tag.

Cases.same\_visible\_history Cases.lean 73

Eine frühere Aufnahme und eine Antwort vor Ort können dieselbe Verdrahtung verwenden und zu jeder Zeit an jedem öffentlichen Terminal identische Aufzeichnungen liefern.

Cases.output\_is\_sensitive Cases.lean 79

Sogar Antworten, die zwei unterschiedliche Eingaben genau wiedergeben, können im Voraus aufgezeichnet worden sein.

Cases.both Cases.lean 86

Richte die Namen, die Routen und alle Nachrichten im Netzwerk. Wir haben immer noch einen Kalender, in dem die Person wieder lebt und einen, in dem die Person es nie tut.

Cases.even\_identified Cases.lean 94

Selbst wenn die gleiche Person die Rolle des Ursprungs und des Boten erfüllt, erlaubt die frühere Aufzeichnung immer noch beide Ergebnisse für das Leben.

Cases.strong\_independence Cases.lean 100

All diese strukturellen Bedingungen zusammen mit einem bestätigten Tod garantieren weder eine spätere Wiederaufnahme des Lebens noch eine fortgesetzte Abwesenheit des Lebens.

Cases.stronger Cases.lean 108

Wenn eine stärkere Behauptung verlangt, dass die ausgewählte Person nach dem Tod wieder lebt, können die Bedingungen, die diese Experimente teilen, diese stärkere Behaupfung auch nicht garantieren.

Cases.from\_existence Cases.lean 113

In diesem Modell kann die bloße Tatsache einer nicht leeren Domäne sicherlich keine Behauptungen begründen, die selbst die stärkeren experimentellen Bedingungen nicht begründen können.

Cases.next\_life Cases.lean 120

Angenommen, nur diese Person kann persönlich an der Post sprechen, die Person ist am ersten Tag tot und am zweiten Tag erscheint eine wirklich neue Antwort. Die Person ist am zweiten Tag am Leben.

## 65

**An welchem Tag lebt die Person erstmals wieder?**

Testen Sie eine automatisierte Antwort, wobei eine Person zwei Rollen und die gleichen Datensätze unter unterschiedlichen Leitungen separat ausfüllt. Das Datum benötigt noch Beweise für beide Grenzen.

Cases.realized Cases.lean 128

Wir können ein konkretes mathematisches Beispiel für das bedingte Argument oben aufschreiben. Die Voraussetzungen passen zusammen.

Cases.machine Cases.lean 131

Lassen Sie eine Maschine antworten, nachdem die Person gestorben ist, und selbst eine wirklich neue Antwort später gibt keine Garantie dafür, daß die Person wieder am Leben war.

Cases.no\_identification Cases.lean 139

Behalten Sie das Experiment, den Tod und die spätere Antwort. Eine Person kann sowohl die Quelle als auch den Post ausfüllen, oder zwei Personen können sie separat ausfüllen.

Cases. same\_records\_different\_gate Cases.lean 148

Halten Sie die Nachrichten an jeder Stelle und ändern Sie nur die Verdrahtung. Eine andere Person kann derjenige werden, durch den jeder Weg gehen muss.

Calendar.unique\_time Calendar.lean 19

Nach einem Tod können zwei verschiedene Daten nicht beide der erste Tag des Wiederauflebens sein.

Calendar.interval Calendar.lean 22

Um eine erste Rückkehr an einem bestimmten Tag festzustellen, schließt man das Leben in der dazwischen liegenden Zeit aus und bestätigt das Leben bis zu diesem Tag. Zusammen reichen diese auch aus.

Calendar.third\_iff Calendar.lean 34

Der Todestag zählt als erster Tag. Eine erste Rückkehr am dritten Tag bedeutet genau, dass die Person am zweiten Tag noch tot und am dritten Tag noch am Leben ist.

Calendar.date Calendar.lean 48

Wenn die Person an jedem früheren Tag in der Zeitspanne tot ist und eine neue Antwort, die die Überprüfung dieser Person anfordert, an der Frist erfolgt, können wir den ersten Tag zurück zum Leben identifizieren.

Calendar.inclusive Calendar.lean 56

Kombinieren Sie Tod, fortgesetzte Abwesenheit des Lebens am zweiten Tag, eine neue Antwort am dritten Tag und die Regel, die eine persönliche Antwort in einem Netzwerk erfordert. Wir bekommen eine erste Rückkehr am dritten Tag und eine Zeit des Lebens nach dem Tod.

## 66

**Wie genau präzisiert eine frische Antwort den Tag?**

Halte die Antworten fest und ändere nur den Kalender des Lebens. Finden Sie die Einträge, auf denen "lebendig" stehen muss, und die, die möglicherweise leer bleiben.

Calendar.dies Calendar.lean 73

Egal welches Rückkehrdatum wir für diesen Kalender wählen, der erste Tag entspricht der Definition von tot sein.

Calendar.when Calendar.lean 76

Auf einem Kalender, in dem das Leben von einem bestimmten Tag an fortgesetzt wird, ist das wirklich der erste Tag des Wiederauflebens.

Calendar.test\_at Calendar.lean 84

Wenn die Person zum Zeitpunkt des Versands zurückkehrt und zum Zeitpunkt des Empfangs sendet, können Tod, persönliche Sprache und Übertragung alle die Bedingungen für diese Art von Experiment erfüllen.

Calendar.any\_time Calendar.lean 91

Halten Sie die neue Antwort und alle Sendedaten fest. Die erste Rückkehr ins Leben kann auf jeden Tag nach Tag eins bis einschließlich des Tages der Antwort fallen.

Calendar.fixed\_data Calendar.lean 98

Die gleiche Antwort am dritten Tag passt sowohl zu einer Rücksendung am zweiten Tag als auch zu einer ersten Rücksendung am dritten Tag.

Calendar.actual\_third Calendar.lean 106

Ein konkretes Beispiel ist der Tod am ersten Tag, kein Leben am zweiten Tag, eine neue Antwort am dritten Tag und eine erste Rückkehr an diesem Tag. Diese Bedingungen können zusammen bestehen.

Coverage.sound Coverage.lean 26

"Ein Mensch kann nur sprechen, wenn er noch lebt" verlangt genau, dass jeder Moment persönlicher Sprache zu den Momenten des Lebens gezählt wird.

Coverage.range Coverage.lean 31

Angesichts der bekannten Zeiten und der Reichweite des möglichen Lebens liegen die erlaubten Kalender genau zwischen diesen Grenzen und schließen jeden Tag der persönlichen Sprache ein.

Coverage.extremes Coverage.lean 38

Wann immer die Bedingungen eine Lösung haben, liefern sowohl die kleinste als auch die größte mögliche Anzahl an lebenden Tagen gültige Kalender.

Coverage.complete Coverage.lean 47

Egal, wie viele Daten wir nennen, um zu überprüfen, ob die erforderlichen Staaten jeden erlaubten Kalender einhalten, müssen wir nur die beiden extremen Kalender überprüfen.

## 67

**Wie weit können wir die Aufzeichnung der Tätigkeit erweitern?**

Vergleiche die Frage nach jedem Intervall mit der Frage nach vielen oder sogar unendlich vielen Malen.

Coverage.forced Coverage.lean 57

Da es keine anderen Gesetze über das Leben gibt, ist ein Tag garantiert ein Tag des Lebens, genau wenn die vorhandenen Aufzeichnungen oder bestätigte persönliche Rede es erfordern.

Coverage.excluded Coverage.lean 61

Wenn die Einschränkungen zusammenpassen, muss die Person an einem bestimmten Tag tot sein, genau an dem Tag, an dem die erlaubte Lebensdauer sie ausschließt.

Coverage.after\_iff Coverage.lean 65

Um das Leben mindestens einmal nach einem bestimmten Tag zu garantieren, muss eine Aufzeichnung oder persönliche Rede mindestens einen späteren Tag zu einem Tag des Lebens machen.

Coverage.finite\_limit Coverage.lean 74

Wenn unabhängige Garantien und persönliche Nachrichten zu einem endlichen Datum aufhören, können wir immer einen späteren Tag ohne Leben hinzufügen. Das fortgesetzte Leben für immer bleibt unbewiesen.

Sequence.earlier Sequence.lean 15

Wenn die früheren Aufzeichnungen zweier Versuche durchweg übereinstimmen, können wir den Cutoff früher verschieben und die spätere Differenz der Antworten bleibt weiterhin bestehen.

Sequence.forever Sequence.lean 21

Der Tod, die fortgesetzte Abwesenheit des Lebens am nächsten Tag, eine erforderliche persönliche Rolle und wirklich neue Antworten jeden Tag vom dritten Tag an genügen, um das fortgesetzte Leben Tag für Tag vom dritten Tag aus zu etablieren.

Sequence.past Sequence.lean 46

Ein System, das zu einem bestimmten Zeitpunkt in jeder Prüfung nur ein Signal sendet, kann ausschließlich auf Informationen beruhen, die zu einem bestimmten Zeitpunkt bereits vorhanden sind.

Sequence.laws Sequence.lean 53

Wenn alle Versuche unterschiedliche Signalzeiten haben, erfüllt diese Einzelsignalanordnung die Netzwerkbedingungen.

Sequence.base Sequence.lean 67

Selbst mit einem Signal pro Versuch können wir eine gemeinsame Quelle und einen unvermeidlichen Posten haben, der alle Informationen weitergibt.

## 68

**Ein anhaltender Strom von Antworten und ein anhaltendes Leben**

Die tägliche Prüfung ab dem dritten Tag ist die beste Garantie für die Zeit. Um die Person zu identifizieren, brauchen wir noch zwei überlappende Aufzeichnungen der Erlaubnis.

Sequence.voice Sequence.lean 74

Diese Prüfungen erfüllen die Regel der persönlichen Rede, wenn und nur wenn jeder Sprecher in jedem Moment lebt, in dem diese Person sprechen könnte.

Sequence.ask Sequence.lean 84

Vergleichen Sie einen Versuch mit einem früheren Signal mit einem Versuch mit einem späteren Signal. Wir können einen neuen Unterschied erkennen, wenn das frühere Signal ausgeht.

Sequence.repeated Sequence.lean 100

Die Versuche sind so zu gestalten, daß ab dem dritten Tag jeden Tag ein Signal möglich ist. Wir können dann Tag für Tag neue Antworten testen.

Sequence.achieved Sequence.lean 106

Wir geben ein konkretes Beispiel, das alle Netzwerkbedingungen erfüllt: Tod am ersten Tag, kein Leben am zweiten Tag und ein Test für neue Antworten jeden Tag ab dem dritten Tag.

Sequence.intermittence Sequence.lean 120

Selbst unendlich viele gültige neue Antworten an den Tagen drei, fünf, sieben usw. lassen Platz für einen Tag ohne Leben dazwischen.

Identification.utterance Identification.lean 20

Wenn sich die Versuche nur um ein Intervall unterscheiden und identische frühere Aufzeichnungen verschiedenen neuen Antworten weichen, sendet die unvermeidliche Post tatsächlich etwas in diesem Intervall in mindestens einem Versuch.

Identification. earlier\_source Identification.lean 38

In diesem deterministischen Netzwerk ist die Überprüfung, ob frühere Datensätze im gesamten Netzwerk übereinstimmen, gleichbedeutend mit der Überprüfung nur der früheren Datensätze an der gemeinsamen Quelle.

Identification.listed Identification.lean 46

Wenn nur Personen in der Liste Nachrichten versenden dürfen, muss die Person, die in der Zeit zwischen der neuen Antwort und der unvermeidlichen Nachricht steht, in der Liste stehen.

Identification.identify Identification.lean 54

Zwei Intervalle geben neue Antworten. Wenn die gleiche Person den gleichen Posten innehat und nur ein Kandidat auf beiden Listen der berechtigten Personen steht, können wir diese Person identifizieren.

## 69

**Wie können zwei Tests B identifizieren?**

Prüfen Sie nach dem allgemeinen Argument zur Identifizierung einer Person drei feste Kandidaten nacheinander. Eine Liste sagt uns, wer berechtigt ist. Wir müssen noch feststellen, wer gehandelt hat.

Identification.named\_date Identification.lean 63

Verwenden Sie das Netzwerk und die beiden Antworten, um den gemeinsamen Posten und die Person, die ihn innehat, zu identifizieren. Hinzu kommt der bestätigte Tod, kein Leben am zweiten Tag und die persönliche Sprechregel, um eine erste Rückkehr am dritten Tag festzustellen.

Identification. named\_series Identification.lean 81

Auch erfordern einen Test für neue Antworten in jedem Intervall ab dem dritten Tag. Dann folgt die Weiterführung des Lebens für dieselbe Person, die in den beiden Listen identifiziert ist.

Lists.overlap Lists.lean 38

Nur B kann in beiden Intervallen auf den Listen der berechtigten Personen stehen.

Lists.not\_single Lists.lean 41

Jede Liste hat zwei verschiedene berechtigte Personen. Keine der Listen allein identifiziert einen einzigen Kandidaten.

Lists.past Lists.lean 46

Das Drei-Personen-Experiment nutzt niemals Informationen, die erst später eintreffen.

Lists.laws Lists.lean 56

Dieses spezielle Schaltplan für drei Personen erfüllt alle Bedingungen für die Übertragung.

Lists.pin Lists.lean 69

In diesem Gerät identifiziert die Verdrahtung jedes Mal, wenn ein menschlicher Posten ein Signal sendet, den Posten B und die Zeit, die dieser Probe zugewiesen ist.

Lists.access Lists.lean 79

Jede persönliche Ausgabe aus dem Gerät erfüllt die Zulassungsvoraussetzungen zu dem Zeitpunkt, zu dem sie erfolgt.

Lists.personal Lists.lean 84

Wenn B die ganze Zeit verantwortlich ist, tritt jeder menschliche Ausgang aus dem Gerät auf, während die verantwortliche Person lebt.

Lists.before Lists.lean 89

Im Beispiel war B früher am Leben, am ersten Tag tot und am zweiten Tag noch tot.

## 70

**Abwechslung als Gegenbeispiel zur früheren Definition von Zeit**

Überprüfen Sie zuerst das Beispiel mit den drei Personen und vergleichen Sie dann den Lebenskalender mit dem vorherigen Buch. Der Vergleich führt die früheren Auslegungen separat ein.

Lists.repeated Lists.lean 92

In jedem Intervall vom dritten Tag an finden wir zwei Prozesse mit identischen Geschichten bis zu diesem Zeitpunkt und unterschiedlichen Antworten danach.

Lists.realized Lists.lean 110

In dem Beispiel, das wir erstellt haben, finden wir eine einzigartige erste unvermeidbare Post und identifizieren B als deren Inhaber. Wir stellen fest, dass B erst am dritten Tag wieder zum Leben erwacht und am vierten Tag am Leben bleibt.

Lists.continued Lists.lean 116

Das gleiche Experiment mit drei Personen erfüllt auch die Voraussetzungen, um den Test täglich fortzusetzen. Dadurch wird festgestellt, daß das Leben vom dritten Tag an fortgesetzt wird.

Lists.relay Lists.lean 124

A und C sollen sich abwechseln. Eine lebende, autorisierte Person sendet immer noch jede Nachricht, während B die ganze Zeit tot bleiben kann.

Comparison.exact17 Comparison.lean 28

Nach der im vorigen Buch übernommenen Lesart entspricht Punkt 17 einer ersten Wiederbelebung nach menschlicher Natur am dritten Tag.

Comparison.transport17 Comparison.lean 36

Sobald wir die Person und den Tag des Todes explizit aufeinander abgestimmt haben, deuten Punkt 17 im vorherigen Buch und die erste Rückkehr am dritten Tag im neuen Kalender einander an.

Comparison.pattern17 Comparison.lean 41

Das vorherige Buch erfordert schon, dass das Leben weitergeht. Wenn Punkt 17 gilt, ist jeder Tag nach dem Tod abgeschlossen.

Comparison.projection Comparison.lean 56

Vergleichen Sie den Kalender des Lebens mit dem Tag des Todes. Jeder Kalender, der zu Punkt 17 passt, kann auch ein Beispiel aus dem vorherigen Buch passen, in dem alle 31 Punkte zutreffen. Dieses Ergebnis betrifft nur diese Spalte.

Comparison.instantiates Comparison.lean 68

Das Beispiel mit fortgesetzter Lebensdauer ab Tag drei entspricht der Zeitspalte eines Modells im vorherigen Buch, das alle 31 Elemente erfüllt.

## 71

**Vergleich mit Position 17 des vorhergehenden Bandes**

Überprüfen Sie nur den Kalender des Lebens vom Tag des Todes. Wir müssen noch die anderen Bedingungen des vorherigen Buches separat liefern.

Comparison.never Comparison.lean 73

Der Kalender ohne Wiederauferstehung passt nicht in Nummer 17 des vorherigen Buches.

Comparison.old\_independent Comparison.lean 77

Dieselbe aufgezeichnete Nachricht und Person kann in zwei Kalender passen. Einer stimmt mit der Zeitspalte des vollständigen früheren Beispiels überein. Der andere versäumt sogar Punkt 17.

Comparison. fresh\_independent Comparison.lean 87

Selbst wenn eine neue Antwort und eine wirkliche Rückkehr zum Leben nach dem Tod festgestellt werden, kann das erste Datum variieren. Ein Kalender erfüllt die früheren Zeitbedingungen, ein anderer nicht.

Comparison.alternative Comparison.lean 102

Sobald wir die Person und die Zeit übereinstimmen, bestätigen Sie die Abwesenheit von Leben am zweiten Tag und eine neue persönliche Antwort am dritten Tag. Punkt 17 folgt dann unter der früheren Lesung.

Comparison.nonvacuous Comparison.lean 111

Ein gültiger Datensatz erfüllt wirklich diese zusätzlichen Anforderungen zusammen. Die Schlussfolgerung gilt ohne jeglichen Widerspruch zwischen den Bedingungen.

Comparison.complete\_time Comparison.lean 121

Mit täglich neuen Antworten und den übrigen Anforderungen kann der Kalender in ein vollständiges früheres Modell passen. Das frühere Beispiel liefert noch die anderen Spalten.

Comparison.gaps\_matter Comparison.lean 132

Selbst bei einer ersten Rücksendung am dritten Tag erfüllt der Kalender mit Lücken zwischen abwechselnden Antwortentagen nicht die frühere Forderung nach Kontinuität. Es passt nicht in die vollständige Lesart von Punkt 17.

Comparison.read\_day Comparison.lean 143

Wählen Sie ein beliebiges Startdatum und eine Person. Mit einer echten Übereinstimmung zwischen den Kalendern, können wir die Behauptung über die erste Rückkehr über sie überprüfen.

## 72

**Zurück zur Annahme, dass etwas existiert**

In jeder nicht leeren Domäne können wir zwei entgegengesetzte Kalender des Lebens füllen, wenn die anderen mathematischen Bedingungen den Kalender frei lassen.

Comparison.named\_route Comparison.lean 150

Wir lassen offen, welche Rolle entscheidend ist. Aus dem Netzwerk, den beiden Qualifikationslisten und der neuen Antwort erfahren wir, wer die Aufgabe übernimmt und dass die erste Erholung am dritten Tag erfolgt. Diese Person mit der Person im vorherigen Band zu identifizieren, erfordert ein eigenes Argument.

Comparison.three\_people Comparison.lean 161

Das Beispiel mit drei Personen ergibt einen Kalender, der mit Punkt 17 im vorherigen Band übereinstimmt. Die Termine reihen sich auf. Wir müssen noch feststellen, dass die Person im Experiment der historische Jesus ist.

Comparison.no\_name\_rescues Comparison.lean 171

In einem Beispiel, in dem niemand nach dem Tode wieder lebt, kann selbst die freie Wahl von Namen und Daten nachträglich nicht mit Punkt 17 übereinstimmen.

Comparison.necessary\_part Comparison.lean 186

Wenn der Kalender des Todes und Lebens einer Person zu einem vollständigen Modell aus dem vorherigen Band passt, passt er auch zu Punkt 17 dieses Modells.

Comparison.arbitrary\_name Comparison.lean 197

Wählen Sie einen beliebigen Kandidaten. Wir können zwei Kalender durch Tag zwei übereinstimmen lassen. Danach stimmt der eine mit der Zeitspalte des vollständigen früheren Beispiels überein und der andere schlägt Punkt 17 für alle aus.

Comparison.free\_background Comparison.lean 216

Jeder zusätzliche Hintergrund mit einem nicht leeren Beispiel, der den Kalender des Lebens frei lässt, erlaubt immer noch diese beiden entgegengesetzten Vollendungen.

Comparison. from\_bare\_existence Comparison.lean 224

Eine nicht leere Domäne allein garantiert weder, dass jemand stirbt und zurückkehrt, wie es Punkt 17 verlangt, noch schließt ein Kalender aus, der dem vollständigen früheren Beispiel entspricht.

Seiten · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Die innere Struktur des Daseins](book-3-1.md#1)

[Lesehandbuch](README.md) · [Gemeinsam lesen (5)](lessons.md) · [Bibelstellen (66)](scripture.md) · [Bibelfragen (265)](questions.md) · [Voraussetzungen (144)](premises.md) · [Schlüsse (49)](claims.md)
