# Credo · 2 · Fra eksistens til Kristus? · 41–72

[Læsevejledning](README.md) · [Læs sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Spørgsmål om Bibelen (265)](questions.md) · [Hvad vi antager (144)](premises.md) · [Hvad vi kan konkludere (49)](claims.md)

Dansk · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Sprogindeks](../../LANGUAGES.md)

> Denne tekst blev oversat af computer og kan indeholde fejl. Sammenlign denne oversættelse med originalen, før du underviser ud fra den. Den engelske tekst vises, hvor en oversættelse mangler.

Denne læseudgave følger de oprindelige sidenumre. Kontroller den oprindelige for diagrammer, formler og eksperimenter.

Sider · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Hvordan siger vi "mindst så mange"?**

Først skal vi tælle det nødvendige antal objekter. Derefter kan du samle de mindre spørgsmål i en tabel med svar efter nummer.

Equality.fill\_depth Spectrum.lean 43

Hvis man efter hinanden beder om flere forskellige objekter, tilføjes det samme antal indlejrede kvantifikatorer.

Equality.makes\_space Spectrum.lean 50

Når vi har fundet et givet antal objekter, kan ingen kortere liste indeholde dem alle.

Equality.fill\_correct Spectrum.lean 64

Med nogle forskellige genstande i hånden kan vi finde det nødvendige antal friske, præcis når den samlede kapacitet er tilstrækkelig.

Equality.atLeast\_correct Spectrum.lean 85

Sætningen vi skrev for "mindst dette tal" udtrykker virkelig en nedre grænse på antallet.

Equality.capacity Spectrum.lean 88

Et værelse med et fast antal pladser kan rumme en gruppe, når der ikke er flere end pladserne.

Equality.sharp Spectrum.lean 98

For at teste, om der er mindst én genstand mere, giver det forkerte svar, hvis man stopper med en. Generelt kan vi ikke sænke grænsen på kontrollen.

Equality.word\_ok Spectrum.lean 109

At skrive et program som en logisk sætning bevarer svaret.

Equality.yes\_branch Spectrum.lean 112

Når betingelsen er opfyldt, behøver vi kun det første af de to svar.

Equality.no\_branch Spectrum.lean 117

Når betingelsen mislykkes, har vi kun brug for det andet svar.

## 42

**Hvilke spørgsmål er uden for selve sproget?**

Vi bruger kun førsteordens logik, lighed og variabler uden videre betydning. At tilføje navne, farver eller slægtskab kræver en ny undersøgelse.

Equality.profile\_correct Spectrum.lean 126

Gør svarene til hvert tal til en række spørgsmål. For hvert tal, der overstiger den valgte grænse, anvendes det endelige svar igen.

Equality.profile\_depth Spectrum.lean 140

Spørgsmålene om antal forbliver inden for den valgte grænse for indkvartering.

Equality.sizes\_only Spectrum.lean 153

I et sprog med ligestilling alene kan hver sætning uden åbne variabler erstattes af en kombination af tærskler på antallet. Det virker i både endelige og uendelige domæner.

Equality.spectra Spectrum.lean 165

Angiv sandhedsværdierne for hver størrelse, der starter med nul. Sætninger, der kun bruger ligestilling, udtrykker præcis de lister, der til sidst holder op med at ændre sig.

Equality.formula\_fixed Spectrum.lean 189

Med kun ét sted tilbage til at identificere et objekt og ingen ekstra navne eller relationer, omdøber alt bevarer dommen.

Equality. formulas\_cannot\_name Spectrum.lean 193

Hvis en formel af denne art udvælger nøjagtigt ét objekt, kan der ikke have været to forskellige objekter til at begynde med.

Equality.no\_parity Spectrum.lean 197

Ingen enkelt sætning, der kun bruger lighed, kan teste, om størrelsen er lige for hver positiv finit størrelse.

Equality.nat\_room Spectrum.lean 205

Uanset hvor mange steder vi angiver, er der nok forskellige naturlige tal til at fylde dem.

Equality.no\_finiteness Spectrum.lean 209

Enhver sætning, der bruger ligestilling alene, som gælder i hvert endeligt ikke-tomt domæne, gælder også i det uendelige domæne af alle naturlige tal.

## 43

**Her og overalt**

Nødvendigheden er altid relativ til de muligheder, vi indrømmer. At finde noget her giver os ikke ret til at antage, at alle kasser er ikke tomme.

Possibility.unavoidable Possibility.lean 21

Når hver ting skal komme med alt, hvad det har brug for, er en sag ikke tom, når den fælles kilde er til stede.

Possibility.necessary\_iff Possibility.lean 25

Når alle afhængigheder respekteres, er den fælles kilde til stede i hvert tilfælde, præcis når hvert tilfælde er ikke tomt.

Possibility. one\_necessary\_source Possibility.lean 30

Kombiner de tre regler til en fælles kilde med to betingelser på hver verden. Hver verden er ikke tom og indeholder alt, hvad dens medlemmer har brug for. Så er der en unik kilde overalt.

Possibility. path\_characterization Possibility.lean 42

Hver liste, der respekterer afhængighederne og inkluderer A, skal inkludere B, når vi kan følge afhængighederne fra A til B.

Possibility. robust\_necessity Possibility.lean 46

Blandt alle ikke-tomme lister, der respekterer afhængighederne, er den fælles kilde alene uundværlig for hver liste.

Possibility. no\_modal\_shortcut Possibility.lean 59

Selv med noget her og en unik kilde i diagrammet, at tillade en tom liste udelukker noget at være til stede overalt.

Possibility.shifting Possibility.lean 69

A og B skifter om. Nogen er altid til stede, men ingen er til stede hele tiden.

Possibility. common\_by\_omission Possibility.lean 82

Lad os antage, at ingen liste er tom, vi kan kombinere fravær fra to lister, og en liste er endelig. Mindst én person er aldrig fraværende.

Possibility.endless\_loss Possibility.lean 106

Fortsæt med at hæve udgangspunktet for hele tal. Hver liste er ikke tom, og vi kan blive ved med at indsnævre den. Til sidst falder alle heltal ud.

Possibility. indistinguishable\_doubles Possibility.lean 114

To mennesker kan altid dukke op sammen, selv når alle regler gælder. Alene vedvarende tilstedeværelse giver mulighed for unikhed.

## 44

**Hvis der er mennesker til stede sammen, hvorfor er det så stadig usikkert hvor mange der er?**

Hvis man begrænser listen så meget som muligt, viser det kun, at alle de andre altid er til stede. Vi må stadig spørge, om man kan skelne mellem to ting.

Presence.minimum Presence.lean 23

Hvis vi kan kombinere fravær og have en endelig liste, indeholder en liste præcis de mennesker, der altid er til stede.

Presence.iff\_minimum Presence.lean 49

Med en begrænset liste kan vi kombinere to sæt fravær, når der findes en liste, der indeholder alle og kun de personer, der altid er til stede.

Presence.unique\_pattern Presence.lean 55

Betingelserne på listerne sikrer, at der altid er mindst én person til stede. Alle disse mennesker har en fælles udseende.

Presence.unique\_bearer Presence.lean 61

At der kræves en liste, der adskiller hvert par af forskellige personer, giver os yderligere garanti for, at kun én person altid er til stede.

Presence.joint\_room Presence.lean 72

I eksemplet, hvor en person er valgfri, og alle andre altid er til stede, kan vi bevare fraværene fra to lister på én gang.

Presence.necessary\_room Presence.lean 80

I dette eksempel er alle bortset fra den valgfri person altid til stede.

Presence.mem\_enum Presence.lean 92

Den endelige liste af tal, vi genererer, indeholder alle tal i det angivne område.

Presence.any\_size Presence.lean 103

Ethvert positivt heltal kan være det nøjagtige antal mennesker, der altid er til stede. Selv om listen varierer, kan de mennesker dele et fælles mønster af udseende.

