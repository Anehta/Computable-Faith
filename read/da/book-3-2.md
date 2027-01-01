# Credo · 3 · Eksistensens indre struktur · 41–80

[Læsevejledning](README.md) · [Læs sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Spørgsmål om Bibelen (265)](questions.md) · [Hvad vi antager (144)](premises.md) · [Hvad vi kan konkludere (49)](claims.md)

Dansk · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Sprogindeks](../../LANGUAGES.md)

> Denne tekst blev oversat af computer og kan indeholde fejl. Sammenlign denne oversættelse med originalen, før du underviser ud fra den. Den engelske tekst vises, hvor en oversættelse mangler.

Denne læseudgave følger de oprindelige sidenumre. Kontroller den oprindelige for diagrammer, formler og eksperimenter.

Sider · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Hvor lille kan en enkelt maskine være?**

Spørgsmålet er nu strengere end i eksemplet med uret. Begge futures skal bruge en maskine med de samme trin, lys og tabel af stater. Kun udgangspunktet kan være forskelligt.

Kald stien med permanent lys efter k mørke slots A. Efter samme afbrydelse forbliver B også tændt i m slots, men bliver mørk senere. Både k og m er positive. Tæl de forskellige stater de to stier besøger sammen.

Her har vi to nej svar efterfulgt af to ja svar. A skal have mindst fire stater. B har brug for fire flere pladser, som den ikke kan dele med A. Farver, der matcher, viser kun, at dagens aflæsninger stemmer overens.

**Hvorfor kan de dele så få pladser?**

A har k plus 2 forskellige tilstande fra slot 0 til den første lysretur. B har brug for k plus m mere fra slot 0 gennem slotten før det sidste observerede lys. Selv starttilstanden kan ikke gentages tidligere. Ellers ville den mørke plads efter starten falde ind i den lysede strækning.

De to sæt kan heller ikke overlappe hinanden. Forskellige mørke huller er forskellige afstande fra det første lys. Det første lys bliver fulgt af mørke, mens det permanente lys aldrig bliver det. Hvis de to veje mødtes på samme tid, ville deres fremtid være ens for evigt, og B kunne aldrig gå i mørket igen.

Tilsæt de to sæt af slots, vi ikke kan genbruge. Dette giver den mindste antal tilstande for en maskine til at rumme begge stier.

<code dir="ltr">Nedre grænse = (k + 2) + (k + m) = 2k + m + 2</code>

Når både k og m er 2, får vi 8. Det tidligere resultat på 4 var for en enkelt vej. Her tæller vi begge stier i et system med to mulige udgangspunkter.

## 42

**Prøv en lige linje med otte celler**

Er otte stater nok? Ordne dem i en linje fra venstre til højre. Flyt dig et sted til højre, når det er muligt, og bliv i den yderste ende, når du når den.

A starter ved 4 og B ved 0. Aflæsningen under hver af de enkelte huller er fast. A når først til enden. B vil krydse endnu en del af mørket.

| Dag | Nul | Én | To | Tre | Fire | Fem |
| --- | --- | --- | --- | --- | --- | --- |
| A's position | 4 | 5 | 6 | 7 | 7 | 7 |
| B-positionen | 0 | 1 | 2 | 3 | 4 | 5 |
| Lys for A | På | Afslut | Afslut | På | På | På |
| Lys for B | På | Afslut | Afslut | På | På | Afslut |

**Hvor de to peger skiller sig**

A bliver i slutningen fra dag tre. På dag fire når B A's startpunkt, stadig tændt. Et skridt senere når B A's første mørke slot. B vil også til sidst stoppe ved et lysende sted, men den ene mørke dag modbeviser allerede, at det aldrig bliver mørkt igen fra dag tre.

Efter to nej-svar og to ja-svar, kan svaret forblive ja for evigt? For at to udgangspunkter på én maskine kan være uenige, er syv stater for få, og otte er lige nok.

<code dir="ltr">Begræns de to veje til 7 stater, og uenighed er umulig. Lad os sige 8 og vi kan skrive en komplet tabel.</code>

## 43

**Den grænseforsøg, vi havde fejl i**

Hvad hvis vi sætter antallet af observerede lysdage til nul? Vi må gøre mere end at ændre formlen. Det er her, vores første lige linje fejler.

I det sidste design når B As udgangspunkt på den sidste observerede lysdag. Men hvis vi stopper med at observere på dag to, har vi ikke set noget lys efter afbrydelsen. Hvis man tog B til A's tændte startpunkt den dag, ville det give en forkert aflæsning for det sidste mørke slot.

**Tilsæt to tilstande**

En stilstand går gennem fire tilstande, et lys, to mørke huller og et permanent lys. Giv B en separat tændt start og en mørk ventestation. B kommer ind på dag 1 og kan blive der på dag 2. Lad B være der for evigt, og lyset vender aldrig tilbage. I en anden version går B ind i A's første mørke slot på dag to og kommer sig en dag senere end A.

| Sidste bemærkning | Læselæsninger set efter genoprettelse | Minimumsbeløb, der tillader to fortsættelser |
| --- | --- | --- |
| Anden dag | 0 | 6 stater |
| Dag tre | 1 | 7 stater |
| Dag fire | 2 | 8 stater |

Indtil der er konstateret en genopretning, kan B ikke dele sine to første positioner med det minimumssæt, som A har brug for. To ekstra stillinger er nok.

<code dir="ltr">Når m = 0, den nederste grænse er k + 4. Anvend kun 2k + m + 2 når m er større end 0.</code>

Med k lig med 2 giver selv den forkerte formel 6. Prøv en tre-dages afbrydelse, og den gamle formel giver 8 mens den nye konstruktion kun har brug for 7. Et korrekt svar på et eksempel kræver stadig bevis.

## 44

**Hvad kan vi rekonstruere ud fra en komplet dagbog?**

Forestil dig, at vi har optegnelsen fra den første dag og videre, og den strækker sig uendeligt langt ud i fremtiden. Kunne vi nu identificere den fuldstændige tilstand bag hver dag?

For hver dag skal du skære den dag og hele den efterfølgende post ud. Hvis to af disse strækninger stemmer overens fra start til slut, kan ingen test baseret på fremtidige aflæsninger af dette lys skelne mellem de to øjeblikke. Tælle dem som én observerbar tilstand.

Læs den samme kalender fra forskellige positioner. De første fire forskellige fortsættelser er forskellige fra hinanden. Derefter ser vi kun det samme uforstyrrede lys.

**Byg en maskine ud fra dagbogen**

Lad hvert forskelligt efterfølgende forløb være en tilstand. Begynd med hele dagbogen. Aflæs lyset i første felt og fjern det første felt for hvert skridt frem. Den maskine, vi på den måde bygger, giver dag for dag de oprindelige aflæsninger. Alle tilstande kan nås, og forskellige tilstande vil før eller siden give forskellige aflæsninger.

Fjern utilgængelige tilstande fra begge maskiner og kombiner tilstande, vi aldrig kan skelne fra hinanden. Den samme fuldstændige optegnelse giver så en unik matchning af alle deres tilstande.

<code dir="ltr">Identiske fulde kalender ⇔ De to reducerede maskiner adskiller sig kun ved en omnavngivelse</code>

Der kan stadig være skjulte interne forskelle. Den mindste maskine med lyset tændt fra dag tre har præcis fire tilstande. Heletalsklokken giver den samme kalender med uendeligt mange tilstande.

## 45

**Identificering af den anden person fra en endelig post**

Sammenlæg de to argumenter. Vi har tre kandidater. Uafhængige oplysninger har allerede identificeret den første. Kan en række optegnelser kun efterlade én vej, der matcher de to andre?

**Prøv et eksempel.**

Lad os antage at hver person besøger højst fire hele stater. Den anden rolle kræver lys på slot nul, to mørke slots i træk og permanent lys efter det. Vi har kun de begrænsede målinger.

| Kandidat | Nul | Én | To | Tre | Fire | Fem |
| --- | --- | --- | --- | --- | --- | --- |
| B | På | Afslut | Afslut | På | På | På |
| C | På | På | På | På | På | På |

B starter ved nul på en firestøjs-tæller. C starter i højre hjørne. B's rekord opfylder tærsklen på side 37. Prøverne og den øvre grænse antyder allerede, at B vil forblive tændt, så vi behøver ikke at antage det på forhånd. C fejler på første dag. B er derfor den eneste kandidat til den anden stilling.

Lad os antage, at grænsen for hver vej er under summen af de mørke dage og de lyse dage, vi har set siden. Præcis én person, der passerer den endelige test, svarer til en unik fuld match af roller og kalendere.

<code dir="ltr">Den første person er kendt, og den anden er unikt identificeret ⇒ Den tredje er også bestemt</code>

**Hold en separat spørgsmål i tankerne**

Hvis vi allerede ved, præcis én person passer hele kalenderen, kan vi bruge den bundne på to stier sammen for at spørge, om en endelig post identificerer den person. Vi kan ikke bruge det argument til at fastslå, at nogen passer. Eksemplet ovenfor virker uden at antage, at nogen passer.

