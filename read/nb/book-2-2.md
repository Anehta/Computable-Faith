# Credo · 2 · Fra eksistens til Kristus? · 41–72

[Leseveiledning](README.md) · [Les sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Bibelspørsmål (265)](questions.md) · [Hva vi antar (144)](premises.md) · [Hva vi kan konkludere (49)](claims.md)

Norsk bokmål · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Språkindeks](../../LANGUAGES.md)

> Denne teksten ble oversatt av datamaskinen og kan inneholde feil. Sammenlign denne oversettelsen med originalen før du underviser ut fra den. Den engelske teksten vises der en oversettelse mangler.

Denne leseutgaven følger opprinnelige sidenumrene. Kontroller originalen for diagrammer, formler og eksperimenter.

Sider · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Hvordan sier vi "i det minste så mange"?**

Først må vi sikre at vi kan telle det nødvendige antall objekter. Deretter kan du kombinere mindre spørsmål til en tabell med svar etter tall.

Equality.fill\_depth Spectrum.lean 43

Å be om flere forskjellige objekter etter hverandre legger til det samme antallet nestede kvantifikatorer.

Equality.makes\_space Spectrum.lean 50

Når vi har funnet et gitt antall forskjellige objekter, kan ingen kortere liste inneholde dem alle.

Equality.fill\_correct Spectrum.lean 64

Med noen forskjellige objekter i hånden, kan vi finne det nødvendige antallet friske akkurat når den totale kapasiteten er tilstrekkelig.

Equality.atLeast\_correct Spectrum.lean 85

Setningen vi skrev for "i det minste dette mange" uttrykker virkelig en nedre grense på tellingen.

Equality.capacity Spectrum.lean 88

Et rom med et fast antall seter kan plassere en gruppe akkurat når folkene ikke er flere enn setene.

Equality.sharp Spectrum.lean 98

For å teste om det er minst ett objekt til, stopper man kort, gir et feil svar. Generelt kan vi ikke senke grensen på sjekken.

Equality.word\_ok Spectrum.lean 109

Skrive et program som en logisk setning bevarer svaret.

Equality.yes\_branch Spectrum.lean 112

Når betingelsen gjelder, trenger vi bare det første av de to svarene.

Equality.no\_branch Spectrum.lean 117

Når betingelsen mislykkes, trenger vi bare det andre svaret.

## 42

**Hvilke spørsmål er utenfor selve språket?**

Vi bruker bare første-ordens logikk, likhet og variabler uten videre mening. Å legge til navn, farger eller slektskap krever ny studie.

Equality.profile\_correct Spectrum.lean 126

Gjør svarene for hver telling til en rekke spørsmål. For hver teller over den valgte grensen, bruk det endelige svaret igjen.

Equality.profile\_depth Spectrum.lean 140

Spørsmålene om teller holder seg innenfor den valgte grensen for gjesting.

Equality.sizes\_only Spectrum.lean 153

I et språk med likhet alene, kan hver setning uten åpne variabler erstattes av en kombinasjon av terskler på tellingen. Dette fungerer i endte og uendelige domener.

Equality.spectra Spectrum.lean 165

Oppgi sannhetsverdiene for hver størrelse som starter på null. Setninger som bare bruker likhet uttrykker nøyaktig lister som til slutt slutter å endre seg.

Equality.formula\_fixed Spectrum.lean 189

Med bare ett sted igjen for å identifisere et objekt og ingen ekstra navn eller slektskap, omdøper alt bevarer dommen.

Equality. formulas\_cannot\_name Spectrum.lean 193

Hvis en formel av denne typen velger nøyaktig ett objekt, kan det ikke ha vært to forskjellige objekter til å begynne med.

Equality.no\_parity Spectrum.lean 197

Ingen enkelt setning som bare bruker likhet kan teste om størrelsen er jevn for hver positiv endelig størrelse.

Equality.nat\_room Spectrum.lean 205

Uansett hvor mange steder vi spesifiserer, er det nok forskjellige naturlige tall til å fylle dem.

Equality.no\_finiteness Spectrum.lean 209

Enhver setning som bruker likhet alene som holder i hvert endt ikke-tomt domene holder også i det uendelige domenet av alle naturlige tall.

## 43

**Eksisterende her og eksisterer overalt**

Nødvendighet er alltid i forhold til mulighetene vi innrømmer. Å finne noe her gir oss ikke rett til å anta at alle kasser er ikke-tomme.

Possibility.unavoidable Possibility.lean 21

Når hver ting må komme med alt det trenger, er en sak ikke tom nøyaktig når den felles kilden er til stede.

Possibility.necessary\_iff Possibility.lean 25

Når alle avhengigheter respekteres, er den felles kilden til stede i hvert tilfelle nøyaktig når hvert tilfelle er ikke tomt.

Possibility. one\_necessary\_source Possibility.lean 30

Kombiner de tre reglene for en felles kilde med to betingelser på hver verden. Hver verden er ikke tom og inneholder alt som dens medlemmer trenger. Da er en unik kilde tilstede overalt.

Possibility. path\_characterization Possibility.lean 42

Hver liste som respekterer avhengighetene og inkluderer A må inkludere B nøyaktig når vi kan følge avhengighetene fra A til B.

Possibility. robust\_necessity Possibility.lean 46

Blant alle ikke-tomme lister som respekterer avhengighetene, er den felles kilden alene uunnværlig for hver liste.

Possibility. no\_modal\_shortcut Possibility.lean 59

Selv med noe her og en unik kilde i diagrammet, tillater en tom liste utelukker noe som er tilstede overalt.

Possibility.shifting Possibility.lean 69

A og B skifter. Noen er alltid til stede, men ingen er til stede hver gang.

Possibility. common\_by\_omission Possibility.lean 82

Anta at ingen liste er tom, vi kan kombinere fraværene fra to lister, og en liste er endelig. Minst en person er aldri fraværende.

Possibility.endless\_loss Possibility.lean 106

Fortsett å heve utgangspunktet for listen over heltall. Hver liste er ikke tom, og vi kan fortsette å begrense det. Til slutt faller alle heltall ut.

Possibility. indistinguishable\_doubles Possibility.lean 114

To mennesker kan alltid dukke opp sammen selv når alle reglene gjelder. Konstante tilstedeværelse alene forlater unikhet åpen.

## 44

**Hvis folk er til stede sammen, hvorfor er deres antall fortsatt usikkert?**

Å begrense listen så langt som mulig viser bare at alle som er igjen, alltid er til stede. Vi må fortsatt spørre om noen to kan sies fra hverandre.

Presence.minimum Presence.lean 23

Hvis vi kan kombinere fravær og har en endelig liste, noen liste inneholder nøyaktig de menneskene som alltid er til stede.

Presence.iff\_minimum Presence.lean 49

Gitt en endelig liste, kan vi kombinere to sett av fravær nøyaktig når en liste eksisterer som inneholder alle og bare folk alltid til stede.

Presence.unique\_pattern Presence.lean 55

Vilkårene på lister sikrer at minst én person alltid er til stede. Alle slike mennesker har et felles mønster av utseende.

Presence.unique\_bearer Presence.lean 61

Kravet om en liste som skiller hvert par av forskjellige mennesker gir oss ytterligere garanti for at bare en person alltid er til stede.

Presence.joint\_room Presence.lean 72

I eksemplet hvor en person er valgfri og alle andre er alltid til stede, kan vi bevare fraværene fra to lister samtidig.

Presence.necessary\_room Presence.lean 80

I dette eksempelet er alle unntatt den valgfrie personen alltid til stede.

Presence.mem\_enum Presence.lean 92

Den endelige listen av tall vi genererer inkluderer virkelig alle tall i det angitte området.

Presence.any\_size Presence.lean 103