## 45

**Hvordan danner individuelle afhængigheder en sti?**

Her følger vi pilene fra resultater tilbage til betingelser. At afslutte hver sti, at genforene grene og forbinde diagrammet løser hver et andet problem.

Path.one Dependence.lean 20

En enkelt direkte afhængighed er allerede en afhængighedsvej.

Path.append Dependence.lean 22

Hvis du kan nå A og derefter gå fra A til B, vil de to stier føre dig til B.

Path.along Dependence.lean 27

En egenskab bevaret langs hver kant bevares hele vejen til den anden ende af enhver endelig sti.

Ground.pinned Dependence.lean 56

At spore tilbage fra et punkt uden forudsætninger fører os kun til selve det punkt.

Ground.bound Dependence.lean 61

Hvis alle bagudgående søgninger slutter, kan vi komme fra et hvilket som helst punkt til et uden yderligere forudsætninger.

Ground.normal Dependence.lean 72

Hvis hver baglæns søgning slutter og hver gaffel kan slutte sig til, når vi kun til et ultimativt udgangspunkt fra et givet sted.

Ground.transport Dependence.lean 90

Hvis alle baglæns søgninger slutter og grene kan slutte sig sammen igen, så fører to punkter, der er forbundet, når vi ignorerer pilretninger, tilbage til det samme endelige udgangspunkt.

Ground.one\_source Dependence.lean 100

Et ikke-tomt netværk, afslutning af enhver tilbagevendende søgning, grene, der kan genforenes, og et sammenkoblet diagram sikrer en unik fælles kilde.

Forks.without\_contact Forks.lean 11

Behold terminationen og reglen for gaffel, men tillad to isolerede punkter. Vi kan miste den fælles kilde.

Forks.without\_join Forks.lean 28

Hold forbindelsen og afslutningen, men lad én ting afhænge af to ikke-forbundne forhold. Vi kan igen miste den fælles kilde.

## 46

**Udelukker en kilde muligheden for at spore tilbage evigt?**

At kunne nå til det samme sted til sidst er forskelligt fra at alle stier ender.

Ground.near\_forward Dependence.lean 106

Enhver rute vi kan følge langs pilene forbliver åben efter vi sletter retningerne.

Ground.near\_backward Dependence.lean 111

Slet vejledningen, så kan vi også følge en rute langs pilene baglæns.

Ground.conditions Dependence.lean 116

Med en fælles kilde er der ingen isolerede dele. Hver gavels grene kan mødes ved kilden.

Ground.exact Dependence.lean 122

I et ikke-tomt netværk, hvor enhver baglæns søgning slutter, er det at have en unik fælles kilde det samme som at være forbundet med hver gaffel, der kan slutte sig til.

Ground.unique\_primitive Dependence.lean 126

Når vi har en fælles kilde uden forudsætninger, er der ikke noget andet uafhængigt udgangspunkt i diagrammet.

Ground.rank Dependence.lean 129

Hvis et niveau, der er markeret med et naturligt tal, reduceres med hvert skridt tilbage, skal søgningen afsluttes.

Forks.without\_stop Forks.lean 51

Hvert tal afhænger af et større. Diagrammet er forbundet, og grene kan mødes, men vi når aldrig udgangspunktet.

Forks. termination\_not\_required Forks.lean 76

Vi kan gå direkte til nul eller til større tal. Der er stadig en unik fælles kilde, men nogle stier ender aldrig.

## 47

**Hvad kan vi lære af disse beretninger?**

For at kunne finde et svar kræver det kun en korrespondance. Det er ikke klart, om nogen har lært at bruge den eller kan kontrollere udfaldet.

Info.readable\_iff Information.lean 35

Vi kan finde et svar fra et signal alene, når svaret er det samme i to situationer, der giver det signal.

Info.complete\_iff Information.lean 45

Et signal svarer på alle ja-eller-nej-spørgsmål om forsøgene, hvis og kun hvis forskellige forsøg altid giver forskellige signaler.

Info.propagate Information.lean 54

Antag, at der er en fælles kilde, hvor hver bagudgående søgning slutter, og input bestemmer nedstrømsresultater. Identike optegnelser ved kilden giver derefter identiske optegnelser i hele netværket.

Info.source\_criterion Information.lean 63

I dette deterministiske netværk kan kilden skelne mellem alle forsøg nøjagtigt, når optegnelserne i hele netværket sammen kan skelne dem.

Info.first\_difference Information.lean 71

Hvis netværket ændrer sig, og input bestemmer downstream-resultater, kan kun kilden ændre sig, mens alle dens direkte input forbliver faste.

Info.frozen Information.lean 83

Når input bestemmer downstream resultater og hver bagud søgning ender, fastsætter den fælles kilde fastsætter hele netværket.

Info.powers Information.lean 87

Hvis signalet skelner mellem alle tilfælde, er det at kunne sætte det til enhver mulig værdi, det samme som at kunne realisere enhver opnåelig beskrivelse af et tilfælde.

Info.signal\_not\_control Information.lean 96

Det samme billede skelner mellem to situationer. En controller kan vælge begge dele, og en anden kan kun vælge én. At se forskellen giver ingen garanti for kontrol.

Info.internal\_limit Information.lean 106

Hvis hver stat kun kan kode et spørgsmål, vil mindst et ja-eller-nej-spørgsmål om staterne være væk fra listen.

Info.two\_laws Information.lean 118

To punkter med en enkelt ensidig afhængighed opfylder alle tre betingelser. Veje slutter, grene kan slutte sig sammen igen, og diagrammet er forbundet.

Info.need\_local\_law Information.lean 129

Lad et punkt længere nede i strømmen ændre sig af sig selv. Kilden kan forblive fast, mens de kombinerede optegnelser stadig adskiller to tilfælde.

## 48

**Hvordan kan vi forbinde to navne?**

Først kræves der sammenhængende spor. Læs hver enkelt person i begge retninger og følg forbindelserne én efter én langs en kæde.

Names.rev Names.lean 25

Hvis en kæde af spor fra samme person fører fra A til B, fører den også fra B til A.

Names.trans Names.lean 30

Hvis beviserne forbinder A med B som den samme person, og også forbinder B med C på den måde, forbinder de A med C.

Names.same Names.lean 32

Hvis alle sporene er pålidelige, kan en kæde af dem identificere én person.

Names.conflict Names.lean 40

Hvis en pålidelig optegnelse siger at navne fra to forskellige grupper henviser til forskellige mennesker, må de mennesker der tilhører disse grupper være forskellige.

Names.card Names.lean 48

To navne er forbundet med samme person-links, når de navne, der kan nås fra hver af dem, er identiske.

Names.faithful Names.lean 55

Uden konflikt kan vi tildele en anden person til hver gruppe af navne og tilfredsstille alle sporene.

Names.consistent Names.lean 59

Det er muligt at tildele alle navne til personer, når der ikke er et par, der udtrykkeligt kaldes forskellige, der også er forbundet med samme person.

Names.equality Names.lean 65

Med ensartede spor og ingen begrænsning på antallet af personer, to navne må henvise til den samme person kun hvis en kæde af samme person spor forbinder dem.

## 49

**Hvornår kan vi udelukke en anden person?**

Kan vi sammenflette to navne? Sammenlign et lignende spørgsmål i netværket. Hvis alle skal igennem én person, udelukker det så andre succesfulde hold?

Names.fuse Names.lean 71

Når vi erstattet B's tal med A's, har begge det samme tal.

Names.changed Names.lean 73

Når vi kun sammenføjer to grupper af tal, så skal alle tidligere adskilte tal, der bliver lige, komme fra de to grupper.

Names.can\_merge Names.lean 82

Hvis ingen spor siger, at de to grupper nævner forskellige mennesker, så passer det at behandle dem som én person stadig til alle kendte forhold.