Dette trin identificerer en kandidat, der opfylder de specificerede betingelser. Vi har stadig brug for grunde til at denne kalender beskriver Kristus og beviser for en bundet på stater i den faktiske historie.

## 46

**Sammenligning med punkt 8 i det foregående bind**

Først nu åbner vi den tidligere kode. Tallene stammer fra de undersøgelseskrav, der er udmærket i dette projekt. Her sammenligner vi kun tre-personers struktur i punkt 8. Den fulde trosbekendelse ville kræve meget mere.

Det foregående bind begynder med et punkt, en refleksion der bringer dig tilbage til hvor du startede, når du har anvendt det to gange, og en operation på par. Alle medlemmer skal kunne nås fra udgangspunktet af disse operationer. Her har vi afledt en tabel uafhængigt af hinanden ved at kræve, at rækkefølgen ikke gør nogen forskel, og at omdøbelsen fungerer konsekvent.

**Hvor langt kan vi matche de to udgangspunkter?**

Reglerne for at generere strukturen i det foregående bind indebærer, at dens parring operation opfylder vores krav her. Omvendt, i betragtning af tabellen i dette bind, vælg to forskellige medlemmer som udgangspunkt og dens afspejling. Vi kan så fuldføre denne del af den tidligere struktur. Vi har stadig et valg af udgangspunkt.

| Hvad er punkt 8? | Hvad kan det nye bevis gøre |
| --- | --- |
| Faderen, Jesus og Helligånden er forskellige og udtømmer sammen de tre | Vi kan tage de tre som en gruppe. Når vi har navngivet to personer i tabellen, er den resterende fast. |
| Tre personer deler én essens | En fælles optegnelse af udseende alene kan ikke forklare essensen. Vi skal endnu udlede dette trin. |
| Nødvendigheden og perfektionen af denne essens | Disse bruger også de tidligere læsninger af nødvendighed og perfektion. Den nye operation alene lader dem åbne. |

Selv hvis vi matcher A med faderen, kan B og C bytte plads, mens hele bordet bevares. At fortolke resultatet af en parring som en persons oprindelse tilføjer en betydning, der ikke er til stede i tabellen.

## 47

**Hvilken kolonne sammenligner vi for punkt 17?**

"Herren opstod på den tredje dag" er en bekendelse med et emne, en begivenhed og en tid. For at kunne sammenligne nøjagtigt, kan man blot tage én kolonne fra den gamle model, hvor der står om den samme person levede i overensstemmelse med sin menneskelige natur.

**Hvad krævede den tidligere model allerede?**

I den tidligere beretning er personen død på dødsdagen. Hvis personen er i live på en senere dag, er han også i live den næste dag. Gør det igen og igen for at nå hver dag. Denne regel om kontinuitet var allerede i den tidligere model.

I den læsning placerer punkt 17 den første retur to slots efter dødsdagen. Bogen II kontrollerede, at aflæsningerne fra dødsdagen er... nej, nej, ja, ja...

| Tid i det nye projekt | Samstemmende stilling i det tidligere projekt | Læsning til sammenligning |
| --- | --- | --- |
| Slot 0 | Indledende optegnelse før dødsdagen | Det nye projekt kræver også et indledende ja |
| Slots 1 og 2 | Dødsdag og den næste dag | Nej, nej |
| Fra slot tre og frem | To dage efter dødsdagen og derefter | Altid ja |

Giv et ja til slot nul. Hvis man matcher en kalender, der svarer til punkt 17 i denne bog, svarer det til dette bogs fulde mønster af to dage med nej efterfulgt af ja for evigt.

<code dir="ltr">Denne bog har et kalendermønster ⇔ Et indledende ja og en dag for dag-match til en kalender, der opfylder det tidligere punkt</code>

Den tidligere model har også et eksempel, hvor alle 31 punkter gælder. Dens tilsvarende kolonne matcher også slot for slot. Sammenligningen omfatter kun én kolonne og giver os ingen udledning af de øvrige tredive poster fra denne kolonne.

## 48

**Fiksning af antallet af personer, deres identitet og kalenderen**

Hvad hvis vi sætter så meget af den tidligere struktur sammen som vi kan? Ville det til sidst tvinge en konklusion? Giv denne fremgangsmåde en rimelig chance ved at give den mange gunstige betingelser.

Tag en hvilken som helst gruppe, der opfylder parringskravene. Angiv to forskellige medlemmer A og B. Vi har nu tre personer. Match A med den første person i den gamle model. Alle følger den samme omvendte regel for tid og den samme test for livet. Fix alle 's aflæsninger gennem dag to.

**Lad kun én skjult forskel**

Ændre kun B's indledende switch mellem de to tilfælde. Forskellen i denne omskiftning vises først i optegnelsen på dag tre.

I tilfælde af, at Bs senere aflæsninger kan være sande, er der en model, der opfylder alle 31 tidligere poster med en unik match på den første identitet og kalenderkolonnen. Hvis man ændrer starttilstanden, kommer ingen tilbage til livet. Uanset hvad vi omdøber folkene, er der ingen kalender, der passer til punkt 17.

Selv med samme tre-personers operation, en fælles identitet, en fast regel og test, og de samme observationer indtil nu, er der flere end et resultat på dag tre, der er muligt.

<code dir="ltr">En side matcher en tidligere model. På den anden side kan ingen valg af navne fuldføre kampen.</code>

Disse eksempler bestrider kun påstanden om, at de anførte premisser tvinger konklusionen til at ske. Hvis uafhængige beviser identificerer den oprindelige forskel eller udelukker en fortsættelse, må vi igen ræsonnere med det bevis inkluderet.

## 49

**Er det en udelukkelse af Kristus?**

Hvis et argument ikke kan bevise at noget skete, kan det samme argument ikke fortælle os at det aldrig skete.

**Tilbage til det svageste udgangspunkt**

Alt vi indrømmer i starten er, at noget eksisterer. En verden med kun et point kvalificerer sig. Selv hvis vi tilføjer et dagligt trin, er den eneste mulige fuldkomne tilstand den samme hver dag. Med en fast test, kan denne verden ikke engang give os levende først og døde senere.

Lad verdener med mange objekter og tid, og vi har de to fortsættelser på side 48 igen. Begge har objekter og opfylder også mange stærkere betingelser. Disse modeksempler viser at eksistensen af noget alene ikke kan afgøre denne søjle i den historiske kalender.

**Hvilke konklusioner har vi udelukket?**

| Trin, der mislykkedes | Hvorfor det mislykkedes |
| --- | --- |
| Der er noget, der eksisterer, så der er en bestemt Herre | Vi mangler en tydelig grund til at identificere en bestemt person fra en genstand. |
| De deler de samme nødvendige egenskaber, så der er kun en | Mange kan dele den samme optegnelse. |
| Der er tre, så vi har identificeret Faderen, Sønnen og Helligånden | Vi har hverken tolket operationen som værende af væsen eller udelukket en udveksling af identiteter. |
| Levende i flere dage, så levende for evigt fra nu af | Vi mangler en uafhængig grund til at udelukke en anden afbrydelse senere. |

Matematikken kan tage yderligere beviser i betragtning. Når beviserne vedrører, hvad nogen sagde, hvem de så, eller om optegnelser er uafhængige, skal vi sige, hvordan vi fik dem og kontrollerede dem. Vi lader disse sager stå åbne indtil da.

## 50

**Hvor langt har de tre bøger ført os?**

Den mest nyttige ændring her var at lave tre separate spørgsmål, vi kan teste. Er der noget muligt? Må det gælde i alle tilfælde? Har vi identificeret en bestemt person?

| Fase | Hvad vi kontrollerede | Hvordan man læser tælleren |
| --- | --- | --- |
| Den første bog | Del vand, vidnesbyrd, argumenter fra Skriften og en fælles læsning. De 31 udvalgte konklusioner kan sammenholdes i en tidligere model. | 1 421 navngivne resultater, der allerede omfatter de 265 argumenter fra Skriften. |
| Bogen II | Start igen med et ikke-tomt domæne. Hvad kan vi fastslå uden navne? Hvordan tilføjer vi tid og identitet separat? | 317 resultater i det uafhængige projekt og 20 sammenligninger mellem bøger. |
| Bogen III | Gentag objekter fra alle matematiske operationer. Undersøg hvem der kan have alle egenskaberne, hvad der kræver tre personer, begrænsede observationer og hvordan man matcher identiteter. | 314 resultater i det uafhængige projekt og 26 sammenligninger mellem bøger. |

**Hvorfor modstå at lægge alle tallene sammen som et mål for succes?**

Nogle beviser kontrollerer modsatte retninger af samme påstand. Nogle giver modeksempler. Andre tjekker bare en beregning af datoer. Gentagelse af et tidligere teorem i en ny sammenligning giver os ingen anden del af uafhængige historiske beviser.

Hvis vi spørger om en komplet doktrin, der er afledt af eksistensen af mindst én ting uden at antage nogen kristen doktrin, forbliver både det nye tal og det kumulative tal nul.

<code dir="ltr">Bogen III indeholder en beskrivelse af 340 resultater. Fuldstændige doktriner, der udledes af eksistensen af noget alene · 0.</code>