Ethvert positivt heltall kan være det eksakte antall mennesker som alltid er til stede. Selv om listene varierer, kan disse menneskene dele et enkelt mønster av utseende.

## 45

**Hvordan danner individuelle avhengigheter en vei?**

Her følger vi pilene fra resultater tilbake til forhold. Å avslutte hver vei, gjenforene grener og koble diagrammet løser hver et annet problem.

Path.one Dependence.lean 20

En enkelt direkte avhengighet er allerede en vei til avhengighet.

Path.append Dependence.lean 22

Hvis du kan nå A og deretter gå fra A til B, vil det å forene de to stiene føre deg til B.

Path.along Dependence.lean 27

En egenskap som er bevart langs hver kant, er bevart hele veien til den andre enden av en hvilken som helst endelig sti.

Ground.pinned Dependence.lean 56

Å spore tilbake fra et punkt uten forutsetninger tar oss bare til det punktet selv.

Ground.bound Dependence.lean 61

Hvis alt bakover søk slutter, kan vi komme fra et hvilket som helst punkt til ett uten ytterligere forutsetninger.

Ground.normal Dependence.lean 72

Hvis hvert bakover søk slutter og hver gaffel kan gjenforenes, når vi bare ett ultimat utgangspunkt fra et gitt sted.

Ground.transport Dependence.lean 90

Hvis alle bakover søk slutter og grener kan gjenforenes, to punkter forbundet når vi ignorerer pil retninger føre tilbake til samme ultimate utgangspunktet.

Ground.one\_source Dependence.lean 100

Et ikke-tomt nettverk, avslutningen av hver bakover søk, grener som kan bli gjenforent og et sammenkoblet diagram garanterer en unik felles kilde.

Forks.without\_contact Forks.lean 11

Hold terminasjonen og regelen for gaffler, men tillat to isolerte punkter. Vi kan miste den felles kilden.

Forks.without\_join Forks.lean 28

Hold tilkobling og avslutning, men la en ting avhenge av to ikke-relaterte forhold. Igjen kan vi miste den felles kilden.

## 46

**Kan man ikke spore tilbake for alltid?**

Å kunne nå samme sted til slutt er forskjellig fra å ha alle stier kommer til en slutt.

Ground.near\_forward Dependence.lean 106

Enhver rute vi kan følge langs pilene forblir åpen etter at vi sletter retningene.

Ground.near\_backward Dependence.lean 111

Slett retningene og vi kan også følge en rute langs pilene i omvendt.

Ground.conditions Dependence.lean 116

Med en felles kilde er det ingen isolerte deler. Grenene av hver gaffel kan møtes ved kilden.

Ground.exact Dependence.lean 122

I et ikke-tomt nettverk hvor hver bakover søk slutter, har en unik felles kilde er lik å være koblet med hver gaffel i stand til å bli med igjen.

Ground.unique\_primitive Dependence.lean 126

Når vi har en felles kilde uten forutsetninger, er det ikke noe annet uavhengig utgangspunkt i diagrammet.

Ground.rank Dependence.lean 129

Hvis et nivå som er merket med et naturlig tall, reduseres med hvert trinn tilbake, må søket avsluttes.

Forks.without\_stop Forks.lean 51

Hvert tall er avhengig av et større. Diagrammet er koblet sammen og grener kan møtes, men vi når aldri et utgangspunkt.

Forks. termination\_not\_required Forks.lean 76

Ved hvert trinn kan vi gå rett til null eller fortsette å gå til større tall. Det er fortsatt en unik felles kilde, men noen stier slutter aldri.

## 47

**Hva kan vi lære av disse opplysningene?**

For å kunne se opp et svar krever bare en korrespondanse. Det er åpenbart om noen har lært å bruke den eller kan kontrollere utfallet.

Info.readable\_iff Information.lean 35

Vi kan se opp et svar fra et signal alene nøyaktig når svaret er det samme i to situasjoner som gir det signalet.

Info.complete\_iff Information.lean 45

Et signal svarer på alle ja-eller-nei-spørsmål om prøvene hvis og bare hvis forskjellige prøvninger alltid gir forskjellige signaler.

Info.propagate Information.lean 54

Anta at det er en felles kilde, hver bakover søk ender og innganger bestemme nedstrøms resultater. Identike poster ved kilden gir da identiske poster i hele nettverket.

Info.source\_criterion Information.lean 63

I dette deterministiske nettverket kan kilden skille alle forsøk nøyaktig når postene i hele nettverket sammen kan skille dem.

Info.first\_difference Information.lean 71

Hvis nettverket endres og inngangene bestemmer nedstrømsresultater, kan bare kilden endres mens alle sine direkte innganger forblir faste.

Info.frozen Information.lean 83

Når inngangene bestemmer nedstrømsresultater og hver bakover søk slutter, fikser den felles kilden hele nettverket.

Info.powers Information.lean 87

Hvis signalet skiller alle tilfeller, er det å kunne sette det til enhver mulig verdi tilsvarende å kunne realisere enhver oppnåelig beskrivelse av et tilfelle.

Info.signal\_not\_control Information.lean 96

Den samme visningen skiller to situasjoner. En kontroller kan velge begge og en annen kan velge bare en. Å se forskjellen gir ingen garanti for kontroll.

Info.internal\_limit Information.lean 106

Hvis hver stat kan kodere bare ett spørsmål, vil minst ett ja-eller-nei-spørsmål om statene være savnet fra listen.

Info.two\_laws Information.lean 118

To punkter med en enkelt enveis avhengighet oppfyller alle tre vilkårene. Veier slutter, grener kan samles igjen og diagrammet er koblet sammen.

Info.need\_local\_law Information.lean 129

La et punkt nedover forandre seg på egen hånd. Kilden kan forbli fast mens de kombinerte postene fortsatt skiller to tilfeller fra hverandre.

## 48

**Hvordan kan vi koble to navn?**

Først krever konsekvente ledetråder. Les hver enkelt link i begge retninger og følg linkene en etter en langs en kjede.

Names.rev Names.lean 25

Hvis en kjede av samme person ledetråder fører fra A til B, det fører også fra B til A.

Names.trans Names.lean 30

Hvis bevisene knytter A til B som den samme personen, og også knytter B til C på den måten, så knytter de A til C.

Names.same Names.lean 32

Hvis alle sporene er pålitelige, kan en kjede av disse sporene identifisere én person.

Names.conflict Names.lean 40

Hvis en pålitelig nedtegnelse sier at navn fra to forskjellige grupper refererer til forskjellige mennesker, må menneskene i disse gruppene være forskjellige.

Names.card Names.lean 48

To navn er koblet sammen av samme person lenker nøyaktig når listene over navn tilgjengelig fra hver er identiske.

Names.faithful Names.lean 55

Uten konflikt, kan vi tildele en annen person til hver tilkoblet gruppe av navn og tilfredsstille alle ledetråder.

Names.consistent Names.lean 59

Å tildele alle navn til mennesker er mulig akkurat når ingen par eksplisitt kalt forskjellig er også koblet sammen av samme person lenker.

Names.equality Names.lean 65

Med konsekvente ledetråder og ingen grense på antall personer, to navn må referere til samme person bare hvis en kjede av samme person ledetråder kobler dem.

## 49

**Når kan vi utelukke en annen person?**

Kan vi slå sammen to navn? Sammenlign et lignende spørsmål i nettverket. Hvis alle må gå gjennom en person, utelukker det andre vellykkede lag?

Names.fuse Names.lean 71

Når vi erstattet Bs tall med As, har begge samme tall.

Names.changed Names.lean 73

Når vi fusjonerer bare to grupper av tall, må alle tidligere distinkte tall som blir like komme fra disse to gruppene.

Names.can\_merge Names.lean 82