Names.inequality Names.lean 92

Med ensartede spor må to navne henvise til forskellige mennesker, hvis og kun hvis mindst en ledetråd mellem de to grupper siger, at folk er forskellige.

Names.undecided Names.lean 98

Uden en kæde af samme person eller beviser for forskellige personer, kan vi arrangere en sag med en enkelt person og en anden med to.

Names.elimination Names.lean 104

Hvis listen virkelig omfatter alle, og vi har udelukket alle andre kandidater, kan vi identificere den, der er tilbage.

Network.aligns Network.lean 10

I testnetværket er den person, der bestemmer, om holdet dækker alle ruter, den samme person, som alle ruter til en offentlig terminal skal passere igennem.

Network.one Network.lean 24

Markér begge terminaler som mennesker. Der er stadig kun én person, som alle ruter skal passere igennem.

Network.both\_teams Network.lean 36

At én person alene kan dække alle ruter. De andre kan også lykkes ved at dække begge terminaler.

Network.weaker Network.lean 44

Selv med kun én person på hver rute kan begge hold i en division lykkes. De to krav er forskellige i deres styrke.

## 50

**Hvilke punkter skal hver rute passere igennem?**

Angiv hvilke punkter, vi kan bruge langs en sti. Hvis der findes en vej gennem området, kan vi undersøge, hvilke punkter hver rute har brug for.

Route.start Routes.lean 19

Et område, der giver mulighed for en komplet rute, skal omfatte dens udgangspunkt.

Route.last Routes.lean 24

En region, der giver mulighed for en komplet rute, skal også omfatte destinationen.

Route.relax Routes.lean 29

Udvid området, og alle tidligere åbne ruter forbliver åbne.

Route.prepend Routes.lean 34

Tilføj et trin foran og inkluder det nye udgangspunkt i regionen for at gøre en længere rute.

Route.append Routes.lean 38

To stier, der mødes i samme region, danner også en sti i den region.

Route.plain Routes.lean 43

Fjern begrænsningerne på punkter langs vejen, og alle tidligere åbne ruter forbliver åbne.

Route.paths Routes.lean 48

Hvis der er en sti, kan vi følge den, når alle punkter er tilladt.

Route.tails Routes.lean 53

Fra hvert punkt langs en tilladt rute kan vi fortsætte til dens oprindelige destination.

Route.trim Routes.lean 58

Ved at fjerne punkter, der ikke kan nås fra et tidligere startsted, bevares denne del af ruten gennem det nuværende startpunkt.

RouteOrder.closed Routes.lean 71

Hvis det at gå tilbage et skridt ad gangen må ende, kan det at gå mindst et skridt ad gangen heller ikke fortsætte for evigt.

RouteOrder.lower\_of\_ne Routes.lean 80

At komme fra A til et andet punkt B kræver mindst ét skridt.

RouteOrder.no\_loop Routes.lean 85

Hvis alle baglæns søgninger slutter, kan intet positivt antal skridt føre os tilbage til det samme sted.

## 51

**I hvilken rækkefølge skal vi gå igennem disse punkter?**

Spor en besked fra modtageren tilbage til kilden. Hvis alle ruter tilbage fra B går gennem C, så er C tættere på kilden end B eller er B selv.

RouteOrder.antisym Routes.lean 89

Lad os sige, at alle eftersøgninger skal stoppe. Hvis vi kan spore A tilbage til B og B tilbage til A, må de være i samme position.

RouteOrder.minimal Routes.lean 95

Når hver baglæns søgning slutter, har ethvert ikke tomt sæt af kandidatpunkter mindst en, som vi kan spore tilbage til ingen andre kandidater.

RouteOrder.self Routes.lean 108

Alle ruter, der starter på et punkt, omfatter det punkt.

RouteOrder.endpt Routes.lean 109

Alle ruter til en given destination omfatter denne destination.

RouteOrder.transfer Routes.lean 111

Hvis et krævet punkt er forskelligt fra udgangspunktet, forbliver det uundgåeligt efter ethvert første trin.

RouteOrder.below Routes.lean 114

Hvis vi kan nå kilden, kan vi også nå hvert punkt, der ligger på alle stier til den.

RouteOrder.comesAfter Routes.lean 117

Alle veje til kilden går gennem A. Alle veje fra A til kilden går gennem B. Så den oprindelige vej skal også gå gennem B.

RouteOrder.if\_children Routes.lean 120

Hvis et punkt er uundgåeligt efter hvert første skridt, er det allerede uundgåeligt, før vi når kilden.

RouteOrder.compare Routes.lean 127

Punktene på hver rute fra et givet sted til kilden har en rækkefølge. Mindst en af de to ligger på hver rute fra den anden til kilden.

RouteOrder.nearest Routes.lean 142

Fra enhver ikke-tom gruppe af fælles uundgåelige punkter kan vi vælge den, der er tættest på kilden. Alle andre må igennem den for at nå kilden.

## 52

**Hvornår betyder et møde i par, at der kun er én person til stede?**

Tæl kun punkter markeret som mennesker på forhånd. Ruter kan dele en maskine uden at dele en enkelt person.

Bottleneck.flip Bottleneck.lean 25

Hvis ruter fra A og B deler et uundgåeligt punkt, så bevarer bytte A og B dette faktum.

Bottleneck.backwards Bottleneck.lean 29

Hvis mærkerne på to stier ikke overlapper hinanden, så bliver de adskilt ved at bytte stierne.

Bottleneck.consolidate Bottleneck.lean 35

Antag, at hvert muligt næste skridt tilbage på denne side deler en uundgåelig person med den anden side. Vi kan finde én person, som begge sider allerede har været igennem.

Bottleneck.advance Bottleneck.lean 48

Hvis parterne ikke har nogen uundgåelig person til fælles, kan en side, der stadig mangler kilden, tage mindst et skridt tilbage og beholde denne ejendom.

Bottleneck.lift Bottleneck.lean 55

Lad os antage at to ruter ikke har nogen mennesker. Hvis det punkt, vi vil tilføje, ikke deler nogen med den anden rute, kan vi sikkert tilføje det trin.

Bottleneck.base Bottleneck.lean 63

Når en ende allerede er kilden, og de to sider ikke deler nogen uundgåelig person, kan vi direkte vælge to ruter, der ikke deler nogen mennesker.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Hvis alle bagudgående søgninger slutter, har to sider uden nogen uundgåelig person til fælles, komplette ruter, der ikke deler nogen mennesker overhovedet.

Bottleneck.pair\_iff Bottleneck.lean 92

Hvert par ruter, der er sporet tilbage fra de to modtagere, deler en person, præcis når der er en person, som ingen af parterne kan undgå.

Bottleneck.common Bottleneck.lean 113

Givet en kilde og en modtager, antage hver baglæns søgning ender og hvert par af komplette ruter deler en person. Af alle de mennesker på hver rute, er der præcis én, der er tættest på kilden.

Bottleneck.from\_gate Bottleneck.lean 130

Hvis der er én person på hver rute, vil to ruter naturligvis mødes med den person.

Bottleneck.criterion Bottleneck.lean 133

Under vores netværksbetingelser er det at teste, om hvert par ruter deler en person, det samme som at teste for en unik fælles budbringer, der er tættest på kilden.

Bottleneck.failure Bottleneck.lean 139

Hvis ingen mennesker er på hver rute gennem netværket, kan vi vælge to ruter, der deler ingen mennesker.

## 53

**Spore forskelle i, hvad vi modtager tilbage til afsenderen**

Saml alle modtagernes beskeder. Hvis input bestemmer output, fører en forskel i output tilbage til en forskel upstream.

Transmission.trace\_change Transmission.lean 22

I et netværk, hvor input bestemmer resultater, lader forskellige optegnelser hos modtageren os spore en vej med forskelle helt tilbage til kilden.