For at kontrollere en bestemt ændring skal du åbne forskningsforløbsfilen i rodmappen. Talene på side 6 og derpå følger denne optegnelse. I punkt 18 og 19 gives der et konkret eksempel på en fejl og dens reparation.

## 51

**Hvad tjekkede Lean 4?**

For at forhindre, at gamle filer kan understøtte et nyt argument, kompilerede vi først bind tre alene i en tom mappe. Først derefter byggede vi et separat miljø for de to første bind og kompilerede filen, der sammenligner dem.

**Tre kontroller med forskellige opgaver**

- Repeter beviserne. Lean 4.14.0-kernen genspillede 616 sikre erklæringer i det selvstændige projekt og 32 i sammenligningen på tværs af bøger. Ingen af delene tilføjede et logisk aksiom. Deklarationerne indeholder definitioner og støttende resultater, så der er flere af dem end håndskrevne teoremer.

- Test, om der er opdaget fejl. Vi leverede 18 bevidst forkerte domme, herunder en dato, der blev flyttet med en slot. Alle blev afvist. Deres korrigerede versioner blev alle godkendt.

- Beregn eksempler uafhængigt. Et andet program listede de små borde en efter en. Det fulgte staterne til den første gentagelse, før det besluttede senere aflæsninger, og det kontrollerede også 900 konstruktioner af forskellige længder.

| Hvad vi har opført | Omfanget af dækning | Antal |
| --- | --- | --- |
| Ikke tomme sæt af mulige situationer | En til fire objekter, med nogen i hver scene | 32,902 |
| Tabeller, hvor udskiftning af input bevarer resultatet | En til fire objekter, der først er opført og derefter testet for omdøben | 1,049,314 |
| Kombinationer af trin, udgangspunkter og aflæsninger | En til fem stater, med 3 413 regler for at tage et skridt | 517,066 |

Vi har ikke tilføjet nogen logiske aksiomer og er stadig afhængige af Lean's logiske fundament. Checklisten viser standard afhængigheder såsom propositional extensionality, klassisk valg og kvotienttyper. Vi må selv afgøre, hvilken kalender der passer til den virkelige historie.

I trykt form er der ved fodsiden på hver side en liste over relaterede satser. I den elektroniske bog skal du vælge et navn til forklaringen. Offline-læseren giver også de oprindelige betingelser, beviser og linjer i kildedokumentet.

## 52

**Hvilket spørgsmål bør vi nu undersøge?**

Hvis dette virkelig skete, hvilken observation ville være anderledes end den, vi ville se, hvis det aldrig skete? Det spørgsmål bringer os tættere på det sidste skridt end at tilføje flere ideelle egenskaber til vores antagelser.

**Vi kan løse tre huller med beviser.**

Hvem er personen? Når vi kender den første, kan de to andre stadig bytte plads. Hvilken oplysning ville blive falsk hvis de gjorde det? Alt, der forbliver det samme, kan ikke identificere den anden person. Næste gang kan vi starte med en tabel med uafhængigt kontrollerbare spor til identitet.

Hvad gør en person til den samme person? Der kan komme to identiske svar fra én person eller fra en, der svarer for dem. Separeret krop, hukommelse, identitet og vidnesbyrd for at se, hvilken slags kontinuitet vi har vist. Den foregående bog gav et modeksempel, der involverede en erstatning.

Hvorfor skulle livet aldrig blive afbrudt igen? Denne bog giver en tilstrækkelig stærk grænse for antallet af stater. Hvis vi ikke har grund til at tro, at virkeligheden opfylder det, så se efter en anden lov, der udelukker yderligere afbrydelse. Tjek så om den lov blot gentager "aldrig mere dør".

**Hold samme standard næste gang**

Skriv først ned, hvor hver ny betingelse kommer fra. Konstruér derefter to situationer, der ligner hinanden så meget som muligt. Kan du beholde betingelsen og alligevel vende konklusionen om, så gem dette modeksempel. Hvis modeksemplet er udelukket, skal du stadig sikre dig, at der er situationer tilbage.

At tage troen alvorligt begynder med at tage dette skridt rigtigt. Hvad følger af vores premisser? Hvor skal vi stole på et vidne? Hvad er uvist?

<code dir="ltr">Denne runde slutter med betingelser om struktur og beviser. Identificeringen af den faktiske person kræver stadig uafhængige grunde.</code>

Et indekst på almindeligt sprog begynder på næste side. Hvis du kom for at diskutere, kan du lukke bogen her.

## 53

**Hvad fortæller hvert bevis os?**

Hvert sætning har en en-sætning forklaring på kinesisk. For at tjekke en, se her under emnet. Når man vælger det engelske navn nederst på siden, kommer man også direkte til forklaringen.