Hvis ingen ledetråd sier at de to gruppene heter forskjellige personer, behandler de dem som en person som fortsatt passer alle kjente tilstander.

Names.inequality Names.lean 92

Med konsekvente ledetråder, to navn må referere til forskjellige mennesker hvis og bare hvis minst en ledetråde mellom de to gruppene sier folk er forskjellige.

Names.undecided Names.lean 98

Uten en kjede av samme person eller bevis på forskjellige personer, kan vi ordne en sak med en enkelt person og en annen med to.

Names.elimination Names.lean 104

Hvis listen virkelig inkluderer alle og vi har utelukket alle andre kandidater, kan vi identifisere den som er igjen.

Network.aligns Network.lean 10

I testnettverket er den personen som bestemmer om teamet dekker alle ruter, den samme personen som alle ruter til en offentlig terminal må passere gjennom.

Network.one Network.lean 24

Merk begge terminalene som mennesker også. Det er fortsatt bare en person som alle ruter må passere gjennom.

Network.both\_teams Network.lean 36

At en person alene kan dekke alle ruter. De andre kan også lykkes ved å dekke begge terminalene.

Network.weaker Network.lean 44

Selv med bare en person på hver rute, kan begge lag i en divisjon lykkes. De to kravene er forskjellige i styrke.

## 50

**Hvilke punkter må hver rute gå gjennom?**

Spesifisere hvilke punkter vi kan bruke langs en sti. Hvis en vei gjennom den regionen eksisterer, kan vi studere hvilke punkter hver rute trenger.

Route.start Routes.lean 19

Et område som tillater en komplett rute, må inneholde utgangspunktet.

Route.last Routes.lean 24

En region som tillater en komplett rute, må også omfatte destinasjonen.

Route.relax Routes.lean 29

Utvid området og alle tidligere åpne ruter forblir åpne.

Route.prepend Routes.lean 34

Legg til et trinn foran og inkluder det nye utgangspunktet i regionen for å gjøre en lengre rute.

Route.append Routes.lean 38

To veier som møtes ende til ende i samme region danner også en vei i den regionen.

Route.plain Routes.lean 43

Løft restriksjonene på punkter langs veien og alle tidligere åpne ruter forblir åpne.

Route.paths Routes.lean 48

Hvis en vei eksisterer, kan vi følge den når alle punkter er tillatt.

Route.tails Routes.lean 53

Fra hvert punkt langs en tillatt rute kan vi fortsette til sin opprinnelige destinasjon.

Route.trim Routes.lean 58

Ved å fjerne punkter som ikke kan nås fra et tidligere startsted, bevares denne delen av ruten gjennom det nåværende startpunktet.

RouteOrder.closed Routes.lean 71

Hvis det må slutte å gå tilbake ett skritt om gangen, kan det heller ikke fortsette å gå tilbake minst ett skritt om gangen for alltid.

RouteOrder.lower\_of\_ne Routes.lean 80

Å komme fra A til et annet punkt B tar minst ett skritt.

RouteOrder.no\_loop Routes.lean 85

Hvis alt bakover søk slutter, kan ikke et positivt antall skritt ta oss tilbake til samme sted.

## 51

**I hvilken rekkefølge skal vi gå gjennom disse punktene?**

Spor en melding fra mottaker tilbake til kilden. Hvis hver vei tilbake fra B går gjennom C, så er C nærmere kilden enn B eller er B selv.

RouteOrder.antisym Routes.lean 89

Forestill at alle bakover søk må stoppe. Hvis vi kan spore A tilbake til B og B tilbake til A, må de være i samme posisjon.

RouteOrder.minimal Routes.lean 95

Når hver bakover søk slutter, har enhver ikke tomt sett av kandidatpunkter minst en som vi kan spore tilbake til ingen andre kandidater.

RouteOrder.self Routes.lean 108

Hver rute som starter på et punkt inkluderer det punktet.

RouteOrder.endpt Routes.lean 109

Alle ruter til et gitt reisemål inkluderer dette reisemålet.

RouteOrder.transfer Routes.lean 111

Hvis et nødvendig punkt er forskjellig fra utgangspunktet, er det uunngåelig etter hvert første trinn.

RouteOrder.below Routes.lean 114

Hvis vi kan nå kilden, kan vi også nå hvert punkt som ligger på alle veier til det.

RouteOrder.comesAfter Routes.lean 117

Hver vei til kilden går gjennom A. Hver vei fra A til kilden går gjennom B. Så den opprinnelige veien må gå gjennom B også.

RouteOrder.if\_children Routes.lean 120

Før vi når kilden, hvis et punkt er uunngåelig etter hvert mulig første trinn, er det allerede uunngåelig.

RouteOrder.compare Routes.lean 127

Poengene på hver rute fra et gitt sted til kilden har en rekkefølge. Minst en av to ligger på hver rute fra den andre til kilden.

RouteOrder.nearest Routes.lean 142

Fra en hvilken som helst ikke-tom gruppe av delte uunngåelige punkter kan vi velge den som er nærmest kilden. Alle andre må passere gjennom den for å nå kilden.

## 52

**Når innebærer et parmøte at én person er til stede hele tiden?**

Bare telle poeng merket som folk på forhånd. Ruter kan dele en maskin uten å dele en enkelt person.

Bottleneck.flip Bottleneck.lean 25

Hvis rutene fra A og B deler et uunngåelig punkt, bytter A og B bevarer dette faktum.

Bottleneck.backwards Bottleneck.lean 29

Hvis merkene på to veier ikke har overlapping, bytter veiene de blir disjoint.

Bottleneck.consolidate Bottleneck.lean 35

Anta at hvert mulig neste skritt bakover på denne siden deler en uunngåelig person med den andre siden. Vi kan finne én person begge sider må allerede passere gjennom.

Bottleneck.advance Bottleneck.lean 48

Hvis sidene ikke har noen uundgåelig person til felles, kan en side som fortsatt mangler kilden ta minst ett skritt bakover og beholde den eiendommen.

Bottleneck.lift Bottleneck.lean 55

Anta at to ruter deler ingen mennesker. Hvis punktet vi vil legge deler ingen person med den andre ruten, kan vi trygt legge til det trinnet.

Bottleneck.base Bottleneck.lean 63

Når en ende allerede er kilden og de to sidene deler ingen uunngåelig person, kan vi direkte velge to ruter som deler ingen mennesker.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Hvis alt bakover søk slutter, to sider uten noen uunngåelig person til felles har komplette ruter som deler ingen mennesker i det hele tatt.

Bottleneck.pair\_iff Bottleneck.lean 92

Hvert par ruter spores tilbake fra de to mottakerne deler en person nøyaktig når det er en person ingen av sidene kan unngå.

Bottleneck.common Bottleneck.lean 113

Gitt en kilde og en mottaker, anta at hver bakover søk ender og hvert par av komplette ruter deler en person. Blant folkene på hver rute, er det akkurat en som er nærmest kilden.

Bottleneck.from\_gate Bottleneck.lean 130

Hvis en person er på hver rute, vil to ruter selvfølgelig møte den personen.

Bottleneck.criterion Bottleneck.lean 133

Under våre nettverksforhold, test om hvert par av ruter deler en person er tilsvarende å teste for en unik felles budbringer nærmest kilden.

Bottleneck.failure Bottleneck.lean 139

Hvis ingen person er på hver rute gjennom nettverket, kan vi velge to ruter som deler ingen mennesker.

## 53

**Sporing av forskjeller i det vi mottar tilbake til avsenderen**

Sett alle mottakernes meldinger sammen. Hvis inngangene bestemmer utgangene, fører en forskjell i utgangene tilbake til en forskjell oppstrøms.

Transmission.trace\_change Transmission.lean 22