Transmission. carries\_difference Transmission.lean 40

Hvis der i de efterfølgende optegnelser skelnes mellem to forsøg, skal optegnelsen på hver uundgåelig post også skelne mellem disse to forsøg.

Transmission.clarity Transmission.lean 46

Hvis de modtagne optegnelser skelner mellem alle sager, skelner optegnelsen på en post, der er fælles for hver rute, også mellem dem alle.

Transmission.source\_clear Transmission.lean 54

Hvis de modtagne optegnelser skelner mellem alle tilfælde, skelner optegnelsen ved kilden også mellem dem alle.

Transmission.read\_together Transmission.lean 58

Under disse betingelser kan kilden og det delte indlæg besvare de samme ja-eller-nej-spørgsmål om forsøgene fra deres optegnelser.

Transmission.source Transmission.lean 91

Under de fulde netbetingelser er der en enkelt fælles kilde. Den er til stede i alle sager, og dens optegnelser er kendetegnende for alle retssager.

Transmission.channel Transmission.lean 97

For en sådan kilde er der præcis én nærmeste menneskelige post fælles for hver rute. Den indtager et andet sted end kilden og adskiller lige så mange prøvelser.

Transmission.combined Transmission.lean 104

Ved at bringe de to argumenter sammen i et netværk identificeres både den unikke fælles kilde og den delte post, der er tættest på den.

Transmission.no\_visibility Transmission.lean 111

Hvis nedstrømsoptegnelser ikke kan skelne mellem alle forsøg, kan vi give et eksempel, hvor kilden skelner mellem forsøg, som den uundgåelige post ikke kan.

## 54

**Kombinere lister fra uendeligt mange mennesker**

Begynd med en almindelig matematisk metode. Tilføj én person ad gangen og tillad, at en kæde af indlejrede lister kan kombineres.

Chain.le\_self Chain.lean 26

Alle på en liste tilhører den liste.

Chain.antisym Chain.lean 28

Hvis hver af de to lister indeholder den anden, er det de samme personer.

Chain.trans Chain.lean 31

Alle på liste A er på liste B. Alle på liste B er på liste C. Så alle på liste A er på listen C.

Chain.member Chain.lean 34

Kombiner folkene fra flere lister, og hver original liste er indeholdt i den kombinerede.

Chain.extend Chain.lean 50

Hvis du tilføjer en udvalgt person, bliver alle på listen.

Chain.compareWith Chain.lean 52

Sammenlign en hvilken som helst fase med en fase, der opfylder reglen om at tilføje én person ad gangen. Den anden fase passer enten ind i den eller indeholder allerede dens næste trin.

Chain.tight Chain.lean 72

Hver etape, vi bygger, opfylder reglen om at tilføje én person ad gangen.

Chain.tower Chain.lean 102

Der kan sammenlignes lister, der er opdrættet på den angivne måde. Af to, må den ene indeholde den anden.

Chain.top Chain.lean 108

Vælg en ny person, når der mangler nogen, og tillad, at indlejrede lister kombineres. Vi kan med tiden inkludere alle.

Chain.induction Chain.lean 120

Antag, at en egenskab gælder for den tomme liste, overlever tilføjelse af enhver person og overlever kombinere indlejrede lister. Så gælder det for listen over alle.

## 55

**Hvor meget betyder tre afstemningsregler tilsammen?**

Flere ja-stemmer kan ikke skade. Hvis man omdrejer hver stemme, omdrejer man resultatet. At tælle rækkerne først og kolonnerne først giver det samme svar på alle kvadratiske tabeller.

Selection.endpoints Selection.lean 31

Hvis flere ja-stemmer ikke kan skade, og omvendt alle stemmer omvender resultatet, går enstemmig afvisning tabt og enstemmig godkendelse vinder.

Selection.exclusive Selection.lean 36

I henhold til disse to regler kan to hold uden fælles medlemmer ikke hver især fremlægge forslaget på egen hånd.

Selection.no\_split Selection.lean 40

Når alle tre afstemningsregler gælder, taber to hold, der taber hver for sig, også sammen.

Selection.chain\_limit Selection.lean 68

Tag en kæde af indlejrede tabende hold af enhver længde. De tre regler garanterer, at selv det kombinerede hold taber.

Selection.single Selection.lean 86

Selv med uendeligt mange vælgere, sikrer de tre regler, at nogen kan få forslaget med én stemme.

Selection.individual Selection.lean 95

Antag, at flere ja-stemmer ikke kan skade, og at omvendt afstemning omvender resultatet. Hvis en person kan vinde alene, må forslaget tabe uden den person.

Selection.identity Selection.lean 106

Hvis resultatet af hver afstemning altid matcher både A's stemme og B's stemme, skal A og B være den samme person.

Selection.exactly\_one Selection.lean 109

Sammen giver de tre regler en unik besluttende vælger. Resultatet stemmer altid overens med den person, der har svaret.

Selection.point\_laws Selection.lean 114

At vælge en besluttende vælger på forhånd og tage denne persons svar som resultat, opfylder virkelig alle tre regler.

Selection.as\_point Selection.lean 117

Hvis en regel stemmer overens med én persons stemme i hver afstemning, er det den samme funktion som at læse denne stemme direkte.

Selection.characterization Selection.lean 122

De tre stemmeregler tilsammen svarer til, at der altid er én vælger, hvis stemme afgør resultatet.

Selection.no\_anonymous Selection.lean 132

Med to forskellige personer kan vi ikke opfylde alle tre betingelser og samtidig insistere på, at omveksling af to stemmer aldrig ændrer resultatet.

## 56

**Hvad kan ændre sig, hvis vi dropper en regel?**

Kontroller de tre betingelser på små eksempler. Spørg derefter om det er muligt at hjælpe alle sammen og hver enkelt person individuelt.

Choices.more\_mono Choices.lean 19

Når et flertal på tre allerede godkender, kan en mere ja-stemme ikke forårsage et tab.

Choices.more\_dual Choices.lean 25

Hvis alle tre stemmer bliver omvendt, bliver flertalsafgørelsen omvendt.

Choices.table\_result Choices.lean 33

På det samme firkantede bord med tre personer vinder den, der først har taget flertal i rækkerne, og den, der først har fået flertal i kolonnerne, taber.

Choices.without\_exchange Choices.lean 36

Flertalsafstemning blandt tre opfylder de to første regler. Uden række- og kolonne-reglen behøver en person ikke at afgøre resultatet.

Choices.without\_dual Choices.lean 46

Lad en ja-stemme være nok. Flere ja-stemmer kan ikke skade, og rækker og kolonner er enige, men at vende alle stemmer kan holde resultatet uændret. Det er ikke en enkelt vælger, der skal bestemme det.

Choices.without\_mono Choices.lean 62

Man skal altid tage det modsatte af en bestemt stemme. Det respekterer omdrejningen og rækkefølgen i talmålingen, men flere ja-stemmer kan skade. Reglen er, at ingen må kopiere nogen anden stemme.

Choices.common Choices.lean 82

Forestil dig, at succes for alle sammen følger de tre regler, og at ingen enkeltmodtager har to adskilte succesfulde hold. En og samme person afgør derefter, om hver enkelt støttemodtager er en succes.

Choices. joint\_can\_hide\_backups Choices.lean 99

Selv når alle sammen er afhængige af én person, kan en bestemt modtager have andre medhjælpere. Tjek "alle sammen" og "hver person" separat.

## 57

**Hvem møder vi på hver vej?**

Et hold har succes, når hver rute opfylder mindst et af holdets medlemmer.

Cuts.increasing Cuts.lean 23

Når et hold dækker alle smitteruter, dækker tilføjelsen af folk alle ruter.

Cuts.presence Cuts.lean 28