- [At lade alt være uændret og at genstarte alt · 54](book-3-2.md#54)

- [Sådan læses en operation tabellen · 55](book-3-2.md#55)

- [At rekonstruere verden sammen med hver eneste handling · 56](book-3-2.md#56)

- [Kan en relation pege i én retning? · 57](book-3-2.md#57)

- [Omdøbe alene og vilkårlige omdannelser · 58](book-3-2.md#58)

- [At have alle de egenskaber, der ikke kan undgås · 59](book-3-2.md#59)

- [En endelig liste og en uendelig tærskel · 60](book-3-2.md#60)

- [At se den samme farve og genkende den samme person · 61](book-3-2.md#61)

- [Betingelsen for aldrig at være fraværende · 62](book-3-2.md#62)

- [Omkostningerne ved testning af en fælles afhængighed · 63](book-3-2.md#63)

- [Hvorfor antyder to indgange en tredje person? · 64](book-3-2.md#64)

- [Arbejdet baglæns fra tre personer til en operation · 65](book-3-2.md#65)

- [Hvad hvis vi kan returnere en liste? · 66](book-3-2.md#66)

- [Kan vi give de tre personers navne? · 67](book-3-2.md#67)

- [At tage sig af os selv og tage sig af alle · 68](book-3-2.md#68)

- [Antal personer, der udsteder invitationer · 69](book-3-2.md#69)

- [Kombination af alle svar · 70](book-3-2.md#70)

- [Søger efter én person i svarene · 71](book-3-2.md#71)

- [Transkription og intern nummerering · 72](book-3-2.md#72)

- [Optagelse af hver handling · 73](book-3-2.md#73)

- [Antal dage med fast tempo · 74](book-3-2.md#74)

- [Forud i tiden, et skridt ad gangen · 75](book-3-2.md#75)

- [De dukker op igen og forsvinder igen · 76](book-3-2.md#76)

- [Tilstanden på den sidste dag af afbrydelsen · 77](book-3-2.md#77)

- [Tæller komplette tilstande · 78](book-3-2.md#78)

- [Hvad kan et begrænset udpluk fortælle os om fremtiden? · 79](book-3-2.md#79)

- [En roterende urskive og en tæller, der stopper · 80](book-3-2.md#80)

- [Udelukkelse af umulige prøver · 81](book-3-3.md#81)

- [Et heltal ur, vi kan køre baglæns · 82](book-3-3.md#82)

- [Skjulte oplysninger i starten · 83](book-3-3.md#83)

- [En nedre grænse på de to veje kombineret · 84](book-3-3.md#84)

- [Kan den samme maskine rumme to futures? · 85](book-3-3.md#85)

- [Når vi endnu ikke har set en eneste genopretning · 86](book-3-3.md#86)

- [Hver gang, jeg læser noget, · 87](book-3-3.md#87)

- [Hvordan kan vi fjerne uoverensstemmelser som vi ikke kan se? · 88](book-3-3.md#88)

- [Hvad kan kalenderen give os at vide om vores identitet? · 89](book-3-3.md#89)

- [Den oprindelige transaktion i det foregående bind og punkt 8 · 90](book-3-3.md#90)

- [Daglige aflæsninger i punkt 17 · 91](book-3-3.md#91)

- [Sammenligning af identitet og kalender · 92](book-3-3.md#92)

Hver referenceindsats opsummerer bevisets pointer i en sætning. Nogle gange skal man læse det med betingelserne øverst på siden. For at få de fulde præmisser og kildekoden, skal du åbne afsnittet for beviser i offline-læseren. Tallet ved siden af filnavnet er linjen i kildekoden.

## 54

**At lade alt være uændret og at genstarte alt**

Lad hver matematisk funktion fra et sæt til sig selv. De første tre resultater forklarer to-vejs matchning. Så spørger vi, hvilke operationer vi kan genkende bare ved den måde de kombineres i rækkefølge.

Iso.injective Change.lean 31

En omdøbsopgave, som vi kan fortryde i begge retninger, giver aldrig forskellige objekter det samme navn.

Iso.onto Change.lean 35

Hvert nyt navn har et gammelt navn, der matcher det. Intet navn er uden en ejer.

Iso.same Change.lean 39

Hvis to reversible matchinger er enige om at gå fremad, skal de også være enige om at gå tilbage.

Change.identity\_only Change.lean 61

Præcis én operation giver uændret resultat, når den placeres før eller efter en operation.

Change.center Change.lean 65

Af alle funktioner fra et sæt til sig selv, kan kun identiteten bytte plads med hver operation i en sekvens.

Change.erases Change.lean 73

At sende alle input til samme sted sletter effekten af alt, der er gjort i det foregående trin.

Change.represented Change.lean 75

For en operation, der sletter ethvert foregående trin, fortæller en input os hver output.

Change.reset\_inj Change.lean 78

At sende alt til én destination og at sende alt til en anden destination giver to forskellige operationer.

## 55

**Sådan læses en operation tabellen**

Den ene operation efter den anden kaldes sammensætning. Her må vi skelne en tom verden fra en verden, der indeholder mindst et objekt.

Change.points Change.lean 80

Så længe der er et objekt, svarer hver operation, der helt sletter det foregående trin, til en unik destination.

Change.composition Change.lean 88

Send alt til A, og udfør en operation. Destinationen er, hvor den operation sender A.

Change.determined Change.lean 90

Hvis to operationer stemmer overens efter hver genindstilling, er de den samme operation.

Change.closed Change.lean 99

I en ikke-tom verden danner resetterne en ikke-tom gruppe af operationer. Hvis man placerer en operation før eller efter en reset, giver det stadig en reset.

Change.least Change.lean 105

Ethvert ikke-tomt sæt af operationer, der forbliver lukket under tilføjelse af en operation før eller efter dets medlemmer, indeholder alle genindstillinger.

Change.exceptional Change.lean 112

I en tom verden sletter selv identitetsoperationen hvert foregående skridt, men vi kan ikke finde noget mål.

Change.collision Change.lean 117

En tom verden og en verden med kun et objekt har matchende tabeller af operationer, men deres objekter kan ikke parres en til en.

## 56

**At rekonstruere verden sammen med hver eneste handling**

De to tabeller skal matche indgang for indgang og bevare sammensætningen. Unikhed vedrører den pågældende match mellem tabellerne.

Recover.reverse Recover.lean 15

Hvis det at matche operationer fremad bevarer sammensætningen, så bevarer det også at matche dem baglæns.

Recover.carries Recover.lean 22

En operation, der sletter et tidligere trin i en tabel, bevarer denne evne i den matchende tabel.

Recover.transports Recover.lean 30

Oversæt en reset til den anden tabel og prøv en hvilken som helst input for at læse dens nye destination.

Recover.decoder\_left Recover.lean 34

Oversæt en genindstilling til den anden tabel og tilbage. Vi finder den oprindelige genstand.

Recover.acts Recover.lean 44

Den match vi genvinder fra resets er endda enige om hvad hver operation gør for hvert objekt.

Recover.unique Recover.lean 50

Hvis to måder at parre objekter på begge forklarer det samme match mellem operationstabeller, skal de to parringer falde sammen.

Recover.reconstruction Recover.lean 59

Når begge sider er ikke-tomme, kommer hver par af operationer, der bevarer sammensætning, fra præcis én par af objekter.

Recover.lifting Recover.lean 70

Når man har fundet en parring af objekter, skal man oversætte tilbage til det gamle navn, udføre operationen og oversætte fremad. Dette giver den tilsvarende tabel over operationer.

Recover.forced Recover.lean 78

Når vi har fundet ud af, hvordan hver operation virker på hvert objekt, er overførslen mellem tabeller fast.

Recover. exact\_correspondence Recover.lean 86

For to ikke-tomme verdener bevarer den givne oversættelse af operationer sammensætningen nøjagtigt, når den kommer fra en unik omdøgn af objekter.

## 57

**Kan en relation pege i én retning?**

Krav om, at forholdet forbliver uændret under hver omdøgn af en-til-en. Her har vi ikke noget fast udgangspunkt, der skal forblive på plads.

Symmetry.swap Symmetry.lean 8

Vælg to objekter. Vi kan bare bytte navne og beholde alle andre navne.

Symmetry.pair Symmetry.lean 23

Tag to vilkårlige par, der hver indeholder forskellige genstande. Vi kan samtidig matche første til første og anden til anden.

Symmetry.equal\_cases Symmetry.lean 40

En relation, der ikke ændres ved at omdøbe, giver det samme svar, når vi sammenligner et objekt med sig selv.

Symmetry.distinct\_cases Symmetry.lean 45

Når de to ender er forskellige, får vi det samme svar, uanset hvilket par vi vælger.

Symmetry.classification Symmetry.lean 50

En binær relation, der ikke ændres ved omdøben, har nøjagtigt fire mulige former. Det kan gælde for ingen par, for lige par, for forskellige par eller for alle par.

Symmetry.mirror Symmetry.lean 80

For en binær relation uafhængig af navne, at vende rækkefølgen af to objekter bevarer sandheden af forholdet.

Symmetry.no\_strict Symmetry.lean 84

Lad os antage, at en relation aldrig kan holde omvendt, når den holder fremad. Hvis hver omdøbt bevarer det, det holder ingen steder.

Symmetry.no\_favorite Symmetry.lean 88

Et objekt forbliver på plads under hver omdøben nøjagtigt når hvert objekt er lig med det.

## 58

**Omdøbe alene og vilkårlige omdannelser**

De første fire resultater vedrører omdøbelser inden for én verden. De næste fire kræver også enighed, når vi laver lister og grupperer folk i en rækkefølge, selv på tværs af grupper af forskellige størrelser.

Intrinsic.table\_bound Intrinsic.lean 15

Selv hvis vi kan konsultere hele tabellen over operationer, er der kun fire former for relation mellem genindsætningsdestinationer, når navnene på tabellen ikke får nogen præference.

Intrinsic.choices Intrinsic.lean 25

En funktion fra et sæt til sig selv, der respekterer hver omdøbe enten efterlader alt på plads eller sender hvert objekt til sin unikke anden.

Intrinsic.two\_only Intrinsic.lean 47

Hvis hvert objekt har præcis én destination, der er forskellig fra sig selv, så fra ethvert punkt består hele sæt af det punkt og dets partner.

Intrinsic.flip\_example Intrinsic.lean 54

Omvendt sandt og falsk pendler med hver omdøbe, men behøver ikke pendle med hver funktion fra sæt til sig selv.

Pick.impartial Pick.lean 13

Tillad også enhver omstilling af indgangspositioner, og de eneste lister, der er tilbage, er den tomme liste, alle navngivne eller alle i gruppen.

Pick.projection Pick.lean 34

I hver ikke-tom gruppe svarer det til at kopiere en bestemt fast position, hvis man vælger præcis én person på en måde, der respekterer hver fusion.

Pick.no\_slot Pick.lean 60

Hvis resultatet skal være unikt, alle positioner skal være ens, og reglen skal være forenelig med sammenlægning, kan der kun være én indgangsposition.

Pick.unpointed Pick.lean 67

Med ingen input positioner overhovedet, ingen sådan måde at vælge en person fungerer for alle ikke-tomme grupper.

## 59

**At have alle de egenskaber, der ikke kan undgås**

"Uundgåelig" betyder kun, at i hver scene har noget denne egenskab. Vi kan teste alle ejendomme, selv dem, der udelukker en bestemt kandidat.

Bearer.excludes Bearer.lean 23

Med nogen i hver scene, "vi kan altid finde en anden" fejler præcis, når der er en scene med denne person alene.

Bearer.characterization Bearer.lean 36

Et objekt har alle de egenskaber, som en person i hver scene har, hvis og kun hvis der er en scene, hvor det alene er til stede.

Bearer.fixed\_iff Bearer.lean 43

At være altid til stede og have alle de uundgåelige egenskaber kræver, at personen er til stede i alle scener og er alene i mindst en.

Bearer.one Bearer.lean 47

Når nogen er altid til stede og har alle uundgåelige egenskaber, skal enhver anden person altid til stede være den samme person.

Bearer.unique Bearer.lean 51

At have præcis én sådan person svarer til, at man aldrig er fraværende og kan være alene i en scene.

Bearer.interchange Bearer.lean 59

Vi kan kombinere en hvilken som helst samling af uundgåelige egenskaber i hver scene, præcis når hver scene indeholder en person, der kan optræde alene.

Bearer.conjunction Bearer.lean 69

Hvis vi kan kombinere et hvilket som helst antal uundgåelige egenskaber på én gang, kan vi helt sikkert kombinere to af dem.

Bearer.uniform Bearer.lean 74

At have en unik konstant bærer svarer til at have en genstand, hvis egenskaber er præcis de uundgåelige egenskaber.

## 60

**En endelig liste og en uendelig tærskel**

En scene kan have mange objekter. Spørgsmålet er, om et objekt i hver scene kan opfylde hele listen på én gang.

Conjunction.finite\_list Conjunction.lean 10

Hvis hver scene er ikke tom, og vi kan kombinere to uundgåelige egenskaber, kan vi også kombinere en hvilken som helst finit liste.

Conjunction.finite\_scene Conjunction.lean 29

I en scene med en finit af kandidater, at være i stand til at kombinere egenskaber i par giver os mulighed for at finde en kandidat der, der har alle egenskaber på én gang.

Conjunction. finite\_equivalence Conjunction.lean 53

Hvis hver scene har en endelig, ikke tom cast, kombinerer to egenskaber svarer til at kombinere et hvilket som helst antal af dem.

Conjunction.filled Conjunction.lean 67

Modeksemplet tillader kun scener, der indeholder vilkårligt store naturlige tal. Hver eneste af disse scener er ikke tomme.

Conjunction.eventually Conjunction.lean 72

I dette eksempel tilhører en egenskab nogen i hver scene, præcis når hvert tal ud over en vis tærskel har den.

Conjunction.jointly Conjunction.lean 89

Vi kan klare to tærskler sammen, så to af disse egenskaber kan opfyldes på én gang.

Conjunction.none\_all Conjunction.lean 95

For hvert kandidatnummer er der en tærskel, det ikke klarer, at nogen altid klarer.

Conjunction.finite\_only Conjunction.lean 101

Reglen for at kombinere to egenskaber kan holde, selv når kombinere alle egenskaber fejler.

## 61

**At se den samme farve og genkende den samme person**

Hvis spørgsmålene kun er afhængige af badgefarven, kan alle tilstedeværende kun give én slags læsning. Senere på denne side tillader vi alle ikke-tomme lister.

Resolution.image Resolution.lean 14

Med kun én aflæsning synlig, giver et spørgsmål om den aflæsning det samme resultat som at spørge den om den genstand, der producerede aflæsningen.

Resolution.class\_only Resolution.lean 24

At have alle synlige uundgåelige egenskaber svarer til at have en scene, hvor alle tilstedeværende giver samme aflæsning som dette objekt.

Resolution.recovers Resolution.lean 39

Hvis aflæsningerne adskiller to personer, er test baseret på aflæsninger lige så stærke som direkte test af personer.

Resolution.blurred Resolution.lean 49

To personer dukker altid op sammen med insignier i samme farve. Begge dele er farveregnet, men ingen af dem har alle de uundgåelige egenskaber som individer har.

Resolution.bare Resolution.lean 64

Tillad alle ikke-tomme lister. Hvis nogen på hver liste har en ejendom, betyder det, at alle har den.

Resolution.everybody Resolution.lean 74

Når alle ikke-tomme lister er tilladt, har hvert objekt hver uundgåelig egenskab.

Resolution. unavoidable\_person Resolution.lean 76

Når alle ikke-tomme lister er tilladt, er der aldrig nogen, der er fraværende, når der ikke er nogen andre.

Resolution.no\_name Resolution.lean 85

Hvis man har mindst én scene at tjekke, må en ejendom, der ikke ændres ved hver omdøbt, som nogen har i hver scene, tilhøre alle.

## 62

**Betingelsen for aldrig at være fraværende**

Her betyder A afhænger af B kun, at B er til stede, når A er til stede. Når sæt af udseende strengt vokser, den nye person vises i mindst en ekstra scene.

Support.chain Support.lean 19

Hvis A ikke kan være til stede uden B, og B ikke kan være til stede uten C, så kan A ikke være til stede uten C.

Support.profiles Support.lean 22

To mennesker er afhængige af hinanden for deres udseende, præcis når deres optegnelser stemmer scene for scene.

Support.ground Support.lean 29

Med nogen i hver scene, er de mennesker, alle er afhængige af, netop dem, der er til stede i hver scene.

Support.prevailing Support.lean 36

Hvis hvert par har en fælles afhængighed, er de mennesker, hvis sæt af udseende ikke kan udvides, præcis dem, alle er afhængige af.

Support.climb\_from Support.lean 44

Hvis alle objekters sæt af udseende kan forstørres, kan vi starte med ethvert objekt og bygge en uendelig opstigende kæde.

Support.either Support.lean 50

Med en fælles afhængighed for hvert par, enten nogen aldrig går glip af en scene eller vi kan starte med den valgte objekt og udvide sæt af udseende for evigt.

Support.criterion Support.lean 62

Med en kandidat, ingen tomme scener og ingen endeløs udvidelse, er der altid nogen til stede, når hvert par har en fælles afhængighed.

Support.one\_profile Support.lean 73

Når nogen altid er til stede, er der kun ét mønster af udseende, som alle disse mennesker deler.

Support.individuals Support.lean 80

Hvis man har en, der altid er til stede, kræver det også, at to medlemmer af gruppen er identiske.

Support.collapse Support.lean 89

Forestil dig, at nogen aldrig går glip af en scene. Deres tilstedeværelse garanterer alles tilstedeværelse, netop når alle altid er til stede.

## 63

**Omkostningerne ved testning af en fælles afhængighed**

De to første resultater spørger, hvilke lister der bevarer alle afhængigheder. Så giver vi modeksempler og bygger en model hvor et hvilket som helst antal mennesker deler en optegnelse af udseende.

Scenes.generated Scenes.lean 13

De nye lister, der bevarer hver regel i form af "hvis A er til stede, er B til stede", er præcis dem, der er lavet ved at tage de fælles medlemmer af sæt af scener og derefter kombinere de resulterende grupper.

Scenes.robust Scenes.lean 25

Med nogen i hver scene, vises enhver, der altid er til stede, også på hver ikke-tom ny liste, der bevarer de oprindelige afhængigheder.

Scenes.unbounded Scenes.lean 34

Lad talene over tærsklen fremstå i hver scene. Hvert par har en fælles afhængighed, men sæt af udseende kan vokse for evigt og ingen er altid til stede.

Scenes.separated Scenes.lean 49

Lad to personer hver fremstå alene. Endeløs vækst er umulig, men der er ingen fælles afhængighed.

Scenes.common Scenes.lean 63

Vælg en gruppe af mennesker, som ikke er tomme, og hold dem til stede hele tiden. Tilføj én lejlighedsvis gæst. Begge ekstrabetingelser gælder stadig.

Scenes.exact\_copies Scenes.lean 83

I disse eksempler matcher de altid tilstedeværende personer den valgte gruppe en til en, uanset hvilken gruppe det var.

## 64

**Hvorfor antyder to indgange en tredje person?**

Returner en person fra samme gruppe hver gang. Udveksling af input bevarer svaret og omdøber alle én til én omdøber svaret i overensstemmelse hermed. Operationen udvælger ingen på forhånd.

Pairing.neither Pairing.lean 22

Hvis rækkefølge og navne ikke giver nogen fordel i henhold til reglen, viser bytte af to forskellige input, at ingen af inputene kan være svaret.

Pairing.no\_fourth Pairing.lean 34

Hvis svaret ligger uden for de to input, skal alle kandidater uden for dem være lig med svaret.

Pairing.trio Pairing.lean 41

To forskellige input sammen med output allerede liste hele gruppen, der opfylder reglerne.

Pairing.size Pairing.lean 50

Hvis der er tale om to forskellige objekter og en operation, der respekterer udskiftning og omdøbelse på denne måde, er der nøjagtigt tre objekter.

Pairing.diagonal Pairing.lean 54

Indtast det samme objekt to gange, og det eneste mulige resultat er selve objektet.

Pairing.value Pairing.lean 61

For lige input returneres input. For forskellige input returneres den ene person, der er tilbage.

Pairing.determined Pairing.lean 66

På samme gruppe kan højst én enkeltværdioperation opfylde begge krav.

Pairing.recovers Pairing.lean 74

Par en input med det første svar, og vi gendanner den anden oprindelige input.

Pairing.nonassoc Pairing.lean 81

Med mere end én person kan man ændre parenteserne i en række operationer, ved at ændre hvilket par man bruger først.

Pairing.no\_anchor Pairing.lean 89

Selv hvis en navneændring skal bevare den komplette tabel af operationer, kan vi stadig flytte enhver person vi navngive på forhånd.

## 65

**Arbejdet baglæns fra tre personer til en operation**

Nu arbejder baglæns. Med mere end én person, kræver denne operation at eksistere er logisk svarende til at kræve tre mennesker.

Cardinal.transport Cardinal.lean 9

Hvis tre forskellige personer udgør hele gruppen, gør de det stadig efter enhver omdøben.

Cardinal.any\_pair Cardinal.lean 19

I en gruppe på præcis tre, vælg to forskellige personer. Vi kan altid levere den tredje.

Cardinal.answer Cardinal.lean 25

Med tre personer har reglen "returner indlyden, hvis de to er enige, ellers returner den resterende person" altid et unikt svar.

Cardinal.construct Cardinal.lean 38

En gruppe på præcis tre indrømmer altid en unik operation, der ignorerer orden og giver ingen fortrinsret til navne.

Cardinal.exact\_three Cardinal.lean 59

Når der er mere end én person, er eksistensen af en sådan operation lig med, at der er præcis tre.

Cardinal.unrestricted Cardinal.lean 62

Medtag selv den tomme gruppe. En unik operation af denne art eksisterer, når der højst er et medlem eller præcis tre.

Cardinal.few\_names Cardinal.lean 74

Brug tomt, nej og ja til at bygge et eksempel med præcis tre muligheder.

Cardinal.not\_two Cardinal.lean 78

Ingen enkeltværdioperation på en gruppe på kun to opfylder begge krav.

Cardinal.independent Cardinal.lean 85

Med to personer kan vi opfylde begge krav hver for sig, men ingen enkelt operation opfylder begge krav.

Cardinal.actual\_model Cardinal.lean 89

En konkret model har fælles afhængigheder, ingen uendelig vækst, tre personer, der altid er til stede, og en unik operation af denne art.

Cardinal.single\_profile Cardinal.lean 100

Hvis der altid er mere end én person til stede, og operationen eksisterer, får vi et mønster af udseende med tre personer, der deler det. Folk er stadig forskellige.

## 66

**Hvad hvis vi kan returnere en liste?**

En liste kan indeholde flere personer. Behold kravene til vilkårlig omdøbelse og udveksling af de to indgange. Til sidst skal vi igen vælge én ting.

Options.inclusive Options.lean 14

Hvis vi kan liste begge indgange som svar, kan vi ikke give nogen præference til hverken navne eller rækkefølge i en gruppe af enhver størrelse.

Options.inputs Options.lean 19

For et givet par skal en liste, der respekterer swaps og omdøbsformer, indeholde begge indgange eller ingen af dem.

Options.outsiders Options.lean 25

For det samme inputpar skal listen også indeholde enten alle de andre personer eller ingen af dem.

Options.four Options.lean 31

Hvert par tillader derfor kun fire former for liste, ingen, de to indgange, alle andre eller alle.

Options.single Options.lean 57

Hvis der er præcis én person på listen for hvert inputpar, kan vi finde en enkeltværdioperation, der opfylder begge regler.

Options.no\_input\_only Options.lean 66

Med mere end én person kan operationen ikke altid vælge sit svar fra de to input.

Options.no\_enlarging Options.lean 71

Hvis der allerede er flere personer, og denne enkeltvalgoperation er mulig, gør tilføjelsen af en ny genstand de samme krav umulige.

## 67

**Kan vi give de tre personers navne?**

At vide hvem der udfylder hver af de to roller, er ikke blot at kende den første på forhånd. Operationen på par kan ikke give den anden identitet alene.

Names.labels Names.lean 13

Vi kan matche en rækkefølge af tre personer med tre forskellige symboler.

Names.match\_three Names.lean 35

Hvis der er en komplet, ordnet liste med tre på hver side, er der kun én måde at parre dem indlæg for indlæg i rækkefølge.

Names.two\_anchors Names.lean 45

Når to forskellige navne i hver af de to grupper af tre er blevet matched, er det tredje navn og hele matching-tabellen fastlagt.

Names.one\_anchor Names.lean 59

Hvis vi kun matcher det første navn, har vi to forskellige måder at matche de andre på.

Names.operation\_natural Names.lean 67

Enhver en-til-en-parring mellem grupper, der opfylder reglerne, bevarer automatisk funktionen.

Names.order\_matters Names.lean 75

Selv når operationen skal bevares, efterlader fastgørelsen af den første person to par, der er uenige om den anden.

## 68

**At tage sig af os selv og tage sig af alle**

Vores ekstra betingelse kræver det samme resultat, uanset om vi grupperer folk før vi laver en liste eller laver listen først og derefter kombinerer grupper. At komme på listen er et eksempel på et forhold.

Scope.renames Scope.lean 20

Hvis det er i overensstemmelse med alle former for sammensmeltning af grupper at lave lister, er det også i overensstemmelse med reglen at ændre navne.

Scope.test Scope.lean 25

Sæt den pågældende i en gruppe alene og alle andre i en anden. Dette test af medlemskab af listen ved kun at bruge to grupper.

Scope.other Scope.lean 38

Når den person, der skal vurderes, er forskellig fra den, der har udarbejdet listen, giver hver gruppe den samme vurdering som en to-person test.

Scope.two\_to\_one Scope.lean 43

Hvis en anden person kan vælges, skal denne person og den, der har udarbejdet listen, slås sammen, så deres egen gruppe kan optages på listen.

Scope.self Scope.lean 54

Eksemplet med to personer fortæller os, om nogen vil inkludere sig selv. Selv en enkeltperson gruppe følger den samme dom.

Scope.universal Scope.lean 70

Hvis listerne altid stemmer overens efter sammenlægning, så tvinger det at vælge en anden en gang reglen til at vælge alle i hver gruppe.

Scope.classification Scope.lean 78

Der er tre forskellige regler, der gælder for alle fusioner. Vælg ingen, vælg kun dig selv eller vælg alle.

Scope.selfish Scope.lean 100

At kun nævne sig selv passerer alle grupperingsprøver og lader stadig nogen ude i en gruppe på to.

Scope.others\_fail Scope.lean 104

Hvis man kun angiver andre personer, er der ingen præference for navne, men hvis man sammenlægger navne, kan det ændre, hvilke grupper der vælges.

## 69

**Antal personer, der udsteder invitationer**

Der kan være uendeligt mange indgangspositioner eller ingen. En person kan besætte flere. Selv når antallet af personer ændrer sig, skal listerne matche hinanden før og efter grupperingen.

Lists.unnamed Lists.lean 20

Tag to objekter, der ikke har navne. Hvis den ene er valgt, er den anden det også.

Lists.extra\_copies Lists.lean 29

I prøvningen med en separat etiket på hver position, hvis der vælges et ekstra objekt, vil et hvilket som helst antal ekstra objekter blive valgt.

Lists.generic Lists.lean 40

For at kontrollere, hvilken indgangsposition der kopieres, fungerer en ikke-navngivet person til sammenligning lige så godt som et hvilket som helst nummer.

Lists.formula Lists.lean 58

Vi kan rekonstruere listen ud fra to kendsgerninger. Inkluderer vi en uopræsenteret person? Hvilke indgangspositioner kopierer vi?

Lists.classification Lists.lean 78

En måde at liste folk på, der virker med enhver gruppering, enten altid vælger alle eller kopierer kun et fast sæt af positioner.

Lists.no\_accidental\_extra Lists.lean 96

Reglen vælger en person, der aldrig er navngivet i mindst ét tilfælde, præcis når den altid vælger alle.

Lists.unique\_positions Lists.lean 107

Hvis reglen altid kopierer et fast sæt inputpositioner, kan vi identificere det sæt unikt.

## 70

**Kombination af alle svar**

Gentagelse af en rapport af samme art giver ingen ændring af afgørelsen. En ja-eller nej-afstemning skal også respektere enstemmighed i en ikke-tom gruppe.

Judgment.range\_test Judgment.lean 13

En dom overser nøjagtigt gentagne indberetninger, når den kun afhænger af, hvilke særskilte indberetninger der forekommer.

Judgment.mixed Judgment.lean 40

Når nogen stemmer ja og andre nej, reducerer fusionsforhandlingerne sagen til et ja og et nej.

Judgment.signs Judgment.lean 54

Det er en kendsgerning, at der er enighed om at godkende og afvise enstemmig modstand, og at det allerede sætter en tærskel et sted mellem et ja og alle, der siger ja.

Judgment.classification Judgment.lean 68

Hvis et ja og et nej passerer, er et ja nok. Hvis de taber, er det kun et enstemmigt ja, der passerer.

Judgment.alternatives Judgment.lean 85

På tværs af alle ikke-tomme grupper efterlader de to betingelser kun disse to måder at beslutte på.

Judgment.some\_rule Judgment.lean 92

At gå med, når alle siger ja, respekterer både enstemmighed og gentagne fusioner. En stemme for hver side, der går igennem.

Judgment.all\_rule Judgment.lean 103

At alle skal sige ja, opfylder også begge krav. En stemme hver vej taber.

Judgment. reversal\_impossible Judgment.lean 114

Vi kan ikke kræve, at det samlede svar skal være omvendt, når alle individuelle svar er omvendt og samtidig frit kan sammenflette gentagne rapporter.

## 71

**Søger efter én person i svarene**

Her tillader vi ethvert sandt eller falsk spørgsmål om et objekt. I "Holdes mindst én?" kan listen over alternativer være meget lang.

Answer.order Answer.lean 18

For at få svar på hvert mindst ét spørgsmål skal man acceptere alt, hvad der følger af en påstand, man accepterer.

Answer.pinpoint Answer.lean 33

Accepter det er A og respekter negation og implikation. Hvert svar er derefter enig med at spørge direkte om A s egenskaber.

Answer.identifiable Answer.lean 43

Hvis et komplet sæt svar repræsenterer både A og B, må de være det samme objekt.

Answer.exact\_point Answer.lean 46

Ifølge reglerne for negation og implikation svarer et ja til et spørgsmål, der kun nævner en person, til at identificere den repræsenterede person.

Answer.coverage Answer.lean 54

Konsistens med negation og vilkårlige "mindst et" spørgsmål tvinger et ja til mindst et spørgsmål om en enkelt person.

Answer.representation Answer.lean 64

At opfylde disse to krav til svar svarer til at have præcis én genstand, hvis egenskaber stemmer overens med hvert svar.

Answer.no\_privilege Answer.lean 75

Hvis vi også kræver hver omdøben for at bevare disse svar, skal der være præcis et objekt. Omvendt gælder det også.

Answer.diagonal Answer.lean 89

Tildele hvert objekt kun et ja-eller-nej-spørgsmål. Stil hvert spørgsmål om sit eget objekt og vend svaret. Det giver et spørgsmål, der mangler på listen.

## 72

**Transkription og intern nummerering**

De første fire resultater udvider ja-eller-nej-svar til vilkårlige aflæsninger. De næste syv kontrollerer, hvor mange spørgsmål vi kan få plads til i en tabel, der giver hvert objekt et spørgsmålstall.

Readout.recode\_iff Readout.lean 13

En måde at videresende aflæsninger på respekterer alle senere konverteringer nøjagtigt, når hvert modtagende punkt altid tager sin værdi fra en fast kilde.

Readout.reports Readout.lean 26

En måde at formidle ja-eller-nej-svar på respekterer negation og hvert "mindst ét" spørgsmål nøjagtigt, når det kommer fra en unik kildeoversigt.

Readout.extend Readout.lean 39

En sådan regel for ja-eller-nej-svar gælder udelukkende for en regel for alle typer af aflæsninger, der respekterer konvertering.

Readout.reverse\_comp Readout.lean 63

En rapport går fra A til B og derefter til C. For at spore aflæsningen tilbage til kilden, skal man starte ved C, gå tilbage gennem B og slutte ved A.

Inside.fixed Inside.lean 13

Stil hvert spørgsmål om sit eget objekt og skift svar efter samme regel. Hvis det resulterende spørgsmål også er i tabellen, skal reglen lade mindst et svar forblive uændret.

Inside.smaller Inside.lean 18

Hvis en regel ændrer alle svar, så mangler spørgsmålet, som vi bygger ud af tabellen med den regel.

Inside.two\_answers Inside.lean 24

Med to forskellige mulige svar kan ét spørgsmålstal pr. objekt ikke dække alle spørgsmål.

Inside.capacity Inside.lean 35

Med de objekter, vi kan nummerere, kan en intern tabel af denne art opregne alle spørgsmål nøjagtigt, når alle mulige svar er identiske.

Inside.cannot\_close Inside.lean 44

Antag, at en intern tabel indeholder alle spørgsmål i en klasse, der er lukket under negation. Spørgsmålet, der stilles ved at spørge hver post om sit eget nummer, kan heller ikke tilhøre denne klasse.

Inside.self\_allowed Inside.lean 53

Alle kan spørge: "Er det mig?" Problemet er, at man forsøger at få alle mulige spørgsmål med i bordet.

Inside.outside Inside.lean 56

Lad spørgsmålene selv fungere som eksterne mærker, og hvert spørgsmål har en mærkning.

## 73

**Optagelse af hver handling**

Reglen skal gælde for ethvert system med udgangspunkt og handlinger. En oversættelse, der bevarer handlinger, skal beholde resultatet. I koden står den seneste handling øverst på listen.

Word.commutes Word.lean 25

Hvis en oversættelse bevarer, hvad hver handling gør, giver oversættelse efter enhver sekvens af handlinger også et matchende resultat.

Word.universal Word.lean 31

Send den tomme post til udgangspunktet og respekter hver handling. Det bestemmer, hvordan vi skal oversætte hver sekvens til en tilstand.

Word.remembers Word.lean 39

På en maskine, der kun registrerer handlinger, efter enhver sekvens fra en tom post efterlader den meget sekvens på filen.

Word.read Word.lean 44

Hvis en almindelig metode blot udfører en række handlinger, viser en enkelt prøve på optageren den pågældende rækkefølge.

Word.action Word.lean 47

En regel, der respekterer alle handlinger, der bevarer oversættelsen, svarer til at udføre en unik, fast, endelig sekvens af handlinger.

Word.every\_word Word.lean 58

Hver finit sekvens, der er fastlagt på forhånd, virker konsekvent på tværs af maskiner.

Word.rename Word.lean 64

Omdøbe handlingerne på registreringen, og den resulterende sekvens følger omdøbelsen post for post.

Word.only\_silence Word.lean 69

Med mindst to typer af handling, en fælles regel, der respekterer oversættelser og også favoriserer ingen handling navn kan udføre kun den tomme sekvens.

Word.no\_labels Word.lean 82

Når der ikke er nogen slags handling overhovedet, så lader den konsekvente metode os simpelthen tilbage ved udgangspunktet.

## 74

**Antal dage med fast tempo**

De første fem resultater spørger, om en måde at vælge en tid på kan fungere overalt. De næste fem fikser en maskine og et udgangspunkt. Aflæsningerne afhænger kun af de fuldstændige tilstande, men vi kan variere testen.

Policy.clock Policy.lean 13

Prøv et ur, der tæller naturlige tal. Det afslører det unikke faste trinantal for enhver regel, der respekterer alle oversættelser, der bevarer trin.

Policy.all\_numbers Policy.lean 23

Alle faste ikke-negative hele tal af trin opfylder dette krav om konsistens.

Policy.not\_forced Policy.lean 27

Navngiv et antal trin. En anden konsekvent regel kan tage et andet antal skridt.

Policy.double Policy.lean 36

Skift fra at lægge 1 til at lægge 2. Hvis man starter fra nul og tager det samme antal skridt, får man nu det dobbelte resultat.

Policy.neutral\_pace Policy.lean 43

Hvis selv kombinationen af to trin i én skal bevare resultatet af denne samme regel, kan den kun returnere udgangspunktet.

Trace.test Trace.lean 20

En fast test kan producere en komplet optegnelse, hvis og kun hvis hvert besøg i en given komplet tilstand giver det samme svar.

Trace.unrestricted Trace.lean 30

En vej kan understøtte enhver optegnelse af aflæsninger, præcis når den besøger en anden fuldstændig tilstand hver dag.

Trace.single Trace.lean 43

I betragtning af reglen og stien, fastsætter tidligere observationer en aflæsning præcis, når vi allerede har observeret tilstanden for den dag.

Trace.future Trace.lean 63

Efter at have observeret gennem slot k, kender vi alle målinger nøjagtigt, når den næste slot vender tilbage til en komplet tilstand, vi har set før.

Trace.reachable\_known Trace.lean 79

To prøver giver den samme fulde optegnelse, når de er enige om hver stat, der faktisk er besøgt.

## 75

**Forud i tiden, et skridt ad gangen**

Vi kan anvende den samme regel igen og igen. En gentagelse betyder, at en fuldstændig tilstand opstår igen. En tilbagevenden til starten betyder, at staten er den i slot nul.

Step.add Step.lean 17

Tag et skridt og så et andet. Vi når det samme punkt som hvis vi tog deres samlede antal skridt lige fra starten.

Step.move Step.lean 22

Fra to identiske fuldendte tilstande giver det samme antal yderligere skridt stadig identiske resultater.

Step.push Step.lean 26

En oversættelse der bevarer ét trin bevarer også resultatet af et hvilket som helst antal på hinanden følgende trin fra begyndelsen.

Step.count Step.lean 32

Start ved nul og tilføj én hver gang. Aflæsningen svarer til antallet af skridt.

Step.injective Step.lean 37

Hvis ét trin aldrig forener forskellige tilstande, kan der heller ikke være et begrænset antal trin, der forener dem.

Step.forward Step.lean 42

Hvis en fuldført tilstand gentages, gentages alle senere tilstande langs den vej.

Step.no\_early\_repeat Step.lean 50

Hvis tilstanden på slot k aldrig vender tilbage, kan hverken den slot eller nogen tidligere slot få sin tilstand tilbage senere.

Step.cycle Step.lean 58

Når et trin aldrig fusionerer tilstande, svarer en gentagelse hvor som helst på stien til, at udgangsstaten vender tilbage.

Step.far Step.lean 68

Hvis udgangsstaten vender tilbage en gang, vil den vende tilbage igen efter en frist, vi har angivet.

Step.rare Step.lean 77

Når et trin aldrig forener stater, betyder staten på et valgt tidspunkt aldrig vender tilbage præcis, at hele stien er fri for gentagelser.

## 76

**De dukker op igen og forsvinder igen**

Start med ja, så nej fra slot 1 til slot k. Når et resultat kræver, at registreringen er mulig, skal denne betingelse være udtrykkelig.

Again.earliest Again.lean 24

Med et indledende ja og k nej svar i en række, kan ingen af de k slots have starttilstanden.

Again.minimal Again.lean 31

Så længe starttilstanden forbliver væk under afbrydelsen, siger ja kun i starttilstanden reproducerer optegnelsen.

Again.admissible Again.lean 33

Et indledende ja efterfulgt af k nej-svar er muligt, når maskinen undgår starttilstanden i løbet af denne strækning.

Again.at\_time Again.lean 38

I betragtning af denne rekord, siger alle tilladte test ja på et bestemt tidspunkt præcis, når maskinen er tilbage på starttilstanden derefter.

Again.infinitely Again.lean 47

Hvis starttilstanden giver et ja og gentager sig, vil der være et senere ja uanset hvor længe vi venter.

Again.weak Again.lean 52

I tilfælde af en eventuel afbrydelse skal alle tilladte prøver igen sige ja, når starttilstanden gentages.

Again.often\_iff Again.lean 60

Under samme forudsætning garanterer de betingelser, der garanterer et andet ja, også et senere ja ud over en hvilken som helst frist.

Again.after\_loss Again.lean 65

Hver test, der starter med ja og giver ingen skridt senere, skal sige ja igen, præcis når starttilstanden gentages.

Again.relapse Again.lean 75

Hvis afbrydelsen varer mindst et tidsrum, og starttilstanden gentages, gentages der heller ingen svar efter hver frist.

Again.incompatible Again.lean 85

Hvis et nej kan komme efter hver frist, er der ikke noget tidspunkt, hvorfra svaret forbliver ja for evigt.

Again.no\_law Again.lean 90

En regel og en mulig afbrydelse af den positive længde alene kan ikke tvinge enhver fast test til sidst at sige ja for evigt.

Again.split Again.lean 97

Enten siger alle tilladte tests ja gentagne gange uden at blive ja, eller så siger nogle tilladte tests aldrig igen ja.

## 77

**Tilstanden på den sidste dag af afbrydelsen**

Læs nej fra slot 1 til slot k og ja for evigt derefter. For positivt k bestemmer tilstanden i det sidste nul, om denne aflæsning er mulig.

Restoration.unpack Restoration.lean 14

En kalender, der begynder med ja, stopper i flere perioder og derefter forbliver ja, har både en afbrydelse og en eventuel kontinuitet.

Restoration.forbid Restoration.lean 21

Hvis et permanent ja til sidst følger afbrydelsen, kan den fuldstændige tilstand af dens endelige slot aldrig vende tilbage.

Restoration.optimistic Restoration.lean 32

Hvis den sidste tilstand aldrig vender tilbage, udelukkes alle stater, der blev besøgt under afbrydelsen. Så er der fra den næste til den næste plads, der siger ja.

Restoration.pessimistic Restoration.lean 44

Under samme betingelse giver kun den indledende tilstand, der tæller som ja, en kalender med kun et ja på slot nul.

Restoration.criterion Restoration.lean 54

Efter mindst et på hinanden følgende nej er permanent genopretning på den angivne dag mulig, præcis når den endelige tilstand af afbrydelsen aldrig gentages.

Restoration.eventual Restoration.lean 60

Hvis en del af en læsning til sidst genvinder sig permanent efter afbrydelsen, er der en læsning, der genvinder sig permanent, så snart afbrydelsen er forbi.

Restoration.alternatives Restoration.lean 67

Når en permanent genopretning er mulig, tillader den samme regel også en anden aflæsning, der aldrig igen siger ja efter afbrydelsen.

Restoration. never\_compelled Restoration.lean 76

I tilfælde af en eventuel afbrydelse kan reglen ikke alene gøre det muligt at genvinde alle aflæsninger permanent umiddelbart efter.

Restoration.all\_lengths Restoration.lean 81

Hvis et trin aldrig fusionerer tilstande, og en post er mulig permanent genopretning efter en positiv afbrydelse, så er hver post mulig.

Restoration.shorter Restoration.lean 85

Hvis der er mulighed for permanent bedring efter en længere afbrydelse, kan en anden aflæsning også give en kortere afbrydelse.

Restoration.boundary Restoration.lean 89

Med en afbrydelse af længde nul kan et enkelt stationært punkt give et permanent ja. Vi har ikke længere brug for den sidste stat til at holde sig væk.

## 78

**Tæller komplette tilstande**

Tæl kun de distinkte tilstande, som faktisk er nåelige fra det valgte udgangspunkt. De samme målinger kan komme fra forskellige stater på forskellige dage.

Size.count\_bound Size.lean 14

En liste, der indeholder en række af forskellige tilstande, skal være mindst lige så lang som denne række.

Size.segment Size.lean 28

Hvis tilstanden i en strækning af en sti er helt forskellig, skal enhver øvre grænse i optællingen for hele stien være mindst længden af den strækning.

Size.grow Size.lean 35

En gyldig øvre grænse for statens tal forbliver gyldig, hvis vi øger den.

Size.collision Size.lean 39

Hvis der højst kan nås n tilstande, har mindst to slots fra nul til n allerede en tilstand.

Size.forced\_cycle Size.lean 47

Med en begrænset mængde opnåelige tilstande og ingen sammenlægning i ét trin, skal starttilstanden gentage sig.

Size.two\_signs Size.lean 51

I et sådant endeligt system, når et ja giver plads til et nej, begge aflæsninger gentages ud over enhver fremtidig dato.

Size.minimum Size.lean 57

Permanent genopretning efter en afbrydelse af k på hinanden følgende slots kræver mindst k plus 2 fuldendte tilstande.

Size.merging Size.lean 61

Hvis en endeligt stor mængde af de opnåelige tilstande giver en permanent genoprettelse, kan trinfunktionen ikke være en til en på hele tilstandsrummet.

Size.autonomous\_cover Size.lean 68

Hvis slot j gentager en tidligere tilstand, vil ingen ny tilstand nogensinde vises bagefter. Vi ser i det mindste j stater i alt.

Size.exact\_cap Size.lean 81

En bund af n dækker alle tilgængelige tilstande, hvis og kun hvis en tilstand allerede gentages i de første n plus 1 slots.

## 79

**Hvad kan et begrænset udpluk fortælle os om fremtiden?**

Lad k tælle de på hinanden følgende nej-svar og m de på hinanden følgende ja-svar, vi har set bagefter. Medmindre vi siger andet, har vi allerede set mindst et ja efter afbrydelsen.

Window.from\_forever Window.lean 15

Hvis det indledende svar er ja, og alle intervaller efter afbrydelsen er ja, er hele kalenderen i overensstemmelse med det mål, der er opstillet.

Window.across Window.lean 27

Når vi har set en genopretning, er den komplette tilstand på et hvilket som helst afbrydelses slot forskellig fra enhver senere tilstand i prøven.

Window.loop Window.lean 42

Hvis en fuldstændig tilstand gentages under løbet af ja-svar efter genopretning, forbliver svaret ja for evigt.

Window.cost Window.lean 58

Efter k på hinanden følgende nej svar efterfulgt af m på hinanden følgende ja svar, kræver et senere nej mindst k plus m komplette tilstande.

Window.guarantee Window.lean 66

Hvis der er en positiv periode med observeret restitution, garanterer en øvre grænse, der ligger strengt under k plus m, permanent restitution.

Window.universal Window.lean 70

Denne strenge ulighed virker for alle de maskiner, vi har defineret. Vi har ikke brug for ledningsskemaer til nogen bestemt maskine.

Window.three\_observations Window.lean 73

Med højst fire stater, to dage af nej efterfulgt af ja fra dag tre til dag fem garanterer ja for evigt efter.

## 80

**En roterende urskive og en tæller, der stopper**

Et eksempel bliver mørkt igen, lige efter at prøven er slut. De andre holder lyset tændt. De viser grænserne for hvor længe vi skal se og hvor mange stater vi skal producere optagelsen.

Wheel.position Wheel.lean 14

Indikatoren bevæger sig én position ad gangen. Vi dividerer det samlede antal skridt med antallet af positioner, og resten fortæller os, hvor vi er.

Wheel.wheel\_size Wheel.lean 21

Et urskive med et positivt antal positioner besøger dem alle. Alle bundninger skal dække mindst det samme antal positioner.

Wheel.sample Wheel.lean 32

En skive med kun k plus m positioner kan give et indledende ja, så k ingen svar efterfulgt af m ja svar.

Wheel.fails\_next Wheel.lean 48

Næste dag efter det sidste kendte ja vender dette ur tilbage til nej.

Wheel.sharp Wheel.lean 54

For positive k og m garanterer prøven ja fra da af for alle tilladte maskiner, præcis når den øvre grænse er under k plus m.

Wheel.stops Wheel.lean 64

En anden tæller går frem en position ad gangen og stopper for evigt på position k plus 1.

Wheel.lasts Wheel.lean 71

Denne stop tæller producerer hele optegnelsen af præcis k mørke slots efterfulgt af ja for evigt.

Wheel.hold\_size Wheel.lean 78

Det tager kun k plus 2 tilstande at starte ved nul og stoppe ved slutningen.

Wheel.attainable Wheel.lean 81

Med mindst et mørkt slot, er der et eksempel på permanent genopretning præcis, når vi tillader mindst k plus 2 stater.

Wheel.twin Wheel.lean 88

Drejningen og stop-tælleren er ens ved hvert af de forskellige intervaller, der er anvendt ved observationer. I den næste slot bliver den ene mørk og den anden forbliver tændt.

Wheel.threshold Wheel.lean 104

Med en grænse på fire stater, er det på dag tre og fire ikke nok. At se ja gennem dag fem er nok.

Sider · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Næste indtastning · 81](book-3-3.md#81)

[Læsevejledning](README.md) · [Læs sammen (5)](lessons.md) · [Bibelpassager (66)](scripture.md) · [Spørgsmål om Bibelen (265)](questions.md) · [Hvad vi antager (144)](premises.md) · [Hvad vi kan konkludere (49)](claims.md)