I et nettverk der innganger bestemmer nedstrømsresultater, lar forskjellige poster ved mottakeren oss spore en vei av forskjeller helt tilbake til kilden.

Transmission. carries\_difference Transmission.lean 40

Hvis nedstrømsregister skiller mellom to forsøk, må registreringen på hver uundgåelig post også skille mellom dem.

Transmission.clarity Transmission.lean 46

Hvis de mottatte registrene skiller alle tilfeller, skiller registrene på en hvilken som helst post som er felles for hver rute også dem alle.

Transmission.source\_clear Transmission.lean 54

Hvis de mottatte registrene skiller alle tilfeller, skiller også registrene ved kilden dem alle.

Transmission.read\_together Transmission.lean 58

Under disse forholdene kan kilden og den delte innlegget svare på de samme ja-eller-nei-spørsmålene om prøvene fra sine poster.

Transmission.source Transmission.lean 91

Under fullnettsbetingelser er det en enkelt felles kilde. Det er til stede i alle saker og dens opptegnelser skiller alle rettssaker.

Transmission.channel Transmission.lean 97

For en slik kilde er det nøyaktig en nærmeste menneskelig post felles for hver rute. Den tar et annet sted enn kilden og skiller like mange prøvelser.

Transmission.combined Transmission.lean 104

Ved å bringe de to argumentene inn i ett nettverk identifiseres både den unike felles kilden og den delte posten som er nærmest den.

Transmission.no\_visibility Transmission.lean 111

Hvis nedstrømsregister ikke klarer å skille alle forsøk, kan vi gi et eksempel der kilden skiller forsøk som den uunngåelige posten ikke kan.

## 54

**Kombinere lister fra uendelig mange mennesker**

Begynn med en generell matematisk metode. Legg til én person om gangen og la enhver kjede av nestet lister bli kombinert.

Chain.le\_self Chain.lean 26

Alle på en liste tilhører den listen.

Chain.antisym Chain.lean 28

Hvis hver av to lister inneholder den andre, de liste de samme menneskene.

Chain.trans Chain.lean 31

Alle på liste A er på liste B. Alle på liste B er på liste C. Så alle på liste A er på lista C.

Chain.member Chain.lean 34

Kombiner folk fra flere lister og hver original liste er inneholdt i den kombinerte.

Chain.extend Chain.lean 50

Ved å legge til en utvalgt person, blir alle som allerede er på listen, beholdt.

Chain.compareWith Chain.lean 52

Sammenlign en hvilken som helst fase med en fase som oppfyller regelen for å legge til en person om gangen. Det andre stadiet passer enten inn i det eller inneholder allerede neste trinn.

Chain.tight Chain.lean 72

Hver fase vi bygger som spesifisert oppfyller regelen for å legge til en person om gangen.

Chain.tower Chain.lean 102

Listen som er dyrket på den angitte måten, kan sammenlignes. Av to, må den ene inneholde den andre.

Chain.top Chain.lean 108

Velg en ny person når noen mangler og la gjemmede lister bli kombinert. Vi kan til slutt inkludere alle.

Chain.induction Chain.lean 120

Anta at en egenskap holder for den tomme listen, overlever å legge til noen person og overlever å kombinere nestet lister. Så gjelder det for listen over alle.

## 55

**Hvor mye innebærer tre stemmeregler til sammen?**

Flere ja-stemmer kan ikke skade. Å reversere hver stemme reverserer resultatet. Å telle radene først og kolonner først gir det samme svaret på alle kvadratbord.

Selection.endpoints Selection.lean 31

Hvis flere ja-stemmer ikke kan skade, og omvendt alle stemmer reverserer utfallet, går enstemmig avvisning tapt og enstemmig godkjenning vinner.

Selection.exclusive Selection.lean 36

I henhold til disse to reglene kan to lag uten felles medlemmer ikke hver for seg føre forslaget på egen hånd.

Selection.no\_split Selection.lean 40

Når alle tre stemmereglene holder, to lag som taper separat også taper sammen.

Selection.chain\_limit Selection.lean 68

Ta en kjede av nestet tapende lag av hvilken som helst lengde. De tre reglene garanterer at selv det kombinerte laget taper.

Selection.single Selection.lean 86

Selv med uendelig mange velgere, sikrer de tre reglene at noen kan bære forslaget med en enkelt stemme.

Selection.individual Selection.lean 95

Forestill at flere ja-stemmer ikke kan skade og å reversere hver stemme reverserer resultatet. Hvis en person kan vinne alene, må forslaget tape uten den personen.

Selection.identity Selection.lean 106

Hvis resultatet av hver stemme alltid samsvarer med både A s stemme og B s stemme, må A og B være den samme personen.

Selection.exactly\_one Selection.lean 109

Sammen gir de tre reglene en unik avgjørende velger. Resultatet er alltid enig med den personens svar.

Selection.point\_laws Selection.lean 114

Å velge en avgjørende velger på forhånd og ta personens svar som resultatet oppfyller virkelig alle tre reglene.

Selection.as\_point Selection.lean 117

Hvis en regel stemmer overens med en persons stemme i hver avstemning, er det samme funksjon som å lese den stemmen direkte.

Selection.characterization Selection.lean 122

De tre stemmevilkårene sammen er likeverdige med å ha akkurat én stemmeberettiget som alltid avgjør resultatet.

Selection.no\_anonymous Selection.lean 132

Med to forskjellige personer kan vi ikke holde alle tre betingelsene og også insistere på at bytte noen to stemmer aldri endrer resultatet.

## 56

**Hva kan endres hvis vi dropper en regel?**

Kontroller de tre betingelsene på små eksempler. Spør deretter om det er mulig å hjelpe alle sammen og hver enkelt person individuelt.

Choices.more\_mono Choices.lean 19

Når et flertall på tre allerede godtar, kan en mer ja-stemme ikke forårsake et tap.

Choices.more\_dual Choices.lean 25

Omvend alle tre stemmer og flertallet resultatene reverserer også.

Choices.table\_result Choices.lean 33

På samme tre-personers firkantet bord, vinner den som tar radflertallet først og ta kolonneflertallet først taper.

Choices.without\_exchange Choices.lean 36

Flertallet stemmer blant tre oppfyller de to første reglene. Uten rad- og kolonne-regelen, trenger en person ikke bestemme utfallet.

Choices.without\_dual Choices.lean 46

La en ja-stemme være nok. Flere ja-stemmer kan ikke skade og rader og kolonner er enige, men å reversere alle stemmer kan holde resultatet uendret. Ingen velger må bestemme det.

Choices.without\_mono Choices.lean 62

Ta alltid det motsatte av en bestemt stemme. Dette respekterer omvending og rekkefølgen av teller, men flere ja-stemmer kan skade. Regelen kopierer ingen stemmer.

Choices.common Choices.lean 82

Forestill deg at suksess for alle sammen følger de tre reglene, og ingen enkeltmodtager har to uavhengige suksessgrupper. En og samme person bestemmer deretter om hver mottaker lykkes.

Choices. joint\_can\_hide\_backups Choices.lean 99

Selv når alle sammen er avhengig av én person, kan en bestemt mottaker ha andre medhjelpere. Sjekk "alle sammen" og "hver person" separat.

## 57

**Hvem møter vi på hver sti?**

Et lag lykkes når hver komplett rute møter minst ett medlem av laget.

Cuts.increasing Cuts.lean 23

Når et team dekker alle ruter for overføring, legger folk til holder alle ruter dekket.

Cuts.presence Cuts.lean 28

Gitt en mottaker og en tilgjengelig kilde, kan noen dekke hver rute alene nøyaktig når den personen er på hver rute.

Cuts.all\_or\_none Cuts.lean 40