Med en modtager og en tilgængelig kilde kan nogen dække hver rute alene, præcis når den person er på hver rute.

Cuts.all\_or\_none Cuts.lean 40

Hvis et hold fejler, skal de resterende mennesker lykkes. Denne betingelse svarer til at kræve, at alle par ruter deler en person.

Cuts.sole Cuts.lean 61

Alle undtagen en bestemt person fejler selv sammen, præcis når der er en rute, der ikke møder nogen anden budbringer.

Cuts.exact\_person Cuts.lean 76

En teams succes afhænger kun af, om en bestemt person deltager præcis, når alle ruter møder den pågældende person, og mindst en rute møder kun den pågældende person.

Cuts.dual\_point Cuts.lean 89

I et netværk med en rod, hvor sporing baglæns altid slutter, lykkes præcis én side af hver division, hvis og kun hvis nogen er på hver rute og er den eneste person på mindst en rute.

Cuts.coincide Cuts.lean 103

For disse regler om dækning af ruter, hvis præcis én side lykkes i hver division, alle tre afstemningsbetingelser allerede gælder.

Cuts.no\_second Cuts.lean 111

Hvis det er præcis den ene side, der vinder i hver division, kan to forskellige mennesker ikke hver for sig dække alle ruter.

## 58

**At være i stand til og villig til at hjælpe**

Der er to måder at bruge en kupon på. Først skal man præcisere, hvad der kan gøres, og hvad det koster. Sammenlign derefter de forskellige valg, der er foretaget i henhold til forskellige målemetoder.

Gift.singles Gift.lean 23

Hvis navne ikke gør nogen forskel på resultatet, skal to resultater, der kun gavner én person, have samme score.

Gift.strict\_iff Gift.lean 31

Antag, at alle enkeltmodtagere tæller lige meget, og at det altid forbedrer resultatet at hjælpe én person mere. Et alternativ er strengt at hjælpe én person, når det hjælper mindst to.

Gift.capacity Gift.lean 57

Hvis hver person ikke har et uafhængigt backup team, kan præcis én deltager alene bringe succes til alle og er nødvendig for hvert succesfuldt team.

Gift.outcome Gift.lean 74

Hvis nøgleaktøren kan gavne alle alene og vælger at opgive sin egen andel, er det præcis de andre, der får gavn.

Gift.offered Gift.lean 78

Under disse antagelser om evne og score, er der en unik nøgleperson, der kan overføre deres fordel til andre. Resultatet forbedres strengt, når mindst to andre har gavn af det.

Gift.still\_more Gift.lean 90

At give en bestemt person ekstra point kan stadig bevare reglen om, at alle nuværende modtagere og tilføje en mere forbedrer resultatet.

Gift.reversal Gift.lean 101

For de samme to anvendelser af kuponen kan det at give kun sig selv ekstra vægt vende præferencen, mens man stadig værdsætter hver ekstra modtager.

Roster.sample Roster.lean 10

Med nok forskellige objekter på en liste, kan vi matche hvert af et givet antal etiketter til en anden objekt.

Roster.expand Roster.lean 25

Hvis vi kan matche hver person i A med en anden person i B, så har B plads til mindst lige så mange mennesker som A.

Roster.capacity\_of Roster.lean 29

Hvis alle passer ind i et begrænset sæt separate pladser, er der en nøjagtig tæller. Vi kan liste så mange mennesker og ikke mere.

Roster.finite\_score Roster.lean 41

For enhver begrænset population er der en måde at score på, der ignorerer navne og belønninger ved at hjælpe en person til, mens alle tidligere modtagere bevares.

Roster.test\_case Roster.lean 81

Giv tre personer de samme muligheder for at indløse en kupon. To måder at vurdere en ekstra modtager på kan stadig være uenige om at opgive kuponen.

## 59

**Tidspunktet for en besked og afsenderens levetid**

To forsøg har identiske tidligere input og forskellige senere svar. På den uundgåelige post skal personen tale personligt, mens han er i live.

History.view\_iff History.lean 54

To poster stemmer overens op til et tidspunkt, når de matcher på hvert øjeblik på eller før det tidspunkt.

History.causal History.lean 62

Hvis input op til hver tid bestemmer resultater op til den tid, hele input historie bestemmer hele resultatet.

History.lost\_signal History.lean 68

På en post, der er forbeholdt en levende person, der taler personligt, sendes der ingen besked ud, når denne person er død.

History.silent History.lean 74

Hvis de tidligere optegnelser stemmer overens, og personen forbliver død i hele det senere interval, og ingen kan sende en besked i hans sted. Optegnelserne på posten stemmer stadig overens i begge retssager.

History.living\_window History.lean 85

Hvis tidligere input stemmer overens, men nye svar er forskellige, og forskellen skal gå gennem en post, hvor kun en levende person kan tale personligt, var den person i live i mindst et øjeblik i mellem.

History.actual\_again History.lean 94

Forbind en bekræftet død med et senere øjeblik, hvor den samme person er i live. Dette giver en rækkefølge af liv igen efter døden.

History.same\_bearer History.lean 101

Under de fulde netværksbetingelser, antage at den samme uundgåelige person virkelig døde. Et nyt svar, der opfylder betingelserne for personlig tale, antyder, at personen var i live igen inden for det givne interval.

History.next\_slot History.lean 110

Hvis tidsrummet krymper til blot det næste interval, finder den pågældende aktivitet sted i dette interval.

History.fresh\_origin History.lean 117

I et netværk, hvor downstream-punkter ikke kan ændre sig uden grund eller se fremtiden, skal en forskel i nye svar afspejle en ny forskel ved kilden.

## 60

**Test af forudindspillede og direkte svar**

En terminal er forbundet med kun én relæstolpe. Ændring af ledningerne kan lade udgangen uændret, så optegnelser alene kan føre os til at identificere den forkerte person som uundgåelig.

Relay.src Relay.lean 34

Med ledningerne i relæeksperimentet, fører hvert punkt tilbage til den samme kilde, der ikke afhænger af noget andet punkt.

Relay.graph Relay.lean 43

Denne ledning opfylder de tre betingelser. Ved at spore bagud kan grene slutte sig sammen igen, og hele diagrammet er forbundet.

Relay.gate Relay.lean 52

Den med terminalen forbundne budbringer findes på hver komplet rute.

Relay.short Relay.lean 63

For hver terminal kan vi give en komplet rute med kun tre punkter, terminalen, den person, der er forbundet med den og kilden.

Relay.unique\_gate Relay.lean 69

Følg den korteste rute. Der kan ikke være andre budbringere end den, der er forbundet med terminalen, på alle ruter.

Relay.first Relay.lean 77

Denne budbringer er den fælles budbringer, der er tættest på kilden.

Relay.signal Relay.lean 91

Send et signal på det valgte tidspunkt, og signalregistreringen skelner mellem de to inputværdier.

Relay.echo Relay.lean 96

Hvis modtagelsen ikke kan foregå afsendelsen, og to afsendelseslogfiler er enige om et givet tidspunkt, kan forsinket levering ikke skabe en tidligere forskel.

Relay.causalPast Relay.lean 106

Når en besked sendes ved eller før modtagelsen, bruger dette relæeksperiment ingen input, før den eksisterer.

Relay.laws Relay.lean 117

Hvis afsendelsen går forud for modtagelsen eller de sker sammen, opfylder relæforsøget alle de netværksbetingelser, der er anført her.

## 61

**Hvordan påvirker tidsforskellen vores dømmekraft?**

Brug interval 0 for liv før død og interval 1 for død. Sammenlign forklaringer på en meddelelse, der kun er modtaget i interval 2.

Relay.original Relay.lean 128

Kilden i eksperimentet er til stede i alle tilfælde, og dens optegnelse adskiller alle tilfælde.

Relay.channel Relay.lean 131

Det uundgåelige budskab indtager et andet punkt end kilden og giver nok information til at skelne mellem alle tilfælde.

Relay.chosen\_iff Relay.lean 135

En person er den første uundgåelige mellemmand, vi søger, hvis og kun hvis forbindelsen faktisk går gennem den person.

Relay.timing Relay.lean 141

I dette eksperiment kræver et nyt svar, at det sendes efter den oprindelige afskærmning og modtages inden den nye frist. Disse betingelser er også tilstrækkelige.

Relay.involved Relay.lean 170

Hver menneskelig post giver sit output på samme tid. At kræve, at kun de levende taler, svarer derfor til at kræve, at alle disse mennesker er i live, når de sender.

Cases.died Cases.lean 26

På begge kalendre var den person vi valgte i live tidligere og død på dag et.

Cases.recovered Cases.lean 30

På disse kalendere bestemmer skiftet til en senere tilbagevenden til livet nøjagtigt om den udvalgte person lever igen.

Cases.still Cases.lean 39

På kalenderen med ingen tilbagevenden til livet, forbliver den person død fra dag et og fremefter.

Cases.old Cases.lean 57

En optagelse, der er foretaget på forhånd, gør det muligt for personen at leve igen senere eller forblive død for evigt. Begge tilfælde passer til eksperimentet.

Cases.newTrial Cases.lean 62

Alternativet, hvor personen lever igen og giver et nyt svar på det tidspunkt, opfylder også alle betingelserne.

Cases.late\_but\_old Cases.lean 67

Ingen forsinkelse i afleveringen af den tidligere registrering gør den til et nyt svar i den forstand, at identiske tidligere registreringer efterfølges af forskellige svar.

## 62

**Hvordan fungerer et manuskript, der er valgt på forhånd?**

Send et nummer i starten. Et automatisk system bruger det til at vælge et svar. Denne konstruktion tillader enhver opslagstavle og efterlader dens virkelige gennemførlighed åben.

Archive.coding Archive.lean 38

Sæt et fælles format marker på hver offentlig rekord, og vi kan stadig fortælle, hvilket originalt indhold var det samme.

Archive.key\_read Archive.lean 42

Giv hver prøve et eget nummer. Når man læser den én gang, kan man skelne mellem prøvelserne.

Archive.read Archive.lean 47

Hvis de offentlige dokumenter fra begyndelsen var adskilte, holder det samme udgivelsesformat dem adskilte.

Archive.key\_iff Archive.lean 51

I denne konstruktion kan to forskellige forsøg have identiske historier ved kilden eller nøgleposten, før nummeret sendes.

Archive.causal\_iff Archive.lean 67

Vi kan offentliggøre alle optegnelser til tiden uden at bruge fremtidige oplysninger tidligt, præcis når forskellige forsøg har identiske resultater, før antallet ankommer.

Archive.laws Archive.lean 89

Når forsøgene har forskellige optegnelser og ingen af dem adskiller sig, før antallet ankommer, opfylder vores system alle kravene til netværket.

Archive.role Archive.lean 99

Det forudbestemte system har stadig en gyldig fælles kilde og en uundgåelig post, der videregiver alle de karakteristiske oplysninger.

Archive.active Archive.lean 105

Så længe alle er i live, når nummeret overdrages, respekterer senere automatisk offentliggørelse reglen om, at folk kun taler personligt, mens de er i live.

Archive.fresh\_iff Archive.lean 112

Med den korrekte tidsmæssige rækkefølge, en ny forskel vises præcis, når nummeret går ud efter den oprindelige afskærmning og de offentlige optegnelser afviger ved den nye frist.

## 63

**Hvor lang tid har vi brug for?**

Uden en uafhængig grænse for, hvornår manuskriptet blev valgt, kan vi holde hvert offentligt budskab nøjagtigt det samme og stadig give modsatte resultater for livet.

Archive.recordable Archive.lean 147

Antag, at hver retssag har en særskilt offentlig optegnelse. Hvis vi tildeler tal fra begyndelsen, kan vi levere de præcise registre, uanset om personen senere genvænnes eller ej.

Archive.no\_public\_test Archive.lean 155

Lad manuskriptet blive valgt på forhånd, og selv en offentlig optegnelse af enhver længde kan passe til to modsatte livskalender. Begge passerer netværkskontrol.

Archive.compatible\_live Archive.lean 163

Nogle beretninger der først senere er uenige, kan også komme fra en person der er vendt tilbage til livet og besvarer spørgsmålene med det samme. Disse opfylder betingelserne for et virkelig nyt svar.

Archive.remove\_duplicates Archive.lean 171

Behandle identiske offentlige optegnelser som et enkelt output. Hver original undersøgelse kan stadig få sin fulde optegnelse.

Archive.nobody Archive.lean 184

I en historie om to mennesker, dør den ene og forbliver død, mens den anden forbliver i live. Ingen lever igen efter døden.

Archive.stronger\_target Archive.lean 194

Hvis vi tillader forudgående arrangementer, kan selv en optegnelse der følger en bestemt personlig vej ikke garantere nogen stærkere påstand om at nogen skal leve igen efter døden.

Archive.existence\_only Archive.lean 202

Hvis et krav kræver, at mindst én person lever igen efter døden, kan den blotte eksistens af noget ikke etablere det på tværs af alle ikke-tomme domæner og alle livskalender.

Archive.both\_signs Archive.lean 209

I samme ikke-tomme domæne kan vi arrangere for at nogen skal leve igen efter døden eller for at ingen skal gøre det.

Archive.all\_logs Archive.lean 217

Hvis vi tillader forudgående valg af et script og ubegrænsede opslagstabeller, tillader hvert sæt offentlige optegnelser modsatte resultater for livet. Dette omfatter gentagne optagelser.

## 64

**Hvad kan det samme budskab udelukke?**

Det er forskelligt at fastsætte den offentlige journal, end at fastsætte de fuldstændige journaler på hvert enkelt punkt. Selv det sidste kan efterlade et liv i usikkerhed.

Cases.fresh Cases.lean 70

Eksemplet med et svar på stedet opfylder kravet om identiske tidligere optegnelser og forskellige nye svar på dag to.

Cases.same\_visible\_history Cases.lean 73

En tidligere optagelse og et svar på stedet kan bruge samme ledninger og give identiske optagelser på hver offentlig terminal til enhver tid.

Cases.output\_is\_sensitive Cases.lean 79

Selv svar der nøjagtigt afspejler to forskellige input, kan være blevet noteret på forhånd.

Cases.both Cases.lean 86

Fix navnene, ruter og alle meddelelser i netværket. Vi har stadig en kalender, hvor personen lever igen, og en, hvor personen aldrig gør.

Cases.even\_identified Cases.lean 94

Selv hvis den samme person udfylder roller som kilde og budbringer, tillader den tidligere optagelse stadig begge resultater for livet.

Cases.strong\_independence Cases.lean 100

Alle disse strukturelle forhold, sammen med en bekræftet død, garanterer hverken en senere genoplivning eller et fortsat fravær af liv.

Cases.stronger Cases.lean 108

Hvis en stærkere påstand kræver at den udvalgte person lever igen efter døden, kan de betingelser disse eksperimenter deler heller ikke garantere den stærkere påstand.

Cases.from\_existence Cases.lean 113

I denne model kan det blotte faktum om et ikke-tomt domæne bestemt ikke etablere påstande, som selv de stærkere eksperimentelle betingelser ikke kan etablere.

Cases.next\_life Cases.lean 120

Lad os antage, at kun denne person kan tale personligt på posten, at personen dør på dag et, og at der kommer et helt nyt svar på dag to. Personen er i live på dag to.

## 65

**På hvilken dag bliver personen først levende igen?**

Test et automatiseret svar, hvor én person udfylder to roller og de samme poster under forskellige ledninger separat. Datoen kræver stadig bevis for begge grænser.