Hvis et lag mislykkes, må de gjenværende menneskene lykkes. Denne tilstanden tilsvarer å kreve at alle par ruter skal dele en person.

Cuts.sole Cuts.lean 61

Alle unntatt en gitt person mislykkes selv sammen akkurat når det er en rute som møter ingen andre budbringer.

Cuts.exact\_person Cuts.lean 76

En lagets suksess avhenger bare av om en bestemt person blir med nøyaktig når alle ruter møter den personen og minst en rute møter bare den personen.

Cuts.dual\_point Cuts.lean 89

I et nettverk med en rot der sporing bakover alltid slutter, lykkes nøyaktig en side av hver divisjon hvis og bare hvis noen er på hver rute og er den eneste personen på minst en rute.

Cuts.coincide Cuts.lean 103

For disse reglene om dekning ruter, hvis akkurat en side lykkes i hver divisjon, alle tre avstemning betingelser allerede holde.

Cuts.no\_second Cuts.lean 111

Hvis akkurat en side lykkes i hver divisjon, kan to forskjellige mennesker ikke dekke alle ruter alene.

## 58

**Å være i stand til å hjelpe og være villig til å hjelpe**

Det er to måter å bruke en kupong på. Først spesifisere hva som kan gjøres og hva det koster. Sammenlign deretter valgene under ulike måter å score på.

Gift.singles Gift.lean 23

Hvis navn ikke gjør noen forskjell på poengsummen, skal to utfall som bare er til fordel for én person ha like poengsum.

Gift.strict\_iff Gift.lean 31

Anta at alle enkeltmottakere teller like mye og å hjelpe en person til forbedrer alltid resultatet. Et alternativ er strengt slå hjelp bare en person nøyaktig når det hjelper minst to.

Gift.capacity Gift.lean 57

I henhold til stemmesettingsreglene, hvis hver person mangler et uavhengig backup team, kan nøyaktig én deltaker bringe suksess til alle alene og er nødvendig for hvert vellykket team.

Gift.outcome Gift.lean 74

Hvis nøkkel deltakeren kan dra nytte av alle alene og velger å gi opp sin egen andel, er det akkurat de andre som drar nytte.

Gift.offered Gift.lean 78

Under disse forutsetningene om evne og poengsum, er det en unik nøkkelperson som kan overføre deres fordel til andre. Resultatet forbedres strengt når minst to andre drar nytte.

Gift.still\_more Gift.lean 90

Å gi en bestemt person ekstra poeng kan fortsatt bevare regelen om at å beholde alle nåværende mottakere og legge til en mer forbedrer resultatet.

Gift.reversal Gift.lean 101

For de samme to brukene av kupongen, kan det å gi ekstra vekt bare til seg selv reversere preferansen mens du fortsatt verdsetter hver ekstra mottaker.

Roster.sample Roster.lean 10

Med nok forskjellige objekter på en liste, kan vi matche hver av et gitt antall etiketter til et annet objekt.

Roster.expand Roster.lean 25

Hvis vi kan matche hver person i A med en annen person i B, så har B plass til minst like mange mennesker som A.

Roster.capacity\_of Roster.lean 29

Hvis alle passer inn i et begrenset sett av separate seter, er det en nøyaktig telling. Vi kan liste så mange mennesker og ikke mer.

Roster.finite\_score Roster.lean 41

For enhver begrenset befolkning er det en måte å score som ignorerer navn og belønninger som hjelper en person til mens alle tidligere mottakere blir beholdt.

Roster.test\_case Roster.lean 81

Gi tre personer de samme alternativene for innløsning av en kupong. To måter å verdsette en ekstra mottaker kan fortsatt være uenige om å gi opp kupongen.

## 59

**Tidspunktet for en melding og levertiden til avsenderen**

To forsøk har identiske tidligere innganger og forskjellige senere svar. På den uunngåelige posten må personen snakke personlig mens han lever.

History.view\_iff History.lean 54

To poster er enige om en tid når de samsvarer på hvert øyeblikk på eller før den tiden.

History.causal History.lean 62

Hvis innganger opp til hver tid bestemmer resultater opp til den tiden, bestemmer hele inngangshistorien hele resultatet.

History.lost\_signal History.lean 68

På en post som er reservert for en levende person som snakker personlig, går ingen melding ut i et øyeblikk når personen er død.

History.silent History.lean 74

Forestill deg at de tidligere postene stemmer overens, personen forblir død i hele det senere intervallet og ingen kan sende en melding i deres sted. Opptegnelsene på posten er fortsatt i samsvar i begge rettssakene.

History.living\_window History.lean 85

Hvis tidligere innspill er enige, men nye svar er forskjellige, og forskjellen må gå gjennom en post der bare en levende person kan snakke personlig, var den personen i live i minst ett øyeblikk i mellom.

History.actual\_again History.lean 94

Koble en bekreftet død med et senere øyeblikk når den samme personen er i live. Dette gir rekkefølgen av å leve igjen etter døden.

History.same\_bearer History.lean 101

Under full nettverksbetingelser, anta at den samme uunngåelige personen virkelig døde. Et nytt svar som oppfyller betingelsene for personlig tale antyder at personen var i live igjen i løpet av det angitte intervallet.

History.next\_slot History.lean 110

Hvis tidsrommet krymper til bare neste intervall, finner aktiviteten i spørsmålet sted i dette intervallet.

History.fresh\_origin History.lean 117

I et nettverk der nedstrøms punkter ikke kan endre seg uten grunn eller se fremtiden, må en forskjell i nye svar gjenspeile en ny forskjell ved kilden.

## 60

**Testing av forhåndsregistrerte og direkte svar**

En terminal kobles til bare en relæstolpe. Endre ledninger kan forlate utgangen uendret, så registreringer alene kan føre oss til å identifisere feil person som uunngåelig.

Relay.src Relay.lean 34

Med ledninger i relæ eksperimentet, leder hvert punkt tilbake til den samme kilden som er avhengig av ingen andre punkter.

Relay.graph Relay.lean 43

Denne ledningen oppfyller de tre betingelsene. Ved å trekke bakover ender, kan grener gjenforenes og hele diagrammet er koblet sammen.

Relay.gate Relay.lean 52

Messeneren som er koblet til terminalen ligger på hver komplett rute.

Relay.short Relay.lean 63

For hver terminal kan vi gi en komplett rute med bare tre punkter, terminalen, personen som er koblet til den og kilden.

Relay.unique\_gate Relay.lean 69

Følg den korteste ruten. Ingen andre budbringere enn den som er koblet til terminalen kan være på hver rute.

Relay.first Relay.lean 77

Denne budbringeren er den vanlige budbringeren som er nærmest kilden.

Relay.signal Relay.lean 91

Send et signal på det valgte tidspunktet, og signaloppføringen skiller mellom de to inngangsverdiene.

Relay.echo Relay.lean 96

Hvis mottak ikke kan gå foran utsendelsen og to utsendelseslogger er enige om en gitt tid, kan forsinket levering ikke skape en tidligere forskjell.

Relay.causalPast Relay.lean 106

Når en melding sendes ved eller før mottak, bruker dette relæ eksperimentet ingen inngang før den eksisterer.

Relay.laws Relay.lean 117

Hvis sendingen går før mottaket eller de skjer sammen, oppfyller relæeksperimentet alle nettverksbetingelsene som er oppført her.

## 61

**Hvordan påvirker tidsforskjellen vår dømmekraft?**

Bruk intervall 0 for liv før død og intervall 1 for død. Sammenlign forklaringer på en melding som kun er mottatt i intervallet 2.

Relay.original Relay.lean 128

Kilden i eksperimentet er til stede i alle tilfeller og dens rekord skiller alle tilfeller.

Relay.channel Relay.lean 131

Den uunngåelige posten tar et annet punkt fra kilden og gir nok informasjon til å skille hvert tilfelle.

Relay.chosen\_iff Relay.lean 135

En person er den første uunngåelige mellommannen vi søker hvis og bare hvis forbindelsen faktisk går gjennom den personen.

Relay.timing Relay.lean 141

I dette eksperimentet krever et nytt svar å sendes etter den opprinnelige avskjæringen og mottak innen den nye fristen. Disse betingelsene er også tilstrekkelige.

Relay.involved Relay.lean 170

Hver menneskelig post gir sitt utgang samtidig. Å kreve at bare de levende taler er derfor lik å kreve at alle disse menneskene skal være i live når de sender.

Cases.died Cases.lean 26

På begge kalendere personen vi valgte var i live tidligere og død på dag én.

Cases.recovered Cases.lean 30

På disse kalenderne bestemmer byttet til en senere gjenoppliving nøyaktig om den valgte personen lever igjen.

Cases.still Cases.lean 39

På kalenderen uten noen tilbake til livet, den personen forblir død fra dag én og framover.

Cases.old Cases.lean 57

En opptak gjort på forhånd lar personen leve igjen senere eller forblir død for alltid. Begge tilfellene passer til eksperimentet.

Cases.newTrial Cases.lean 62

Alternativet hvor personen lever igjen og gir et nytt svar på det tidspunktet oppfyller også alle vilkårene.

Cases.late\_but\_old Cases.lean 67

Ingen forsinkelse i leveringen av den tidligere innmeldingen gjør det til et nytt svar i den forstand at identiske tidligere innmeldinger etterfulgt av forskjellige svar.

## 62

**Hvordan fungerer et manuskript som er valgt på forhånd?**

Send et nummer i starten. Et automatisk system bruker den til å velge et svar. Denne konstruksjonen tillater enhver oppslagstavle og etterlater sin virkelige gjennomførbarhet åpen.

Archive.coding Archive.lean 38

Sett en felles formatmarkør på hver offentlig post og vi kan fortsatt fortelle hvilket opprinnelig innhold var det samme.

Archive.key\_read Archive.lean 42

Gi hver prøve et eget nummer. Å lese den en gang skiller prøvelsene.

Archive.read Archive.lean 47

Hvis de offentlige arkivene var forskjellige fra starten, holder det samme publiseringsformatet dem forskjellige.

Archive.key\_iff Archive.lean 51

I denne konstruksjonen kan to forskjellige forsøk ha identiske historier ved kilden eller nøkkelposten bare før nummeret sendes.

Archive.causal\_iff Archive.lean 67

Vi kan publisere alle opptegnelser i tide uten å bruke fremtidig informasjon tidlig, nøyaktig når ulike forsøk har identiske resultater før tallet kommer.

Archive.laws Archive.lean 89

Når prøvene har forskjellige poster og ingen av dem er forskjellige før tallet kommer, oppfyller systemet vårt alle kravene for nettverket.

Archive.role Archive.lean 99

Det forhåndsarrangerte systemet har fortsatt en gyldig felles kilde og en uunngåelig post som gir videre all den karakteristiske informasjonen.

Archive.active Archive.lean 105

Så lenge alle er i live når nummeret overleveres, respekterer senere automatisk publisering regelen om at folk bare snakker personlig mens de er i live.

Archive.fresh\_iff Archive.lean 112

Med den riktige tidsserien, en ny forskjell vises nøyaktig når nummeret går ut etter den opprinnelige cutoff og de offentlige postene varierer med den nye fristen.

## 63

**Hvor lang tid trenger vi for å få det offentlig?**

Uten en uavhengig grense for når manuset ble valgt, kan vi holde hvert offentlig budskap nøyaktig det samme og fortsatt gi motsatte utfall for livet.

Archive.recordable Archive.lean 147

Anta at hver rettssak har en distinkt offentlig rekord. Hvis vi setter tall i starten, kan vi levere de nøyaktige registrene uansett om personen senere kommer til liv igjen eller ikke.

Archive.no\_public\_test Archive.lean 155

La manuskriptet bli valgt på forhånd og selv en offentlig opptegnelse av hvilken som helst lengde kan passe to motsatte kalendere av livet. Begge passerer nettverkskontrollene.

Archive.compatible\_live Archive.lean 163

Noen opptegnelser som bare skiller seg fra hverandre senere, kan også komme fra en person som har kommet tilbake til livet og svarer på stedet. Disse oppfyller betingelsene for et virkelig nytt svar.

Archive.remove\_duplicates Archive.lean 171

Behandle identiske offentlige poster som en enkelt utgang. Hver original rettssak kan fortsatt gjenopprette sin fullstendige rekord.

Archive.nobody Archive.lean 184

I en historie om to mennesker, dør en og forblir død mens den andre forblir i live. Ingen lever igjen etter døden.

Archive.stronger\_target Archive.lean 194

Hvis vi tillater forhåndsordninger, kan ikke en opptegnelse som følger en spesifisert personlig rute garantere noen sterkere påstand om at noen må leve igjen etter døden.

Archive.existence\_only Archive.lean 202

Hvis et krav krever at minst en person skal leve igjen etter døden, kan bare eksistensen av noe ikke etablere det over alle ikke-tomme domener og hver kalender av livet.

Archive.both\_signs Archive.lean 209

I samme ikke-tomme domene kan vi ordne for at noen skal leve igjen etter døden eller for at ingen skal gjøre det.

Archive.all\_logs Archive.lean 217

Hvis vi tillater forhåndsvalg av et manus og ubegrensede oppslagstabeller, tillater hvert sett av offentlige poster motsatte utfall for livet. Dette inkluderer gjentatte poster.

## 64

**Hva kan det samme budskapet utelukke?**

Å fikse den offentlige posten er forskjellig fra å fikse de komplette postene på hvert punkt. Selv det sistnevnte kan gjøre livet senere usett.

Cases.fresh Cases.lean 70

Eksemplet med et svar på stedet oppfyller kravet om identiske tidligere poster og ulike nye svar på dag to.

Cases.same\_visible\_history Cases.lean 73

En tidligere opptak og et svar på stedet kan bruke samme ledninger og gi identiske poster på hver offentlig terminal til enhver tid.

Cases.output\_is\_sensitive Cases.lean 79

Selv svar som nøyaktig gjenspeiler to forskjellige innganger kan ha blitt skrevet ned på forhånd.

Cases.both Cases.lean 86

Fix navnene, rutene og alle meldinger i nettverket. Vi har fortsatt en kalender der personen lever igjen og en der personen aldri gjør det.

Cases.even\_identified Cases.lean 94

Selv om den samme personen fyller rollene som kilde og budbringer, tillater den tidligere opptakene fortsatt begge utfallene for livet.

Cases.strong\_independence Cases.lean 100

Alle disse strukturelle forholdene, sammen med en bekreftet død, garanterer verken en senere gjenoppliving eller fortsatt fravær av liv.

Cases.stronger Cases.lean 108

Hvis en sterkere påstand krever at den utvalgte personen lever igjen etter døden, kan ikke de vilkårene som disse eksperimentene deler garantere den sterkere påstanden heller.

Cases.from\_existence Cases.lean 113

I denne modellen kan ikke bare det faktum at et domene ikke er tomt, etablere krav som selv de sterkere eksperimentelle forholdene ikke klarer å etablere.

Cases.next\_life Cases.lean 120

Antag at bare denne personen kan snakke personlig på posten, personen er død på dag én og et genuint nytt svar dukker opp på dag to. Personen er i live på dag to.

## 65

**På hvilken dag er personen først levende igjen?**

Test et automatisert svar, en person fyller to roller og de samme postene under forskjellige ledninger separat. Datoen trenger fortsatt bevis for begge grensene.