Cases.realized Cases.lean 128

Vi kan skrive et konkret matematisk eksempel på det betingede argument ovenfor. Dens præmisser passer sammen.

Cases.machine Cases.lean 131

Lad en maskine svare efter at personen er død, og selv et helt nyt svar senere giver ingen garanti for, at personen var i live igen.

Cases.no\_identification Cases.lean 139

Behold hele eksperimentet, døden og det nye svar. En person kan udfylde både kilden og posten, eller to personer kan udfylde dem hver for sig.

Cases. same\_records\_different\_gate Cases.lean 148

Hold budskaberne på hvert punkt og skift kun ledningerne. En anden person kan blive den, som hver rute skal passere igennem.

Calendar.unique\_time Calendar.lean 19

Efter én død kan to forskellige datoer ikke begge være den første dag tilbage til livet.

Calendar.interval Calendar.lean 22

For at fastslå, om der er sket en første tilbagevenden på en given dag, skal man udelukke liv i den mellemliggende periode og bekræfte liv den dag. Sammen er disse også tilstrækkelige.

Calendar.third\_iff Calendar.lean 34

Tæl dødens dag som dag 1. En første tilbagevenden på dag tre betyder nøjagtigt, at personen stadig er død på dag to og stadig er i live på dag tre.

Calendar.date Calendar.lean 48

Hvis personen er død hver tidligere dag i intervallet, og der er et nyt svar, der kræver, at personen er verificeret ved fristen, kan vi identificere den første dag tilbage til livet.

Calendar.inclusive Calendar.lean 56

Kombiner død, fortsat livsløshed på dag to, et nyt svar på dag tre og reglen om et personligt svar i ét netværk. Vi får en første retur på dag tre og en tid af livet efter døden.

## 66

**Hvor præcist kan et nyt svar sætte en dag fast?**

Hold svarene fast og ændr kun livets kalender. Find de poster, der skal stå "levende" og de, der kan forblive tomme.

Calendar.dies Calendar.lean 73

Uanset hvilken tilbagevenden vi vælger for denne kalender, er dag 1 defineret som død.

Calendar.when Calendar.lean 76

På en kalender, hvor livet genoptages og fortsætter fra en given dag, er det virkelig den første dag tilbage til livet.

Calendar.test\_at Calendar.lean 84

Hvis personen vender tilbage ved afsendelsestidspunktet og sender ved modtagelsestidspunktet, kan død, personlig tale og overførsel alle opfylde betingelserne i denne type eksperiment.

Calendar.any\_time Calendar.lean 91

Hold det nye svar og alle sende data fast. Den første genoplivning kan finde sted hver dag efter dag 1 indtil og med dagen for svaret.

Calendar.fixed\_data Calendar.lean 98

Det samme svar på dag tre passer til både en returnering på dag to og en første returnering på dag tre.

Calendar.actual\_third Calendar.lean 106

Et konkret eksempel er død på dag et, intet liv på dag to, et nyt svar på dag tre og en første tilbagevenden samme dag. Disse forhold kan holde sammen.

Coverage.sound Coverage.lean 26

"Et menneske kan kun tale, mens det lever" kræver, at hvert øjebliks personlige tale tælles blandt livets øjeblikke.

Coverage.range Coverage.lean 31

I betragtning af de tidspunkter, man ved, at vi lever i, og det omfang, vi kan leve i, ligger de tilladte kalendere lige mellem disse grænser og omfatter hver dag med personlig tale.

Coverage.extremes Coverage.lean 38

Når betingelserne har en løsning, giver både de mindste og de største mulige sæt af levende dage gyldige kalendere.

Coverage.complete Coverage.lean 47

Uanset hvor mange datoer vi nævner, skal vi kun kontrollere de to ekstreme kalendere for at kontrollere, om de krævede stater holder fast i alle tilladte kalendere.

## 67

**Hvor langt kan vi udvide registret over aktivitet?**

Sammenlign at spørge om hvert interval med at spørge mange gange eller endog uendeligt mange gange.

Coverage.forced Coverage.lean 57

Uden andre love om livet er en dag garanteret at være en dag i livet, præcis når den eksisterende optegnelse eller bekræftede personlige tale kræver det.

Coverage.excluded Coverage.lean 61

Når de to betingelser passer sammen, skal personen være død på en given dag, præcis når det tilladte livslængde udelukker det.

Coverage.after\_iff Coverage.lean 65

For at garantere liv mindst én gang efter en given dag, må en optegnelse eller personlig tale tvinge mindst en senere dag til at være en dag med liv.

Coverage.finite\_limit Coverage.lean 74

Hvis uafhængige garantier og personlige beskeder stopper ved en endelig dato, kan vi altid tilføje en senere dag uden liv. Det er stadig ikke bevist, at man kan leve evigt.

Sequence.earlier Sequence.lean 15

Når de tidligere optegnelser fra to retssager er i overensstemmelse, kan vi flytte afskæringen tidligere og den senere forskel i svar forbliver.

Sequence.forever Sequence.lean 21

Døden, den fortsatte livsløshed den næste dag, en nødvendig personlig rolle og oprigtigt nye svar hver dag fra dag tre og fremefter er tilstrækkelige til at etablere et fortsat liv dag for dag fra dag tre.

Sequence.past Sequence.lean 46

Et system, der kun sender et signal på et givet tidspunkt i hver prøve, kan udelukkende fungere på information, der allerede er tilgængelig på hvert øjeblik.

Sequence.laws Sequence.lean 53

Hvis alle prøvninger har forskellige signaltider, opfylder denne enkeltsignalordning netbetingelserne.

Sequence.base Sequence.lean 67

Selv med ét signal pr. forsøg kan vi have en fælles kilde og en uundgåelig post, der videregiver alle informationerne.

## 68

**En løbende strøm af svar og et løbende liv**

Hvis man tester hver dag fra dag tre, er det den stærkeste garanti for, at det er tidligt. For at identificere personen, har vi stadig brug for to overlappende tilladelser.

Sequence.voice Sequence.lean 74

Disse prøver opfylder reglen om personlig tale, hvis og kun hvis hver taler er i live på hvert øjeblik, hvor den pågældende person kan tale.

Sequence.ask Sequence.lean 84

Sammenlign en prøve med et tidligere signal med en med et senere signal. Vi kan opdage en ny forskel, når det tidligere signal går ud.

Sequence.repeated Sequence.lean 100

Ordne prøverne således, at der fra dag tre kan gives et signal hver dag. Vi kan så dag for dag teste for nye svar.

Sequence.achieved Sequence.lean 106

Vi giver et konkret eksempel, hvor alle netværksbetingelserne er opfyldt med død på dag et, intet liv på dag to og en test for nye svar hver dag fra dag tre.

Sequence.intermittence Sequence.lean 120

Selv uendeligt mange gyldige nye svar på dag tre, fem, syv og så videre giver plads til en dag uden liv i mellem.

Identification.utterance Identification.lean 20

Når forsøgene kun er forskellig med ét interval, og identiske tidligere optegnelser giver plads til forskellige nye svar, sender den uundgåelige post faktisk noget i det interval i mindst ét forsøg.

Identification. earlier\_source Identification.lean 38

I dette deterministiske netværk er det at kontrollere, at tidligere poster stemmer overens i hele netværket, det samme som at kontrollere kun de tidligere poster ved den fælles kilde.

Identification.listed Identification.lean 46

Hvis kun personer, der er opført på listen, kan sende meddelelser, skal den person, der er på det uundgåelige poststed i intervallet mellem det nye svar, være på listen.

Identification.identify Identification.lean 54

To intervaller giver nye svar. Hvis den samme person har den samme stilling hele tiden, og kun én kandidat er på begge lister, kan vi identificere den person.

## 69

**Hvordan kan to prøver identificere B?**