Cases.realized Cases.lean 128

Vi kan skrive ut et konkret matematisk eksempel på betinget argument ovenfor. Premissene passer sammen.

Cases.machine Cases.lean 131

La en maskin svare etter at personen er død, og selv et virkelig nytt svar senere gir ingen garanti for at personen var i live igjen.

Cases.no\_identification Cases.lean 139

Behold hele eksperimentet, døden og det nye svaret. En person kan fylle både kilden og posten, eller to personer kan fylle dem separat.

Cases. same\_records\_different\_gate Cases.lean 148

Hold meldingene på hvert punkt og bare endre ledningen. En annen person kan bli den som hver rute må passere gjennom.

Calendar.unique\_time Calendar.lean 19

Etter en død, to forskjellige datoer kan ikke begge være den første dagen tilbake til livet.

Calendar.interval Calendar.lean 22

For å fastslå en første retur på en gitt dag, utelukke liv i den mellomliggende perioden og bekrefte liv av den dagen. Sammen disse også tilstrekkelig.

Calendar.third\_iff Calendar.lean 34

Tæl dødsdagen som dag en. En første retur på dag tre betyr nøyaktig at personen fortsatt er død på dag to og i live på dag tre.

Calendar.date Calendar.lean 48

Hvis personen er død på hver tidligere dag i intervallet og et nytt svar som krever at personen er verifisert på fristen, kan vi identifisere den første dagen tilbake til livet.

Calendar.inclusive Calendar.lean 56

Kombiner død, fortsatt fravær av liv på dag to, et nytt svar på dag tre og regelen som krever et personlig svar i ett nettverk. Vi får en første retur på dag tre og en tid av livet etter døden.

## 66

**Hvor nøyaktig kan et nytt svar pinnen dagen?**

Hold svarene fast og bare endre livets kalender. Finn oppføringene som må si "levende" og de som kan forbli tomme.

Calendar.dies Calendar.lean 73

Uansett hvilken returdato vi velger for denne kalenderen, er dag én definert som død.

Calendar.when Calendar.lean 76

På en kalender der livet gjenopptas og fortsetter fra en gitt dag, er det virkelig den første dagen tilbake til livet.

Calendar.test\_at Calendar.lean 84

Hvis personen returnerer ved tidspunktet for sending og sender ved tidspunktet for mottak, kan død, personlig tale og overføring alle oppfylle betingelsene i denne typen eksperiment.

Calendar.any\_time Calendar.lean 91

Hold det nye svaret og alle sende data fast. Den første gjenopplivingen kan skje hver dag etter dag 1 til og med dagen for svaret.

Calendar.fixed\_data Calendar.lean 98

Det samme svaret på dag tre passer både til en retur på dag to og en første retur på dag tre.

Calendar.actual\_third Calendar.lean 106

Et konkret eksempel er død på dag én, ingen liv på dag to, et nytt svar på dag tre og en første retur på samme dag. Disse forholdene kan holde sammen.

Coverage.sound Coverage.lean 26

Et menneske kan bare snakke mens det lever krever at hvert øyeblikk av personlig tale teller blant livets øyeblikk.

Coverage.range Coverage.lean 31

Gitt de tidene som er kjent for å være levende og rekkevidden av mulig liv, ligger de tillatte kalenderne nøyaktig mellom disse grensene og inkluderer hver dag med personlig tale.

Coverage.extremes Coverage.lean 38

Når vilkårene har en løsning, gir både de minste og største mulige settene av dager i live gyldige kalendere.

Coverage.complete Coverage.lean 47

Uansett hvor mange datoer vi nevner, for å sjekke om de nødvendige statene holder på hver tillatt kalender trenger vi bare sjekke de to ekstreme kalender.

## 67

**Hvor langt kan vi utvide aktivitetens rekord?**

Sammenlign å spørre om hvert interval med å spørre mange ganger eller til og med uendelig mange ganger.

Coverage.forced Coverage.lean 57

Uten andre lover om livet, er en dag garantert å være en dag av livet akkurat når den eksisterende posten eller bekreftet personlig tale krever det.

Coverage.excluded Coverage.lean 61

Når begrensningene passer sammen, må personen være død på en gitt dag nøyaktig når det tillatte livsområdet utelukker det.

Coverage.after\_iff Coverage.lean 65

For å garantere liv minst en gang etter en gitt dag, må en rekord eller personlig tale tvinge minst en senere dag til å være en dag med liv.

Coverage.finite\_limit Coverage.lean 74

Hvis uavhengige garantier og personlige meldinger stopper på en endelig dato, kan vi alltid legge til en senere dag uten liv. Fortsatt liv for alltid forblir ubestemt.

Sequence.earlier Sequence.lean 15

Når de tidligere opptegnelsene fra to rettssaker er i samsvar med hverandre, kan vi flytte avgrensningen tidligere og den senere forskjellen i svar fortsatt gjenstår.

Sequence.forever Sequence.lean 21

Død, fortsatt fravær av liv neste dag, en nødvendig personlig rolle og virkelig nye svar hver dag fra dag tre og fremover er nok til å etablere fortsatt liv dag for dag fra dag tre.

Sequence.past Sequence.lean 46

Et system som sender bare ett signal på et gitt tidspunkt i hver prøve, kan operere helt på informasjon som allerede er tilgjengelig i hvert øyeblikk.

Sequence.laws Sequence.lean 53

Hvis alle prøvene har forskjellige signaltider, oppfyller denne en-signal-arrangementet nettbetingelsene.

Sequence.base Sequence.lean 67

Selv med en signal per prøve, kan vi ha en felles kilde og en uunngåelig post som passerer på all informasjon.

## 68

**En kontinuerlig strøm av svar og et kontinuerlig liv**

Testing hver dag fra dag tre gir den sterkeste garantien om tid. For å identifisere personen, trenger vi fortsatt to overlappende registreringer av tillatelse.

Sequence.voice Sequence.lean 74

Disse prøvelsene oppfyller regelen om personlig tale hvis og bare hvis hver taler er i live i hvert øyeblikk når den personen kan snakke.

Sequence.ask Sequence.lean 84

Sammenlign en prøve med et tidligere signal med en med et senere signal. Vi kan oppdage en ny forskjell når det tidligere signalet går ut.

Sequence.repeated Sequence.lean 100

Ordne prøvene slik at et signal er mulig hver dag fra dag tre. Vi kan da teste for nye svar fra dag til dag.

Sequence.achieved Sequence.lean 106

Vi gir et konkret eksempel som oppfyller alle nettverksbetingelsene med død på dag én, ingen liv på dag to og en test for nye svar hver dag fra dag tre.

Sequence.intermittence Sequence.lean 120

Selv uendelig mange gyldige nye svar på dag tre, fem, syv og så videre, gir rom for en dag uten liv i mellom.

Identification.utterance Identification.lean 20

Når prøvene varierer med bare ett interval og identiske tidligere poster gir vei til forskjellige nye svar, sender den uunngåelige posten faktisk noe i det intervallet i minst en prøve.

Identification. earlier\_source Identification.lean 38

I dette deterministiske nettverket, sjekke at tidligere poster er enige i hele nettverket er tilsvarende å sjekke bare de tidligere postene ved den felles kilden.

Identification.listed Identification.lean 46

Hvis bare personer som er oppført på listen, kan sende meldinger, må personen på den uunngåelige posten i intervallet mellom det nye svaret være på listen.

Identification.identify Identification.lean 54

To intervaller gir nye svar. Hvis den samme personen holder den samme stillingen hele og bare en kandidat er på begge lister over kvalifiserte personer, kan vi identifisere den personen.

## 69

**Hvordan kan to tester identifisere B?**

Etter det generelle argumentet for å identifisere en person, sjekk tre faste kandidater en etter en. En liste forteller oss hvem som er kvalifisert. Vi må fortsatt fastslå hvem som handlet.

Identification.named\_date Identification.lean 63

Bruk nettverket og de to svarene til å identifisere den felles stillingen og personen som holder den. Legg til bekreftet død, ingen liv på dag to og personlig tale regel for å etablere en første retur på dag tre.

Identification. named\_series Identification.lean 81

Det er også nødvendig å teste for nye svar i hvert intervall fra dag tre. Deretter følger videre liv for den samme personen som er identifisert av de to listene.

Lists.overlap Lists.lean 38

Bare B kan være på lister over kvalifiserte personer i begge periodene.

Lists.not\_single Lists.lean 41

Hver liste har to forskjellige kvalifiserte personer. Ingen av disse listene alene identifiserer en unik kandidat.

Lists.past Lists.lean 46

Tre-personers eksperiment bruker aldri informasjon som kommer først senere.

Lists.laws Lists.lean 56

Dette spesifikke ledningsdiagrammet for tre personer oppfyller alle betingelser for overføring.

Lists.pin Lists.lean 69

I denne enheten, når en menneskelig post sender et signal, identifiserer ledningen Bs post og tiden som er tildelt den prøven.

Lists.access Lists.lean 79

Hver gang personen selv sender noe ut gjennom enheten, er kravene som gjelder på det tidspunktet, oppfylt.

Lists.personal Lists.lean 84

Med B som leder hele tiden, skjer hver menneskelig utgang fra enheten mens den ansvarlige personen er i live.

Lists.before Lists.lean 89

I eksemplet var B i live tidligere, død på dag én og fortsatt død på dag to.

## 70

**Å ta turer som et moteksempel til den tidligere definisjonen av tid**

Sjekk tre personers eksempel først, og sammenlign deretter livskalenderen med forrige bok. Sammenligningen importerer de tidligere tolkningene separat.

Lists.repeated Lists.lean 92

I hvert intervall fra dag tre og framover kan vi finne to rettssaker med identiske historier frem til det punktet og forskjellige svar etterpå.

Lists.realized Lists.lean 110

I eksemplet vi bygget, finner vi en unik første uunngåelig post og identifisere B som sin eier. Vi har fastslått at B først kommer tilbake til livet på dag tre og forblir i live på dag fire.

Lists.continued Lists.lean 116

Det samme trepersonseksperimentet oppfyller også vilkårene for å fortsette testen hver dag. Dette etablerer fortsatt liv fra dag tre og framover.

Lists.relay Lists.lean 124

La A og C ta tur. En levende, autorisert person sender fortsatt hver melding, mens B kan forbli død hele tiden.

Comparison.exact17 Comparison.lean 28

I henhold til den tolkningen som ble vedtatt i den forrige boken, er punkt 17 tilsvarende en første gjenoppliving i henhold til menneskets natur på dag tre.

Comparison.transport17 Comparison.lean 36

Når vi har funnet en sammenheng mellom personen og dødsdagen, så antyder punkt 17 i den forrige boken og den første returneringen på dag tre i den nye kalenderen hverandre.

Comparison.pattern17 Comparison.lean 41

Den forrige boken krever allerede liv for å fortsette. Når punkt 17 holder, som avgjør tilstanden til hver dag etter døden.

Comparison.projection Comparison.lean 56

Sammenlign bare kalenderen av livet fra dagen for døden. En kalender som passer til punkt 17 kan også passe et eksempel fra den forrige boken der alle 31 punkter passer. Dette resultatet gjelder bare den kolonne.

Comparison.instantiates Comparison.lean 68

Eksemplet med fortsatt liv fra dag tre samsvarer med tidssøylen i en modell i forrige bok som oppfyller alle 31 elementer.

## 71

**Sammenligning med punkt 17 i forrige bind**

Sjekk bare livskalenderen fra dødsdagen. Vi må fortsatt levere de andre betingelsene i forrige bok separat.

Comparison.never Comparison.lean 73

Kalenderen uten tilbake til livet kan ikke passe punkt 17 i den forrige boken.

Comparison.old\_independent Comparison.lean 77

Den samme innspilte meldingen og personen kan passe to kalendere. En av dem samsvarer med tidssøylen i det fulle tidligere eksemplet. Den andre feiler selv punkt 17.

Comparison. fresh\_independent Comparison.lean 87

Selv når et nytt svar og en reell gjenoppstandelse er etablert, kan den første datoen variere. En kalender oppfyller de tidligere tidskriteriene, og en annen ikke.

Comparison.alternative Comparison.lean 102

Når vi har funnet personen og tiden, bekreft at det ikke er liv på dag to og et nytt personlig svar på dag tre. Punkt 17 følger under tidligere lesning.

Comparison.nonvacuous Comparison.lean 111

Et gyldig datasett oppfyller virkelig disse ekstra kravene sammen. Konklusjonen holder uten noen motstrid mellom betingelsene.

Comparison.complete\_time Comparison.lean 121

Med nye svar hver dag og de andre kravene på plass, kan kalenderen passe en komplett tidligere modell. Det tidligere eksempelet forsyner fortsatt de andre kolonnene.

Comparison.gaps\_matter Comparison.lean 132

Selv med en første retur på dag tre, er kalenderen med mellomrom mellom vekslende svardager ikke i samsvar med det tidligere kravet om kontinuitet. Det kan ikke passe hele lesningen av punkt 17.

Comparison.read\_day Comparison.lean 143

Velg hvilken som helst startdato og person. Med en ekte match mellom kalenderne, kan vi sjekke påstanden om den første retur over dem.

## 72

**Tilbake til antagelsen at noe eksisterer**

I et ikke-tomt domene kan vi fylle i to motsatte livskalendere hvis de andre matematiske betingelsene forlater kalenderen fri.

Comparison.named\_route Comparison.lean 150

Vi lar det være åpenbart hvilken rolle som er avgjørende. Fra nettverket, de to lister over kvalifikasjoner og det nye svaret, finner vi ut hvem som tar på seg oppgaven, og at den første utvinningen skjer på den tredje dagen. Å identifisere denne personen med personen i forrige bind krever et eget argument.

Comparison.three\_people Comparison.lean 161

Eksemplet med tre personer gir en kalender som er i samsvar med punkt 17 i forrige bind. Datoene er i linje. Vi har ennå ikke fastslått at personen i eksperimentet er den historiske Jesus.

Comparison.no\_name\_rescues Comparison.lean 171

I et eksempel der ingen lever igjen etter døden, kan ikke selv valg av navn og datoer fritt etterpå gi oss en match for punkt 17.

Comparison.necessary\_part Comparison.lean 186

Hvis en persons liv og dødskalender passer til en komplett modell fra forrige bind, passer den også til punkt 17 i den modellen.

Comparison.arbitrary\_name Comparison.lean 197

Velg hvilken som helst kandidat. Vi kan få to kalendere til å være på samme tid gjennom dag to. Etter det, matcher en tidssøylen til det komplette tidligere eksemplet og den andre feiler punkt 17 for alle.

Comparison.free\_background Comparison.lean 216

Enhver ekstra bakgrunn med et ikke-tomt eksempel som forlater livets kalender fri tillater fortsatt disse to motsatte fullføringer.

Comparison. from\_bare\_existence Comparison.lean 224

Et ikke-tomt domene alene garanterer ikke at noen dør og vender tilbake som punkt 17 krever, og utelukker heller ikke en kalender som passer til det fulle tidligere eksempelet.

Sider · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Eksistensens indre struktur](book-3-1.md#1)

[Leseveiledning](README.md) · [Les sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Bibelspørsmål (265)](questions.md) · [Hva vi antar (144)](premises.md) · [Hva vi kan konkludere (49)](claims.md)