Efter det generelle argument for identifikation af en person kontrolleres tre faste kandidater én for én. En liste fortæller os, hvem der er berettiget. Vi skal stadig finde ud af, hvem der handlede.

Identification.named\_date Identification.lean 63

Brug netværket og de to svar til at identificere den fælles post og den person, der har den. Tilsæt bekræftet død, ingen liv på dag to og den personlige tale regel for at etablere en første tilbagevenden på dag tre.

Identification. named\_series Identification.lean 81

Det er også nødvendigt at foretage en test for nye svar i hvert interval fra dag tre. Derefter følger viderelivet for den samme person, der er identificeret på de to lister.

Lists.overlap Lists.lean 38

Kun B kan være på listen over berettigede personer i begge intervaller.

Lists.not\_single Lists.lean 41

Hver liste har to forskellige berettigede personer. Ingen af disse lister alene identificerer en enkelt kandidat.

Lists.past Lists.lean 46

I tre-personers eksperimentet bruger man aldrig information, der kun kommer senere.

Lists.laws Lists.lean 56

Dette ledningsdiagram for tre personer opfylder alle betingelser for transmission.

Lists.pin Lists.lean 69

I denne anordning, når en menneskelig post sender et signal, identificerer ledningen Bs post og den tid, der er tildelt den pågældende prøve.

Lists.access Lists.lean 79

Hver personlig output fra enheden opfylder kravene til støtteberettigelse på det tidspunkt, hvor den opstår.

Lists.personal Lists.lean 84

Med B i spidsen, sker alt, mens den ansvarlige person er i live.

Lists.before Lists.lean 89

I eksemplet var B i live tidligere, død på dag et og stadig død på dag to.

## 70

**At skifte til at være et modeksempel til den tidligere definition af tid**

Tjek først eksemplet med tre personer, og sammenlign derefter livskalenderen med den foregående bog. Sammenligningen indfører de tidligere fortolkninger separat.

Lists.repeated Lists.lean 92

I hvert interval fra dag tre og fremad kan vi finde to retssager med identiske historier indtil det tidspunkt og forskellige svar bagefter.

Lists.realized Lists.lean 110

I vores eksempel finder vi en unik, første uundgåelig post og identificerer B som dens indehaver. Vi fastslår, at B først vender tilbage til livet på dag tre og forbliver i live på dag fire.

Lists.continued Lists.lean 116

Det samme eksperiment med tre personer opfylder også betingelserne for at fortsætte testen hver dag. Dette er et bevis på at livet er fortsat fra den tredje dag og frem.

Lists.relay Lists.lean 124

Lad A og C skifte. En levende, autoriseret person sender stadig hver besked, mens B kan forblive død hele tiden.

Comparison.exact17 Comparison.lean 28

I henhold til den fortolkning, der blev vedtaget i den foregående bog, svarer punkt 17 til en første genoplivning i overensstemmelse med menneskets natur på dag tre.

Comparison.transport17 Comparison.lean 36

Når vi har fundet en sammenhæng mellem personen og dødsdagen, så antyder punkt 17 i den tidligere bog og den første tilbagevenden på dag tre i den nye kalender hinanden.

Comparison.pattern17 Comparison.lean 41

Den foregående bog kræver allerede, at livet fortsætter. Når punkt 17 er gyldig, er det status for hver dag efter døden.

Comparison.projection Comparison.lean 56

Sammenlign bare livets kalender med dødens dag. En kalender, der passer til punkt 17, kan også passe til et eksempel fra den foregående bog, hvor alle 31 punkter passer. Dette resultat vedrører kun denne kolonne.

Comparison.instantiates Comparison.lean 68

Eksemplet med fortsat levetid fra dag tre matcher tidskolonnen i en model i den foregående bog, der opfylder alle 31 elementer.

## 71

**Sammenligning med punkt 17 i det foregående bind**

Tjek kun livskalenderen fra dødens dag. Vi skal stadig levere de øvrige betingelser i den foregående bog separat.

Comparison.never Comparison.lean 73

Kalenderen uden tilbagevenden til livet kan ikke passe til punkt 17 i den tidligere bog.

Comparison.old\_independent Comparison.lean 77

Den samme optagede besked og person kan passe til to kalendere. Den ene svarer til tidskolonnen i det fulde tidligere eksempel. Den anden fejler endda punkt 17.

Comparison. fresh\_independent Comparison.lean 87

Selv når der er et nyt svar og en virkelig genkomst til livet efter døden, kan den første dato variere. En kalender opfylder de tidligere tidskrav, mens en anden ikke gør det.

Comparison.alternative Comparison.lean 102

Når vi har fundet person og tid, bekræft, at der ikke er liv på dag to og et nyt personligt svar på dag tre. Punkt 17 følger derefter under den tidligere læsning.

Comparison.nonvacuous Comparison.lean 111

Et gyldigt datasæt opfylder virkelig disse ekstra krav sammen. Konklusionen gælder uden nogen modsigelse mellem betingelserne.

Comparison.complete\_time Comparison.lean 121

Med nye svar hver dag og de øvrige krav på plads, kan kalenderen passe til en komplet tidligere model. Det tidligere eksempel er stadig relevant for de andre kolonner.

Comparison.gaps\_matter Comparison.lean 132

Selv med en første besvarelse på dag tre, er kalenderen med huller mellem de skiftende besvarelsesdage ikke i overensstemmelse med det tidligere krav om kontinuitet. Det kan ikke passe til den fulde læsning af punkt 17.

Comparison.read\_day Comparison.lean 143

Vælg en hvilken som helst startdato og person. Med en ægte match mellem kalenderne, kan vi kontrollere påstanden om den første retur over dem.

## 72

**Tilbage til antagelsen om, at noget eksisterer**

I ethvert ikke-tomt domæne kan vi udfylde to modsatte livskalendere, hvis de andre matematiske betingelser lader kalenderen fri.

Comparison.named\_route Comparison.lean 150

Vi lader det stå åbent, hvilken rolle der er afgørende. Det fremgår af netværket, de to kvalifikationslister og den nye besvarelse, hvem der tager opgaven på sig, og at den første inddrivelse sker på den tredje dag. At identificere denne person med den person i det foregående bind kræver et andet argument.

Comparison.three\_people Comparison.lean 161

Eksemplet med tre personer giver en kalender, der er i overensstemmelse med punkt 17 i det foregående bind. Datoerne stemmer overens. Vi har endnu ikke fastslået, at personen i eksperimentet er den historiske Jesus.

Comparison.no\_name\_rescues Comparison.lean 171

I et eksempel hvor ingen lever igen efter døden, kan selv et frit valg af navne og datoer ikke give os en match for punkt 17.

Comparison.necessary\_part Comparison.lean 186

Hvis en persons liv og dødskalender passer til en komplet model fra det foregående bind, passer den også til punkt 17 i denne model.

Comparison.arbitrary\_name Comparison.lean 197

Vælg en hvilken som helst kandidat. Vi kan få to kalendere til at stemme med hinanden. Derefter matcher den ene tidskolonne den fulde tidligere eksempel, og den anden fejler punkt 17 for alle.

Comparison.free\_background Comparison.lean 216

Enhver ekstra baggrund med et ikke-tomt eksempel, der lader livets kalender fri, tillader stadig disse to modsatte afslutninger.

Comparison. from\_bare\_existence Comparison.lean 224

Et ikke-tomt domæne alene garanterer ikke, at nogen dør og vender tilbage, som punkt 17 kræver, og det udelukker heller ikke en kalender, der passer til det fulde tidligere eksempel.

Sider · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Eksistensens indre struktur](book-3-1.md#1)

[Læsevejledning](README.md) · [Læs sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Spørgsmål om Bibelen (265)](questions.md) · [Hvad vi antager (144)](premises.md) · [Hvad vi kan konkludere (49)](claims.md)
