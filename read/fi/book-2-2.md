# Credo · 2 · Olemassaolosta Kristukseen? · 41–72

[Lukuopas](README.md) · [Lue yhdessä (5)](lessons.md) · [Raamatun kohdat (66)](scripture.md) · [Raamatun kysymykset (265)](questions.md) · [Mitä oletamme (144)](premises.md) · [Mitä voimme päätellä (49)](claims.md)

Suomi · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Kieli-indeksi](../../LANGUAGES.md)

> Tämä teksti on käännetty tietokoneella ja voi sisältää virheitä. Vertaa tätä käännöstä alkuperäiseen ennen kuin opetat siitä. Englanninkielinen teksti näkyy siellä, missä käännös puuttuu.

Tämä lukutaso noudattaa alkuperäisten sivunumeroita. Tarkista alkuperäinen kuvioista, kaavoista ja kokeista.

Sivut · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Miten sanotaan "ainakin näin monta"?**

Varmistetaan ensin, että voimme laskea vaaditun määrän esineitä. Yhdistä sitten pienemmät kysymykset numeroituneisiin vastauslistanne.

Equality.fill\_depth Spectrum.lean 43

Kun kysytään peräkkäin enemmän erillisiä kohteita, lisätään sama määrä pesitettyjä määrittäjiä.

Equality.makes\_space Spectrum.lean 50

Kun löydämme tietyn määrän erillisiä esineitä, mikään lyhyempi lista ei voi sisältää niitä kaikkia.

Equality.fill\_correct Spectrum.lean 64

Kun meillä on käsissämme joitakin erillisiä esineitä, voimme löytää tarvittavan määrän tuoreita juuri silloin, kun kokonaiskapasiteetti riittää.

Equality.atLeast\_correct Spectrum.lean 85

Lause, jonka kirjoitimme "vähintään näin monta" -sanoon, ilmaisee todella laskennan alemman rajan.

Equality.capacity Spectrum.lean 88

Asentojen määrä on määritelty, joten ryhmä voi istua siinä huoneessa, jossa henkilöitä ei ole enemmän kuin paikkoja.

Equality.sharp Spectrum.lean 98

Jos testataan, onko olemassa vähintään yksi esine, yhden lyhyen pysäyttäminen antaa väärän vastauksen. Yleisesti ottaen emme voi laskea tarkistuksen rajaa.

Equality.word\_ok Spectrum.lean 109

Ohjelman kirjoittaminen kyllä tai ei loogisena lauseena säilyttää vastauksen.

Equality.yes\_branch Spectrum.lean 112

Kun ehto pitää, tarvitsemme vain ensimmäisen kahden vastauksen.

Equality.no\_branch Spectrum.lean 117

Kun ehto epäonnistuu, tarvitsemme vain toisen vastauksen.

## 42

**Mitkä kysymykset ovat kielen ulkopuolella?**

Käytämme vain ensimmäisen asteen logiikkaa, tasa-arvoa ja muuttujia, joilla ei ole mitään merkitystä. Nimien, värien tai sukupuolten lisääminen vaatii uutta tutkimusta.

Equality.profile\_correct Spectrum.lean 126

Käännä vastaukset jokaiseen laskemaan kysymyksiin. Jokaisen valitun rajan ylittävän laskun osalta käytetään lopullista vastausta uudelleen.

Equality.profile\_depth Spectrum.lean 140

Laskelmaa koskevat kysymykset pysyvät pesimisen valitussa rajoituksessa.

Equality.sizes\_only Spectrum.lean 153

Vain tasa-arvoisessa kielessä jokainen lause, jossa ei ole avoimia muuttujia, voidaan korvata laskuyn liittyvien kynnysten yhdistelmällä. Tämä toimii rajoitettuissa ja loputtomissa alueissa.

Equality.spectra Spectrum.lean 165

Luetteloikaa jokaisen koon totuusarvot nollasta alkaen. Lauseet, joissa käytetään vain tasa-arvoa, ilmaisevat tarkalleen luetteloita, jotka lopulta lakkaavat muuttumasta.

Equality.formula\_fixed Spectrum.lean 189

Kun jäljellä on vain yksi paikka kohteen tunnistamiseen eikä muita nimiä tai sukulaisia, kaiken uudelleennimittäminen säilyttää tuomion.

Equality. formulas\_cannot\_name Spectrum.lean 193

Jos tällainen kaava valitsee tarkalleen yhden kohteen, ei voi olla aluksi kahta erillistä esineitä.

Equality.no\_parity Spectrum.lean 197

Yksikään lause, jossa käytetään vain tasa-arvoa, ei voi testata, onko koko parillinen jokaiselle positiiviselle rajalliselle kokoon.

Equality.nat\_room Spectrum.lean 205

Vaikka määrittäisimme kuinka monta paikkaa, on olemassa tarpeeksi erilaisia luonnollisia lukuja niiden täyttämiseksi.

Equality.no\_finiteness Spectrum.lean 209

Jokainen lause, joka käyttää vain yhtälöä ja joka pitää paikkansa jokaisessa rajallisessa ei-tyhjässä kentässä, pitää paikkansa myös kaikkien luonnollisten lukujen äärettömässä kentässä.

## 43

**Täällä ja kaikkialla**

Tarve on aina suhteessa mahdollisuuksiin, jotka myönnämme. Täältä löytämällä ei saa oikeutta olettaa, että jokainen tapaus on tyhjä.

Possibility.unavoidable Possibility.lean 21

Kun jokainen asia on pakko tulla yhdessä kaiken, mitä se tarvitsee, tapaus on ei-nollaton juuri silloin, kun yhteinen lähde on läsnä.

Possibility.necessary\_iff Possibility.lean 25

Kun kaikkia riippuvuuksia kunnioitetaan, yhteinen lähde on läsnä jokaisessa tapauksessa juuri silloin, kun jokainen tapaus on tyhjätön.

Possibility. one\_necessary\_source Possibility.lean 30

Yhdistetään kolme sääntöä yhteiseen lähteeseen, - jokaisessa maailmassa on kaksi ehtoa. Jokainen maailma on ei-tyhjä ja sisältää sen jäsenet tarvitsevat. Sitten yksi ainutlaatuinen lähde on läsnä kaikkialla.

Possibility. path\_characterization Possibility.lean 42

Jokaisessa luettelossa, joka kunnioittaa riippuvuuksia ja sisältää A:n, on oltava B:n tarkasti, kun voimme seurata riippuvuuksia A:sta B:hen.

Possibility. robust\_necessity Possibility.lean 46

Kaikkien riippuvuuksia koskevien ei-tyhjien luetteloiden joukossa yhteinen lähde on yksinään välttämätön jokaiselle luettelolle.

Possibility. no\_modal\_shortcut Possibility.lean 59

Vaikka tässä olisi jotain ja ainutlaatuinen lähde kaaviossa, yksi tyhjä lista sulkee pois mahdollisuuden, että jokin olisi kaikkialla.

Possibility.shifting Possibility.lean 69

A ja B vuorottelevat. Joku on aina läsnä, mutta kukaan ei ole läsnä joka kerta.

Possibility. common\_by\_omission Possibility.lean 82

Oletetaan, ettei lista ole tyhjä, voimme yhdistää puutteet mistä tahansa kahdesta listasta, ja yksi lista on lopullinen. Vähintään yksi henkilö ei koskaan ole poissa.

Possibility.endless\_loss Possibility.lean 106

Jatka lukujen luettelon lähtökohdan nostamista. Jokainen lista on ei-tyhjä, ja voimme edelleen kaventaa sitä. Lopulta jokainen kokonaisluku putoaa.

Possibility. indistinguishable\_doubles Possibility.lean 114

Kaksi ihmistä voi aina esiintyä yhdessä, vaikka kaikki säännöt olisivat voimassa. Vain jatkuva läsnäolo jättää ainutlaatuisuuden auki.

## 44

**Jos ihmiset ovat läsnä yhdessä, miksi heidän lukumääränsä on yhä epävarma?**

Jos listaa rajoitetaan mahdollisimman paljon, niin se osoittaa vain, että kaikki jäljellä olevat ovat aina läsnä. Meidän täytyy silti kysyä, voidaanko mitään kahta erottaa toisistaan.

Presence.minimum Presence.lean 23

Jos voimme yhdistää poissaoloja ja saada yhden lopullisen listan, - jokin lista sisältää täsmälleen ne ihmiset, jotka ovat aina läsnä.

Presence.iff\_minimum Presence.lean 49

Kun meillä on yksi rajallinen luettelo, voimme yhdistää kaksi poissaolojen joukkoa täsmälleen silloin, kun luettelo sisältää kaikki ja vain aina läsnä olevat ihmiset.

Presence.unique\_pattern Presence.lean 55

Luetteloissa olevat edellytykset takaavat, että vähintään yksi henkilö on aina läsnä. Kaikilla tällaisilla ihmisillä on yhteinen ulkonäkömalli.

Presence.unique\_bearer Presence.lean 61

Kun vaaditaan luettelo, joka erottaa erilliset henkilöt toisistaan, se takaa, että vain yksi henkilö on aina läsnä.

Presence.joint\_room Presence.lean 72

Esimerkissä, jossa yksi henkilö on valinnainen ja kaikki muut ovat aina läsnä, voimme säilyttää puutteet kahdesta luettelosta kerralla.

Presence.necessary\_room Presence.lean 80

Tässä esimerkissä kaikki paitsi valinnainen henkilö ovat aina läsnä.

Presence.mem\_enum Presence.lean 92

Luotamme luettelon joka sisältää kaikki määritetyn alueen numerot.

Presence.any\_size Presence.lean 103

Mikä tahansa positiivinen kokonaisluku voi olla tarkka määrä ihmisiä, jotka ovat aina läsnä. Vaikka luettelot vaihtelevat, näillä ihmisillä voi olla yhteinen ulkonäkö.

## 45

**Miten yksilölliset riippuvuudet muodostavat polun?**

Seuraamme nuolien kautta tuloksia takaisin ehtoihin. Jokaisen polun päättyminen, oksien yhdistyminen ja kaavion yhdistäminen ratkaisevat eri ongelmat.

Path.one Dependence.lean 20

Yksittäinen suora riippuvuus on jo riippuvuuden polku.

Path.append Dependence.lean 22

Jos pääset A:han ja sitten A:sta B:hen, niin kahden polun yhdistäminen vie sinut B:hen.

Path.along Dependence.lean 27

Jokaisen reunan varrella säilyvä ominaisuus säilyy aina lopullisen polun toiseen päähän saakka.

Ground.pinned Dependence.lean 56

Palaaminen takaisin pisteestä, jolla ei ole edeltäviä edellytyksiä, vie meidät vain siihen pisteeseen itseensä.

Ground.bound Dependence.lean 61

Jos kaikki taaksepäin suuntautuva etsintä loppuu, voimme päästä mistä tahansa pisteestä yhteen ilman muita edellytyksiä.

Ground.normal Dependence.lean 72

Jos kaikki taaksepäin suuntautuvat etsinnät päättyvät ja kaikki haarukat voivat yhdistyä, pääsemme vain yhteen lopulliseen lähtökohtaan tietystä paikasta.

Ground.transport Dependence.lean 90

Jos kaikki taaksepäin suuntautuvat etsimykset päättyvät ja oksat voivat yhdistyä, kaksi pistettä, jotka ovat yhteydessä toisiinsa, kun emme huomioi nuolen suuntauksia, johtavat takaisin samaan lopulliseen lähtökohtaan.

Ground.one\_source Dependence.lean 100

Tyhjä ei-tyhjä verkko, jokaisen taaksepäin suuntautuvan hakun lopettaminen, uudelleen yhdistettävät haarat ja yhteinen kaavio takaavat yhteisen yhteisen lähteen.

Forks.without\_contact Forks.lean 11

Pitäkää lopetus ja haarukoiden sääntö, mutta sallikaa kaksi erillistä pistettä. Voimme menettää yhteisen lähteen.

Forks.without\_join Forks.lean 28

Pidä yhteys ja lopetus, mutta anna yhden asian riippua kahdesta toisiinsa liittyvästä olosuhteesta. Jälleen voimme menettää yhteisen lähteen.

## 46

**\- Onko lähteen olemassaolo estävä jäljitys ikuisesti?**

On eri asia päästä lopulta samaan paikkaan kuin saada kaikki polut päättymään.

Ground.near\_forward Dependence.lean 106

Kaikki reitti, jota voimme seurata viivojen mukaan, pysyy avoimena, kun poistamme ohjeet.

Ground.near\_backward Dependence.lean 111

Poista ohjeet, niin voimme myös kulkea reittiä pitkin nuolia taaksepäin.

Ground.conditions Dependence.lean 116

Yhteisen lähteen ollessa olemassa ei ole erillisiä osia. Jokaisen haarukan oksat voivat kohdata lähteessä.

Ground.exact Dependence.lean 122

Ei-tyhjässä verkossa, jossa kaikki taaksepäin suuntautuva hakemus päättyy, yhteinen yhteinen lähde on sama kuin jokaisen haara-alueen yhteys, joka voi liittyä uudelleen.

Ground.unique\_primitive Dependence.lean 126

Kun meillä on yhteinen lähde ilman edellytyksiä, kaaviossa ei ole toista itsenäistä lähtökohtaa.

Ground.rank Dependence.lean 129

Jos luonnonumeroilla merkitty taso pienenee jokaisella taaksepäin käymällä askeleella, etsintä on lopetettava.

Forks.without\_stop Forks.lean 51

Jokainen numero riippuu suuremmasta. Diagrammi on yhdistetty ja oksat voivat kohdata, mutta emme koskaan pääse lähtökohtaan.

Forks. termination\_not\_required Forks.lean 76

Jokaisessa vaiheessa voimme mennä suoraan nollaan tai jatkaa suurempaan lukuun. On yhä olemassa ainutlaatuinen yhteinen lähde, mutta jotkin polut eivät lopu koskaan.

## 47

**Mitä voimme oppia näistä muistiinpanoista?**

Vastauksen löytäminen vaatii vain kirjeenvaihtoa. Se jättää avoimeksi sen, onko kukaan oppinut käyttämään sitä tai pystyy hallitsemaan sen lopputulosta.

Info.readable\_iff Information.lean 35

Voimme etsiä vastauksen pelkästään signaalista, kun vastaus on sama missä tahansa kahdessa tilanteessa, jotka antavat kyseisen signaalin.

Info.complete\_iff Information.lean 45

Signaali vastaa kaikkiin kokeisiin liittyviin kyllä-tai-ei -kysymyksiin, jos ja vain jos erilliset kokeet antavat aina erilliset signaalit.

Info.propagate Information.lean 54

Oletetaan, että on olemassa yksi yhteinen lähde, jokaista taaksepäin suuntautuvaa hakua ja syöttötietoja, jotka määrittävät jatkotulokset. Samanlaiset tiedot lähteessä antavat sitten samanlaiset tiedot koko verkossa.

Info.source\_criterion Information.lean 63

Tässä deterministisessä verkossa lähde voi erottaa kaikki kokeet täsmälleen silloin, kun koko verkoston tiedot yhdessä voivat erottaa ne.

Info.first\_difference Information.lean 71

Jos verkko muuttuu ja syöttötiedot määrittävät jatkokäyttöön liittyvät tulokset, vain lähde voi muuttua, kun taas kaikki sen suorat syöttötiedot pysyvät kiinteinä.

Info.frozen Information.lean 83

Kun syöttömääräys määrittää jatkokehityksen tulokset ja kaikki taaksepäin suuntautuva hakemus päättyy, yhteisen lähteen korjaaminen korjaa koko verkon.

Info.powers Information.lean 87

Jos signaali erottaa kaikki tapaukset toisistaan, sen mahdollinen asettaminen mihin tahansa mahdolliseen arvoon vastaa mahdollisuutta toteuttaa mikä tahansa tapauksen saavutettavissa oleva kuvaus.

Info.signal\_not\_control Information.lean 96

Sama näyttö erottaa kaksi tilannetta. Yksi ohjain voi valita molemmat ja toinen vain yhden. Eron näkeminen ei takaa valvontaa.

Info.internal\_limit Information.lean 106

Jos jokainen osavaltio voi koodaa vain yhden kysymyksen, ainakin yksi kyllä-tai-ei-kysymys osavaltioista puuttuu listalta.

Info.two\_laws Information.lean 118

Kaksi pistettä, joilla on yksi yksipuoleinen riippuvuus, täyttää kaikki kolme ehtoa. Reitit päättyvät, oksat voivat liittyä yhteen ja kaavio on yhdistetty.

Info.need\_local\_law Information.lean 129

Kun ketjun loppupää saa muuttua itsenäisesti, alku voi pysyä koko ajan samana ja kaikki merkinnät yhdessä voivat silti erottaa tilanteet toisistaan.

## 48

**Miten voimme yhdistää kaksi nimeä?**

Ensin tarvitaan johdonmukaisia johtolankoja. Lue jokainen sama henkilö - molempiin suuntiin ja seuraa linkkejä ketjun varrella.

Names.rev Names.lean 25

Jos ketju johdattaa A:sta B:hen, se johtaa myös B:stä A:hun.

Names.trans Names.lean 30

Jos todisteet yhdistävät A:n ja B:n samaksi henkilöksi, ja yhdistävät myös B:n ja C:n samalla tavalla, niin se yhdistää A:n ja C: n.

Names.same Names.lean 32

Jos kaikki vihjeet ovat luotettavia, ketju tunnistaa yhden henkilön.

Names.conflict Names.lean 40

Jos luotettava asiakirja sanoo, että kahden eri ryhmän nimet viittaavat eri ihmisiin, näiden ryhmien ihmisten täytyy olla erilaisia.

Names.card Names.lean 48

Kaksi nimeä yhdistetään saman henkilön linkkeillä juuri silloin, kun molemmista saatujen nimien luettelot ovat identtisiä.

Names.faithful Names.lean 55

Voimme määrittää eri henkilön jokaiselle nimiryhmälle - ja täyttää kaikki johtolangat.

Names.consistent Names.lean 59

Kaikkien nimien osoittaminen ihmisille on mahdollista juuri silloin, kun yksittäisiä eri nimisiä pareja ei ole yhdistetty myös saman henkilön linkkeillä.

Names.equality Names.lean 65

Jos johdonmukaiset vihjeet ovat olemassa, eikä ihmisten lukumäärää ole rajoitettu, - kahden nimen täytyy viitata samaan henkilöön vain, jos ne yhdistävät ketju vihjeitä samasta henkilöstä.

## 49

**Milloin voimme sulkea toisen henkilön pois?**

Voimmeko yhdistää kaksi nimeä? Verrataan vastaavaa kysymystä verkossa. Jos kaikki joutuvat käymään läpi yhden henkilön, - suljeeko se pois muut menestyksekkäät joukkueet?

Names.fuse Names.lean 71

Kun siirrämme Bs-numeron As:iin, molemmilla on sama luku.

Names.changed Names.lean 73

Kun yhdistämme vain kaksi ryhmää numeroita, kaikki aiemmin erilliset numerot, jotka tulevat tasa-arvoisiksi, täytyy tulla näistä kahdesta ryhmästä.

Names.can\_merge Names.lean 82

Jos ei ole mitään vihjeitä siitä, että nämä kaksi ryhmää ovat eri ihmisiä, - heitä kohdellaan kuin yhtä henkilöä, joka täsmää jokaiseen tunnettuun tilaan.

Names.inequality Names.lean 92

Jos johdonmukaiset vihjeet ovat olemassa, kahden nimen täytyy viitata eri ihmisiin, jos ja vain jos ainakin yksi vihje kahden ryhmän välillä sanoo, että ihmiset ovat erilaisia.

Names.undecided Names.lean 98

Koska ketju ei ole sama henkilö eikä todisteita eri ihmisistä, voimme järjestää yhden tapauksen yhdellä ja toisen kahdella.

Names.elimination Names.lean 104

Jos listalla on kaikki, ja olemme sulkeneet pois kaikki muut ehdokkaat, voimme tunnistaa sen, joka on jäljellä.

Network.aligns Network.lean 10

Kokeiluverkossa henkilö, joka päättää, kattaako ryhmä kaikki reitit, on juuri se henkilö, jonka kautta kaikkien julkiseen terminaaliin suuntautuvien reittien on kulkeuduttava.

Network.one Network.lean 24

Merkitse molemmat terminaalit ihmisiksi. On vain yksi henkilö, jonka kautta kaikki reitit kulkevat.

Network.both\_teams Network.lean 36

Että yksi henkilö voi kattaa kaikki reitit. Muutkin voivat onnistua, jos ne peittävät molemmat terminaalit.

Network.weaker Network.lean 44

Vaikka jokaisella reitillä olisi vain yksi henkilö, molemmat joukkueet voivat onnistua. Näiden kahden vaatimuksen vahvuus eroaa toisistaan.

## 50

**Mistä kohtaa jokainen reitti kulkee?**

Määritä, mitkä kohdat voidaan käyttää polun varrella. Jos reitti kulkee alueen läpi, voimme tutkia, mitkä pisteet kullakin reittillä tarvitaan.

Route.start Routes.lean 19

Alue, joka mahdollistaa täydellisen reitin, on sisällettävä sen lähtökohta.

Route.last Routes.lean 24

Alueella, joka mahdollistaa täydellisen reitin, on oltava myös sen määränpiste.

Route.relax Routes.lean 29

Laajennetaan aluetta, ja kaikki aiemmin avatut reitit pysyvät avoinna.

Route.prepend Routes.lean 34

Lisää yksi askel eteenpäin ja lisää uusi lähtökohta alueelle pitemmän reitin tekemiseksi.

Route.append Routes.lean 38

Kaksi polkua, jotka kohtaavat toisiaan samassa alueella, muodostavat myös polun kyseisessä alueella.

Route.plain Routes.lean 43

Poistakaa rajoitukset - ja kaikki aiemmin avatut reitit pysyvät avoinna.

Route.paths Routes.lean 48

Jos polku on olemassa, voimme seurata sitä, kun kaikki pisteet ovat sallittuja.

Route.tails Routes.lean 53

Jokaisesta sallitusta reitistä lähtevästä kohdasta voimme jatkaa matkaa alkuperäiseen määränpäänsä.

Route.trim Routes.lean 58

Jos poistetaan pisteitä, joihin ei ole pääsyä aikaisemmasta lähtöpaikasta, tämä reitin osa nykyisen lähtöpaikan kautta säilyy.

RouteOrder.closed Routes.lean 71

Jos askel askeleelta taaksepäin kulkeminen on loputtava, niin ei edes askel askeleelta takaisin kulkeminen voi jatkua ikuisesti.

RouteOrder.lower\_of\_ne Routes.lean 80

A-pisteestä B-pisteeseen pääseminen vaatii ainakin yhden askeleen.

RouteOrder.no\_loop Routes.lean 85

Jos kaikki taaksepäin suuntautuva etsiminen päättyy, - mikään positiivinen määrä askeleita ei vie meitä takaisin samaan paikkaan.

## 51

**Millä järjestyksellä meidän on läpäistävä nämä kohdat?**

Jäljitämme viestin vastaanottajalta lähteeseen. Jos jokainen tie B:stä takaisin kulkee C:n läpi, C on lähempänä lähteitä kuin B tai on B itse.

RouteOrder.antisym Routes.lean 89

Oletetaan, että kaikki takaa-ajavat etsinnät lopetetaan. Jos voimme jäljittää A:n takaisin B:hen ja B:n takaisin A:hen, niiden on oltava samassa paikassa.

RouteOrder.minimal Routes.lean 95

Kun kaikki taaksepäin tapahtuva hakemus päättyy, jokaisella ei-tyhjällä ehdokkaiden joukolla on ainakin yksi, josta voimme jäljittää takaisin, ettei ole muita ehdokkaita.

RouteOrder.self Routes.lean 108

Jokainen reitti, joka alkaa jostain pisteestä, sisältää sen pisteen.

RouteOrder.endpt Routes.lean 109

Kaikki tietylle määränpäälle suunnatut reitit sisältävät kyseisen määränpään.

RouteOrder.transfer Routes.lean 111

Jos vaadittu piste eroaa lähtökohdasta, se on välttämätöntä minkä tahansa ensimmäisen vaiheen jälkeen.

RouteOrder.below Routes.lean 114

Jos pääsemme lähteeseen, voimme myös tavoittaa kaikki pisteet, jotka ovat kaikkialla tiellä sinne.

RouteOrder.comesAfter Routes.lean 117

Jokainen polku lähteeseen kulkee A:n kautta. Jokainen polku A:sta lähteeseen kulkee B:n kautta. Joten alkuperäisen polun täytyy kulkea myös B:n kautta.

RouteOrder.if\_children Routes.lean 120

Jos jokin kohta on väistämätön jokaisen mahdollisen ensimmäisen askeleen jälkeen, ennen kuin pääsemme lähteeseen, se on jo väistämätön.

RouteOrder.compare Routes.lean 127

Jokaisella reitillä tietystä paikasta lähteeseen on pisteet järjestyksessä. Ainakin yksi näistä kahdesta on jokaisella reitillä toisesta lähteeseen.

RouteOrder.nearest Routes.lean 142

Voimme valita mistä tahansa ei-tyhjästä ryhmästä yhteisiä väistämättömiä pisteitä lähimpänä lähteitä. Kaikkien muiden on mentävä sen läpi lähteen luo.

## 52

**Milloin kahdenkeskiset kokoukset merkitsevät sitä, että koko ajan on läsnä yksi henkilö?**

Lasketaan vain ne pisteet, jotka on merkitty etukäteen ihmisiksi. Reitit voivat jakaa koneen ilman, että he jakavat yhden henkilön.

Bottleneck.flip Bottleneck.lean 25

Jos A:sta ja B:stä lähtevät reitit jakavat väistämättömän pisteen, A:n ja B:n vaihtaminen säilyttää sen.

Bottleneck.backwards Bottleneck.lean 29

Jos kahden polun merkkejä ei päällekkäisillä ole, polut vaihdetaan niin, että ne jäävät erillään.

Bottleneck.consolidate Bottleneck.lean 35

Oletetaan, että jokaisella mahdollisella seuraavalla askeleella on sama väistämätön henkilö kuin toisella puolella. Löydämme yhden henkilön, jonka molempien on jo läpäistävä.

Bottleneck.advance Bottleneck.lean 48

Jos osapuolella ei ole yhteistä henkilöä, joka on väistämätön, se voi ottaa ainakin askeleen taaksepäin ja pitää omaisuuden.

Bottleneck.lift Bottleneck.lean 55

Oletetaan, että kaksi reittiä ei ole yhteisiä. Jos haluamaamme pisteen ei ole yhteistä toiselle reitille, voimme turvallisesti lisätä sen askeleen.

Bottleneck.base Bottleneck.lean 63

Kun toinen pää on jo lähde, eikä molemmilla puolilla ole yhteistä ihmistä, voimme valita kaksi reittiä, joilla ei ole yhteistä ihmistä.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Jos kaikki takaa-ajavat etsinnät päättyvät, - kahdella puolella, joilla ei ole yhteistä ihmistä, - on täydelliset reitit, joilla ei ole yhtään yhteistä ihmistä.

Bottleneck.pair\_iff Bottleneck.lean 92

Jokaisella reitillä on sama henkilö, kun kummallakin puolella on yksi henkilö, jota ei voi välttää.

Bottleneck.common Bottleneck.lean 113

Jos lähteestä ja vastaanottajasta on kyse, oletetaan, että kaikki taaksepäin suuntautuvat hakut päättyvät ja jokainen täydellinen reittipari jakaa henkilön. Jokaisella reitillä on yksi lähimpänä lähteitä.

Bottleneck.from\_gate Bottleneck.lean 130

Jos jokaisella reitillä on yksi henkilö, kaksi reittiä tapaa hänet.

Bottleneck.criterion Bottleneck.lean 133

Verkosto-olosuhteissamme, testataan, onko jokaisella reittipareilla yhteinen henkilö, - sama kuin testataan lähimpänä lähteen olevaa yhteistä viestiä.

Bottleneck.failure Bottleneck.lean 139

Jos jokaisella reitillä ei ole ketään, voimme valita kaksi reittiä, joilla ei ole ketään.

## 53

**Jäljitämme vastaanottamamme tiedon eroja lähettäjään.**

Laita kaikki vastaanottajien viestit yhteen. Jos syöttömäärät määrittävät tuotot, tuotosten ero johtaa takaisin ylävirran eroon.

Transmission.trace\_change Transmission.lean 22

Verkossa, jossa syöttömäärät määrittävät lopputulokset, eri tiedot vastaanottajan kohdalla antavat meille mahdollisuuden jäljittää eroja aina lähteeseen asti.

Transmission. carries\_difference Transmission.lean 40

Jos jatkokäyttöön liittyvät tiedot erottavat kaksi koetta toisistaan, on jokaisen väistämättömän aseman tiedot erottettava myös nämä kaksi koetta toisistaen.

Transmission.clarity Transmission.lean 46

Jos vastaanotettujen tietojen perusteella voidaan erottaa kaikki tapaukset, jokaisen reitin yhteinen tietue erottaa myös kaikki.

Transmission.source\_clear Transmission.lean 54

Jos vastaanotetut tiedot erottavat kaikki tapaukset, myös lähteen tiedot erottavat ne kaikki.

Transmission.read\_together Transmission.lean 58

Näissä olosuhteissa lähde ja jaettu viesti voivat vastata samoihin kyllä-tai-ei -kysymyksiin tutkimuksista tietueistaan.

Transmission.source Transmission.lean 91

Täyden verkon olosuhteissa on olemassa yksi yhteinen lähde. Se on läsnä kaikissa tapauksissa ja sen tiedot erottavat kaikki oikeudenkäynnit.

Transmission.channel Transmission.lean 97

Tällaisen lähteen kohdalla on yksi lähin yhteinen ihmispostia jokaiselle reitille. Se on eri paikassa kuin lähde ja se erottaa yhtä monta koetta toisistaan.

Transmission.combined Transmission.lean 104

Kun nämä kaksi argumenttia yhdistetään yhteen verkkoon, yksilöidään sekä yhteinen lähde että siihen lähin yhteinen lähde.

Transmission.no\_visibility Transmission.lean 111

Jos jatkokäsikirjoitusten avulla ei voida erottaa kaikkia kokeita, voimme antaa esimerkin, jossa lähde erottaa kokeita, joita väistämätön postilaite ei voi erottaa.

## 54

**Yhdistämällä listan äärettömän monilta ihmisiltä**

Aloita yleisellä matemaattisella menetelmällä. Lisää yksi henkilö kerrallaan ja anna mahdollisuuden yhdistää ketjuun sisältyviä luetteloita.

Chain.le\_self Chain.lean 26

Kaikki listalla olevat kuuluvat siihen.

Chain.antisym Chain.lean 28

Jos kaksi luetteloa sisältävät toisensa, ne sisältävät samat ihmiset.

Chain.trans Chain.lean 31

Kaikki listalla A ovat listalla B. Kaikki listalla B ovat listalla C. Kaikki listalla A ovat siis listalla C.

Chain.member Chain.lean 34

Yhdistetään useiden luetteloiden henkilöt, ja jokainen alkuperäinen luettelo sisältyy yhdistettyyn.

Chain.extend Chain.lean 50

Jos lisätään valittu henkilö, kaikki ovat jo listalla.

Chain.compareWith Chain.lean 52

Vertaa mitä tahansa vaihetta siihen, joka täyttää yhden henkilön lisäämistä koskevan säännön. Toinen vaihe joko sopii siihen tai sisältää jo seuraavan vaiheen.

Chain.tight Chain.lean 72

Jokainen askel täyttää yhden henkilön aseman säännön.

Chain.tower Chain.lean 102

Määritetyllä tavalla kasvatettuja luetteloita voidaan verrata toisiinsa. Kumman tahansa kahden välillä, toisen täytyy estää toinen.

Chain.top Chain.lean 108

Valitse uusi henkilö aina, kun joku puuttuu, ja sallitaan sisäkkäisten luetteloiden yhdistäminen. Voimme lopulta ottaa kaikki mukaan.

Chain.induction Chain.lean 120

Oletetaan, että ominaisuus pitää tyhjään luetteloon, säilyy lisätessä mitä tahansa henkilöä ja säilyy yhdistämällä pesitettyjä luetteloita. Sitten se pitää paikkansa kaikkien listalla.

## 55

**Mitä kolme äänestyskäytäntöä merkitsevät yhdessä?**

Lisää "kyllä"-äänestyksiä ei voi vahingoittaa. Jos kaikki äänet peruutetaan, tulos muuttuu. Jos lasketaan rivit ja sarakkeet ensin, saadaan sama vastaus jokaisesta neliötaulukosta.

Selection.endpoints Selection.lean 31

Jos enemmän kyllä-ääntä ei haittaa, ja kaikkien äänten peruuttaminen muuttaa lopputulosta, yksimielinen hylkääminen häviää ja yksimielinen hyväksyminen voittaa.

Selection.exclusive Selection.lean 36

Näiden kahden säännön mukaan kaksi ryhmää, joilla ei ole yhteisiä jäseniä, eivät voi tehdä ehdotusta kummallakaan omin avuin.

Selection.no\_split Selection.lean 40

Kun kaikki kolme äänestysperiaatetta pitää, kaksi joukkuetta, jotka häviävät erikseen, häviävät myös yhdessä.

Selection.chain\_limit Selection.lean 68

Ota ketju, jossa on kaikkiaan menetysjoukkueita. Kolme sääntöä takaavat, että jopa yhdistetty joukkue häviää.

Selection.single Selection.lean 86

Vaikka äänestäjiä olisi äärettömän paljon, kolmea sääntöä takaa, että joku voi hyväksyä ehdotuksen yhdellä äänellä.

Selection.individual Selection.lean 95

Oletetaan, että useampi "kyllä" ei haittaa, ja jokaisen äänen peruuttaminen muuttaa tuloksen. Jos yksi henkilö voi voittaa yksin, ehdotuksen on häviettävä ilman häntä.

Selection.identity Selection.lean 106

Jos jokaisen äänestyksen tulos vastaa aina sekä A:n että B:n ääntä, A:n ja B:n on oltava sama henkilö.

Selection.exactly\_one Selection.lean 109

Yhdessä nämä kolme sääntöä antavat ainutlaatuisen päättävän äänestäjän. Tulos on aina samaa kuin vastaus.

Selection.point\_laws Selection.lean 114

Kun valitsee yhden päättävän äänestäjän etukäteen ja ottaa hänen vastauksensa tulokseksi, kaikki kolme sääntöä täyttyvät.

Selection.as\_point Selection.lean 117

Jos sääntö on yhden henkilön äänen kanssa samaa mieltä jokaisessa äänestyksessä, se toimii samalla tavalla kuin äänestyksen suoraan lukeminen.

Selection.characterization Selection.lean 122

Kolme äänestysehtoa yhdessä vastaavat sitä, että äänestäjä on yksi, jonka ääni ratkaisee aina lopputuloksen.

Selection.no\_anonymous Selection.lean 132

Kun on kaksi eri henkilöä, emme voi pitää kaikkia kolmea ehtoa ja myös vaatia, että kahden äänen vaihtaminen ei koskaan muuta tulosta.

## 56

**Mitä muutoksia voi tapahtua, jos yhden säännön poistaa?**

Tarkista kolme ehtoa pienillä esimerkeillä. Kysy sitten erikseen, voiko kaikkia auttaa yhdessä ja jokaista henkilöä erikseen.

Choices.more\_mono Choices.lean 19

Kun kolme äänestäjää on jo äänestäneet, yksi lisää ei voi aiheuttaa tappiota.

Choices.more\_dual Choices.lean 25

Jos kaikki kolme äänestystä käännetään, myös enemmistöäänestys kääntyy.

Choices.table\_result Choices.lean 33

Samassa kolmihenkisessä pöydässä, - rivin enemmistö ensin voittaa ja sarakkeen enemmistö ensin häviää.

Choices.without\_exchange Choices.lean 36

Enemmistöäänestys kolmen joukossa täyttää kaksi ensimmäistä sääntöä. Ilman rivillä ja sarakkeilla olevaa sääntöä, yhden henkilön ei tarvitse päättää lopputuloksesta.

Choices.without\_dual Choices.lean 46

Yksi kyllä-äänestys riittää. Enemmän kyllä-ääntä ei voi vahingoittaa ja rivit ja sarakkeet ovat samaa mieltä, mutta kaikkien äänten kääntäminen voi pitää tuloksen muuttumattomana. Kukaan äänestäjä ei tarvitse päättää siitä.

Choices.without\_mono Choices.lean 62

Äänestys on aina toisin kuin äänestys. Tämä kunnioittaa äänten kääntymistä ja laskentajärjestystä, mutta lisää kyllä-ääntä voi satuttaa. Sääntö ei kopioi kenenkään ääntä.

Choices.common Choices.lean 82

Oletetaan, että kaikkien menestys seuraa kolmea sääntöä, eikä yksittäisellä edunsaajalla ole kahta erillistä menestysryhmää. Yksi ja sama henkilö päättää sitten kunkin edunsaajan menestyksestä.

Choices. joint\_can\_hide\_backups Choices.lean 99

Vaikka kaikkien yhteinen menestys riippuu yhdestä henkilöstä, tietylle edunsaajalle voi olla muita avustajia. Tarkista "kaikki yhdessä" ja "jokainen henkilö" erikseen.

## 57

**Ketä kohtaamme jokaisella polulla?**

Joukkue menestyy, kun jokainen täydellinen reitti täyttää ainakin yhden ryhmän jäsenen.

Cuts.increasing Cuts.lean 23

Kun ryhmä kattaa kaikki tartuntareitit, lisäämällä ihmisiä kaikki reitit ovat katettuina.

Cuts.presence Cuts.lean 28

Kun saaja on saatavilla, joku voi kattaa jokaisen reitin yksinään - täsmälleen samalla hetkellä, kun hän on jokaisella reitillä.

Cuts.all\_or\_none Cuts.lean 40

Jos joukkue epäonnistuu, jäljellä olevien ihmisten on onnistuttava. Tämä edellytys vastaa sitä, että jokaisen reitin pari jakaa henkilön.

Cuts.sole Cuts.lean 61

Kaikki paitsi tietyt ihmiset epäonnistuvat, kun reitti ei kohtaa muita lähettilöitä.

Cuts.exact\_person Cuts.lean 76

Tiimin menestys riippuu vain siitä, liittyykö tietty henkilö juuri siihen aikaan, jolloin jokainen reitti kohtaa kyseisen henkilön ja ainakin yksi reitti kohtaa vain tämän henkilön.

Cuts.dual\_point Cuts.lean 89

Verkossa, jossa jäljitys taaksepäin päättyy aina, jokaisen jakson yksi puoli onnistuu vain, jos joku on jokaisella reitillä ja on ainoa henkilö vähintään yhdellä reitillä.

Cuts.coincide Cuts.lean 103

Jos yksi osapuoli voittaa jokaisessa jakelussa, kaikki kolme äänestysehtoa ovat voimassa.

Cuts.no\_second Cuts.lean 111

Jos yksi osapuoli onnistuu jokaisessa jakelussa, kaksi erillistä ihmistä ei voi kulkea kaikkia reittejä yksin.

## 58

**On mahdollista auttaa ja on halukas auttamaan**

Voit käyttää kuponkia kahdella tavalla. Ensin määritä, mitä voidaan tehdä ja mitä se maksaa. Vertaa sitten eri pisteytysten valintoja.

Gift.singles Gift.lean 23

Jos nimillä ei ole merkitystä pisteen kannalta, kahden sellaisen tuloksen, joista hyötyy vain yksi henkilö, tulisi olla samat pisteet.

Gift.strict\_iff Gift.lean 31

Oletetaan, että kaikki yksittäiset vastaanottajat lasketaan yhtä paljon ja yhden henkilön auttaminen parantaa tulosta. Vaihtoehto on parempi kuin auttaa yhtä ihmistä, kun se auttaa ainakin kahta.

Gift.capacity Gift.lean 57

Äänestyssääntöjen mukaan, jos jokaisella henkilöllä ei ole itsenäistä varapalvelujoukkoa, vain yksi osallistuja voi tuoda menestyksen kaikille yksin ja jokaisen menestyksekkään joukkueen tarvitsee häntä.

Gift.outcome Gift.lean 74

Jos avainosaaja voi hyödyttää kaikkia yksinään ja päättää luopua omasta osuudestaan, juuri muut ihmiset hyötyvät.

Gift.offered Gift.lean 78

Näiden kykyjen ja pisteytysten oletusten alla on ainutlaatuinen avainhenkilö, joka voi siirtää heidän hyödynsä muille. Tulos paranee, kun ainakin kaksi muuta hyötyy.

Gift.still\_more Gift.lean 90

Jos tietty henkilö saa ylimääräisiä pisteitä, voidaan säilyttää sääntö, jonka mukaan kaikkien nykyisten saajien pitäminen ja yhden lisääminen parantaa tulosta.

Gift.reversal Gift.lean 101

Kun lisäpiste annetaan vain itselle, voidaan korvata etuus, mutta samalla arvostetaan jokaista ylimääräistä vastaanottajaa.

Roster.sample Roster.lean 10

Tarvittavan määrän eri objekteja luettelossa voidaan sovittaa kullekin annetun lukumäärän merkeistä eri objektiin.

Roster.expand Roster.lean 25

Jos voimme yhdistää jokaisen henkilön A:sta toisen henkilön kanssa B:ssä, B:ssä on tilaa ainakin yhtä monelle kuin A:ssa.

Roster.capacity\_of Roster.lean 29

Jos jokainen mahtuu rajalliseen joukkoon eri paikkoja, - on olemassa tarkka määrä. Voimme luetella vain noin monta ihmistä.

Roster.finite\_score Roster.lean 41

Jokaiselle rajalliselle väestölle on pisteytysmenetelmä, joka jättää huomiotta nimet ja palkinnot, kun autetaan yhtä ihmistä lisää pitämällä kaikki aikaisemmat vastaanottajia.

Roster.test\_case Roster.lean 81

Anna kolmelle henkilölle samat vaihtoehdot kupongin lunastamiseen. Kaksi eri tapaa arvioida lisäsaajan arvoa voi silti olla eri mieltä siitä, että hän luopuu kuponkista.

## 59

**Viestin ajoitus ja lähettäjän elinaika**

Kaksi tutkimusta on samankaltaisia aikaisempia tuloksia ja erilaisia myöhempiä vastauksia. Vähävaraisessa asemassa henkilön on puhuttava henkilökohtaisesti eläessään.

History.view\_iff History.lean 54

Kaksi ennätystä sopii yhteen aikaan asti, kun ne täsmäävät joka hetki siihen aikaan tai ennen sitä.

History.causal History.lean 62

Jos syöttötiedot aina siihen asti määrittävät tulokset, koko syöttöhistoria määrittää koko tuloksen.

History.lost\_signal History.lean 68

Elävän henkilön henkilökohtaiselle puhumiseen varattuun postiin ei lähetetä viestiä sen jälkeen, kun tuo henkilö on kuollut.

History.silent History.lean 74

Jos aiemmat merkinnät ovat samat, tehtävän hoitaja on koko sen jälkeisen ajan vailla elämää eikä kukaan lähetä viestejä hänen puolestaan, tästä tehtävästä saatavat merkinnät ovat molemmissa kokeissa edelleen samat.

History.living\_window History.lean 85

Jos aikaisemmat tulokset ovat samaa mieltä, mutta uudet vastaukset ovat erilaisia, ja ero on tehtävä postissa, jossa vain elävä henkilö voi puhua henkilökohtaisesti, tämä henkilö oli elossa ainakin yhden hetken välille.

History.actual\_again History.lean 94

Yhdistä vahvistettu kuolema myöhempään hetkeen, kun sama henkilö on elossa. Tämä antaa seuraavan elämän kuoltuaan.

History.same\_bearer History.lean 101

Oletetaan, että sama väistämätön henkilö todella kuoli. Uusi vastaus, joka täyttää henkilökohtaiselle puhumiselle asetetut edellytykset, viittaa siihen, että henkilö oli elossa uudelleen tietyssä väliajassa.

History.next\_slot History.lean 110

Jos aikaväli supistuu vain seuraavaan väliaikaan, kyseinen toiminta tapahtuu kyseisessä väliajassa.

History.fresh\_origin History.lean 117

Verkossa, jossa jatkokohtaiset kohdat eivät voi muuttua ilman syytä tai nähdä tulevaisuutta, uuden vastauksen eron on heijastettava uutta eroa lähteessä.

## 60

**Ennakkoon nauhoitettujen ja suorien vastausten testaus**

Terminaali yhdistyy vain yhteen välittäjäpylväseen. Johdotuksen vaihtaminen voi jättää tuloksen muuttumattomana, - joten vain tiedot voivat johtaa meidät tunnistamaan väärän henkilön.

Relay.src Relay.lean 34

Sähköjohtoessa jokainen piste johtaa samaan lähteeseen, joka ei ole riippuvainen mistään muusta pisteestä.

Relay.graph Relay.lean 43

Tämä johdotus täyttää kolmea ehtoa. Kun jäljitetään toistensa päätteitä, oksat voivat yhdistyä uudelleen, ja koko kaavio on yhteydessä toisiinsa.

Relay.gate Relay.lean 52

Terminaaliin kytketty viestimies sijaitsee jokaisella täydellisellä reitillä.

Relay.short Relay.lean 63

Jokaiselle terminaalille voimme antaa täydellisen reitin vain kolmella kohdalla, terminaali, siihen liitetty henkilö ja lähde.

Relay.unique\_gate Relay.lean 69

Seuraa sitä lyhyintä reittiä. Kaikki reitit eivät saa olla muilla kuin terminaaliin liitetyillä viestijoukoilla.

Relay.first Relay.lean 77

Tämä on lähimpänä lähteitä oleva yhteinen sanansaattaja.

Relay.signal Relay.lean 91

Lähetetään signaali valitulla hetkellä, ja signaalirekisteri erottaa kaksi syöttöarvoa.

Relay.echo Relay.lean 96

Jos vastaanotto ei voi edeltää lähetystä ja kaksi lähetyslokkia sopivat tietyn ajan, myöhäinen toimitus ei voi aiheuttaa aikaisempaa eroa.

Relay.causalPast Relay.lean 106

Kun viesti lähetetään vastaanotolla tai ennen sitä, tämä relé-kokeilu ei käytä mitään syöttötietoa ennen sen olemassaoloa.

Relay.laws Relay.lean 117

Jos lähetys edeltää vastaanottoa tai ne tapahtuvat samanaikaisesti, releetutkimus täyttää kaikki tässä luetellut verkko-olosuhteet.

## 61

**Miten aikaero vaikuttaa arviointiin?**

Käytä 0-välittä elämää ennen kuolemaa ja 1 -välittä kuolemaa. Verrataan vain välivuorossa 2 vastaanotetun viestin selityksiä.

Relay.original Relay.lean 128

Kokeessa oleva lähde on läsnä kaikissa tapauksissa ja sen tiedot erottavat kaikki tapaukset.

Relay.channel Relay.lean 131

Väistämätön postilaite sijaitsee eri paikassa kuin lähde ja välittää tarpeeksi tietoa jokaisen tapauksen erottamiseksi toisistaan.

Relay.chosen\_iff Relay.lean 135

Henkilö on ensimmäinen välitön välittäjä, jota etsimme, jos ja vain jos yhteys todella kulkee hänen kauttaan.

Relay.timing Relay.lean 141

Tässä kokeessa uusi vastaus edellyttää lähettämistä alkuperäisen raja-ajan jälkeen ja vastaanottamista uudessa määräajassa. Nämä edellytyksetkin riittävät.

Relay.involved Relay.lean 170

Jokainen ihmispostiviesti antaa tuloksensa samaan aikaan. Vaaditaan siis, että vain elävät puhuvat, ja se vastaa vaatimusta, että kaikki nämä ihmiset ovat elossa, kun he lähettävät.

Cases.died Cases.lean 26

Kummassakin kalenterissa henkilö, jonka valitsimme, oli elossa aiemmin ja kuollut ensimmäisenä päivänä.

Cases.recovered Cases.lean 30

Näissä kalentereissa myöhemmin tapahtuva elämään palautuminen määrittää tarkalleen, elääkö valittu henkilö uudelleen.

Cases.still Cases.lean 39

Kalenterissa, jossa ei ole paluuta elämään, - se henkilö on kuollut alusta asti.

Cases.old Cases.lean 57

Ennalta tehty tallentaminen antaa henkilölle mahdollisuuden elää myöhemmin uudelleen tai pysyä ikuisesti kuolleena. Molemmat tapaukset sopivat kokeeseen.

Cases.newTrial Cases.lean 62

Vaihtoehto, jossa henkilö elää uudelleen ja antaa uuden vastauksen tuolloin, täyttää myös kaikki edellytykset.

Cases.late\_but\_old Cases.lean 67

Jos aikaisemman ilmoituksen toimittamisessa ei viivytetä, se on uusi vastaus siinä mielessä, että samankaltaisia aikaisempia ilmoituksia seuraa eri vastaukset.

## 62

**Miten etukäteen valittu käsikirjoitus toimii?**

Lähetä numero alussa. Automaattinen järjestelmä valitsee vastauksen sen avulla. Tämä rakenne sallii minkä tahansa hakukoneen ja jättää sen todellisen toteutettavuuden avoimeksi.

Archive.coding Archive.lean 38

Laitetaan yhteinen muodon merkki jokaiseen julkisuuteen, - niin voimme silti kertoa, mikä alkuperäinen sisältö oli sama.

Archive.key\_read Archive.lean 42

Anna jokaiselle kokeelle oma numero. Kun sitä lukee, se erottaa koetukset toisistaan.

Archive.read Archive.lean 47

Jos julkiset asiakirjat olivat alun perin erillisiä, niiden julkaiseminen samassa muodossa pitää ne erillisinä.

Archive.key\_iff Archive.lean 51

Tässä rakenteessa kahdella eri tutkimuksella voi olla identtinen historia lähteessä tai avainpostilla vasta ennen kuin numero lähetetään.

Archive.causal\_iff Archive.lean 67

Voimme julkaista kaikki tiedot ajoissa käyttämättä tulevaisuuden tietoa aikaisemmin, kun eri tutkimuksissa on identtisiä tuloksia ennen kuin määrä on saavutettu.

Archive.laws Archive.lean 89

Kun kokeet ovat erillisiä ja ne eivät eroa ennen kuin numero saapuu, järjestelmä täyttää kaikki verkoston vaatimukset.

Archive.role Archive.lean 99

Ennakolta sovitulla järjestelmällä on edelleen voimassa oleva yhteinen lähde ja väistämätön postilaite, joka välittää kaikki erottamiskelpoiset tiedot.

Archive.active Archive.lean 105

Jos kaikki ovat elossa, kun numero annetaan, automaattinen julkaisu noudattaa sääntöä, jonka mukaan ihmiset puhuvat henkilökohtaisesti vain eläessään.

Archive.fresh\_iff Archive.lean 112

Kun aikajärjestys on oikea, uusi ero ilmestyy juuri silloin, kun numero lähtee alkuperäisen raja-ajan jälkeen ja julkiset tiedot eroavat uudesta määräajasta.

## 63

**Kuinka kauan tarvitsemme julkisen rekisterin?**

Ilman riippumattomia rajoituksia siitä, milloin käsikirjoitus valittiin, voimme pitää jokaisen julkisessa viestissä täsmälleen samanlaiset ja silti antaa vastakkaisia tuloksia elämälle.

Archive.recordable Archive.lean 147

Oletetaan, että jokaisella kokeella on erilainen julkinen tapahtumaluettelo. Jos tunnukset saa jakaa heti alussa, luettelot voidaan lähettää sellaisinaan riippumatta siitä, tapahtuuko myöhemmin palautumista.

Archive.no\_public\_test Archive.lean 155

Salli käsikirjoituksen olla etukäteen valittu, - ja jopa minkä pituinen julkinen kirja voi sopia kahteen vastakkaiseen elämänkalenteriin. Molemmat läpäisevät verkon tarkastukset.

Archive.compatible\_live Archive.lean 163

Jotkut kertomukset, jotka eroavat toisistaan vasta myöhemmin, voivat myös tulla henkilöltä, joka on palannut elämään ja vastaa paikan päällä. Nämä täyttävät edellytykset aidosti uudelle vastaukselle.

Archive.remove\_duplicates Archive.lean 171

Käsittele identtisiä julkisia tietueita yhtenä tuloksena. Jokainen alkuperäinen tutkimus voi yhä palauttaa sen täydellisen tiedot.

Archive.nobody Archive.lean 184

Eräässä tarinassa kaksi ihmistä, toinen kuolee ja pysyy kuolleena, kun taas toinen pysyy elossa. Kukaan ei elä kuoleman jälkeen.

Archive.stronger\_target Archive.lean 194

Jos sallimme ennalta tapahtuvan, niin edes tiettyyn henkilökohtaiseen reittiin perustuva kirja ei voi taata mitään vahvempaa väitettä, jonka mukaan jonkun täytyy elää uudelleen kuoleman jälkeen.

Archive.existence\_only Archive.lean 202

Jos väite vaatii ainakin yhden ihmisen elävän kuoleman jälkeen, - jonkin pelkkä olemassaolo ei voi vahvistaa sitä jokaisessa ei-tyhjässä alueella ja jokaisessa elämänkalenterissa.

Archive.both\_signs Archive.lean 209

Samassa ei-tyhjässä vallassa voimme järjestää jonkun elävän uudelleen kuoleman jälkeen tai ettei kukaan tee niin.

Archive.all\_logs Archive.lean 217

Jos sallimme käsikirjoituksen ja lukemattomien taulukoiden etukäteen valitsemisen, jokainen julkinen rekisteri sallii vastakkaiset tulokset elämälle. Tähän sisältyy toistuvia tallenteita.

## 64

**Mitä sama viesti voi sulkea pois?**

Julkisen rekisterin vahvistaminen eroaa täydellisten rekistereiden vahvistamisesta jokaisessa kohdassa. Jopa jälkimmäinen saattaa jättää myöhemmän elämän epävarmaksi.

Cases.fresh Cases.lean 70

Paikan päällä toimitetun vastauksen esimerkki täyttää edellytyksen, jonka mukaan aikaisemmat tiedot ovat identtisiä ja toisena päivänä toimitetut uudet vastaukset ovat erilaisia.

Cases.same\_visible\_history Cases.lean 73

Aiempi tallennus ja paikalla oleva vastaus voivat käyttää samaa johdotusta ja antaa identtisiä tallenteita jokaisella julkisella terminaalilla koko ajan.

Cases.output\_is\_sensitive Cases.lean 79

Jopa vastaukset, jotka vastaavat tarkasti kahteen eri syöttökohtaan, on saattanut olla ennalta kirjoitettu.

Cases.both Cases.lean 86

Korjaa nimet, reitit ja kaikki viestit verkossa. Meillä on vielä kalenteri, jossa henkilö elää uudelleen ja toinen, jossa henkilö ei koskaan elä.

Cases.even\_identified Cases.lean 94

Vaikka sama henkilö täyttää lähteen ja sanansaattajan roolin, aikaisempi tallentaminen sallii silti molempien tulosten tapahtuvan elinaikana.

Cases.strong\_independence Cases.lean 100

Kaikki nämä rakenteelliset olosuhteet yhdessä vahvistetun kuoleman kanssa eivät takaa myöhempiä elon palautumisia eivätkä jatkuvaa elämän poissaoloa.

Cases.stronger Cases.lean 108

Jos vahvempi väite vaatii valitun henkilön elävän uudelleen kuoleman jälkeen, - näiden kokeiden yhteiset olosuhteet eivät myöskään voi taata sitä vahvempaa väitettä.

Cases.from\_existence Cases.lean 113

Tässä mallissa paljain tosiasia ei-tyhjällä alueella ei varmasti voi vahvistaa väitteitä, joita vahvempiakin kokeellisia ehtoja ei pystytä vahvistamaan.

Cases.next\_life Cases.lean 120

Oletetaan, että vain tämä henkilö voi puhua henkilökohtaisesti postissa, henkilö on kuollut ensimmäisenä päivänä ja todellinen uusi vastaus ilmestyy toisena päivänä. Henkilö on elossa toisena päivänä.

## 65

**Mihin päivään ihminen herää eloon ensi kertaa?**

Kokeillaan automaattista vastausta, jossa yksi henkilö täyttää kaksi roolia ja samat tiedot eri johdoissa erikseen. Päivämäärä tarvitsee todisteita molemmista rajoista.

Cases.realized Cases.lean 128

Voimme kirjoittaa konkreettisen matemaattisen esimerkin edellytysargumentista. Sen oletukset sopivat yhteen.

Cases.machine Cases.lean 131

Jos antamme koneen vastata kuoltuaan, niin edes todellinen vastaus ei takaa, että henkilö oli elossa uudelleen.

Cases.no\_identification Cases.lean 139

Pidä koko kokeilun, kuoleman ja vastauksen. Yksi henkilö voi täyttää sekä lähteen että viestin, tai kaksi ihmistä voi täyttää ne erikseen.

Cases. same\_records\_different\_gate Cases.lean 148

Pidä viestit paikallaan ja vaihda vain johdot. Erilaisesta ihmisestä voi tulla se, jonka läpi jokainen reitti kulkee.

Calendar.unique\_time Calendar.lean 19

Kun yksi kuolee, kaksi eri päivää eivät voi olla molempia ensimmäisiä eloon palaamisen päiviä.

Calendar.interval Calendar.lean 22

Jos haluat vahvistaa ensimmäisen paluutapahtuman tiettynä päivänä, sulje pois elämä välivaiheessa ja vahvista elämä kyseisenä päivänä. Nämäkin riittävät yhdessä.

Calendar.third\_iff Calendar.lean 34

Kuolinpäivä on ensimmäinen päivä. Ensimmäinen paluu kolmantena päivänä merkitsee, että henkilö on yhä kuollut toisena päivänä ja elossa kolmantena päivänä.

Calendar.date Calendar.lean 48

Jos henkilö on kuollut jokaisena aikaisempana päivänä välivaiheen aikana ja uusi vastaus, jossa vaaditaan kyseisen henkilön vahvistamista määräajassa, voimme tunnistaa ensimmäisen eloon palaanneen päivän.

Calendar.inclusive Calendar.lean 56

Yhdistetään kuolema, jatkuva elottomuus toisena päivänä, uusi vastaus kolmantena päivänä ja sääntö, joka edellyttää henkilökohtaista vastausta yhdessä verkossa. Saamme ensimmäisen palautuksen kolmantena päivänä ja elämän kuoleman jälkeen.

## 66

**Miten tarkasti uusi vastaus kiinnittää päivän?**

Pitäkää vastaukset paikallaan ja muuttakaa vain elämän kalenteri. Etsi merkinnät, joissa on oltava "elossa" ja ne, jotka voivat jäädä tyhjiksi.

Calendar.dies Calendar.lean 73

Mikä tahansa palautuspäivä ensimmäisen päivän jälkeen - on kuolleen määritelmä.

Calendar.when Calendar.lean 76

Kalenterissa, jossa elämä jatkuu tietystä päivästä, se on todella ensimmäinen päivä takaisin elämään.

Calendar.test\_at Calendar.lean 84

Jos henkilö palaa lähettämisen aikaan ja lähettää vastaanottamisen aikaan, kuolema, henkilökohtainen puhe ja lähetys voivat kaikki täyttää tämän tyyppisen kokeen edellytykset.

Calendar.any\_time Calendar.lean 91

Pidä uusi vastaus ja kaikki lähettämistiedot paikallaan. Ensimmäinen eloon palautuminen voi tapahtua minkä tahansa päivän jälkeen, joka on ensimmäinen päivä vastauksen päivään asti.

Calendar.fixed\_data Calendar.lean 98

Sama vastaus kolmantena päivänä soveltuu sekä toisena päivänä tapahtuvaan palautukseen että kolmantena päivänä tapahtuvaan ensimmäiseen palautukseen.

Calendar.actual\_third Calendar.lean 106

Yksi konkreettinen esimerkki on kuolema ensimmäisenä päivänä, ei elämää toisena päivänä, uusi vastaus kolmantena päivänä ja ensimmäinen paluu samana päivänä. Nämä olosuhteet voivat säilyä yhdessä.

Coverage.sound Coverage.lean 26

"Ihminen voi puhua vain eläessään" - vaatii, että jokainen henkilökohtaisen puheen hetki lasketaan elämän hetkiin.

Coverage.range Coverage.lean 31

Kun otetaan huomioon elävien aikojen tuntemus ja mahdollisen elämän pituus, sallitut kalenterit ovat juuri näiden rajojen välissä ja sisältävät jokaisen päivän henkilökohtaisen puhelun.

Coverage.extremes Coverage.lean 38

Aina kun olosuhteet ovat ratkaistu, niin pienimmät kuin suurimmatkin mahdolliset elävien päivien joukot antavat päteviä kalentereita.

Coverage.complete Coverage.lean 47

Vaikka mainitsisimme kuinka monta päivää, tarkistamme, pitävätkö vaaditut valtiot voimassa kaikkia sallittuja kalentereita tarkistamalla vain kaksi äärimmäistä kalenteria.

## 67

**Kuinka pitkälle voimme laajentaa toimintakertomusta?**

Vertaa jokaisen väliajan kysymistä kysymiseen monta kertaa tai jopa loputtomiin monta kertaa.

Coverage.forced Coverage.lean 57

Koska ei ole muita elämänlainsäädäntöä, päivä on takuulla elämän päivä juuri silloin, kun olemassa oleva ennätys tai vahvistettu henkilökohtainen puhe sitä vaatii.

Coverage.excluded Coverage.lean 61

Kun rajoitukset sopivat yhteen, henkilön täytyy olla kuollut tiettynä päivänä - juuri silloin, kun sallittu elinaika ei sitä sulje pois.

Coverage.after\_iff Coverage.lean 65

Jotta ainakin kerran tiettyä päivää jälkeen olisi takuu elämästä, - jonkin muistiinpanon tai henkilökohtaisen puheen täytyy pakottaa ainakin yksi myöhäisempi päivä olemaan elämän päivä.

Coverage.finite\_limit Coverage.lean 74

Jos itsenäiset takuut ja henkilökohtaiset viestit loppuvat määrätyssä päivämäärässä, voimme aina lisätä myöhemmän päivän ilman elämää. Elämän jatkuminen ikuisesti on todistamatonta.

Sequence.earlier Sequence.lean 15

Kun kahden oikeudenkäynnin aikaisemmat tiedot ovat täysin yhdenmukaisia, voimme siirtää rajaviivan aikaisemmin ja vastausten myöhäisempi ero säilyy.

Sequence.forever Sequence.lean 21

Kuolema, jatkuva elämän poissaolo seuraavana päivänä, vaadittava henkilökohtainen rooli ja aidosti uudet vastaukset joka päivä kolmannelta päivältä alkaen riittävät vahvistamaan jatkuvan elämän päivä päivältä kolmannelta päivältä.

Sequence.past Sequence.lean 46

Järjestelmä, joka lähettää vain yhden signaalin tiettynä aikana jokaisessa kokeessa, voi toimia kokonaan joka hetki jo saatavilla olevalla tiedolla.

Sequence.laws Sequence.lean 53

Jos kaikilla testeillä on erilliset signaaliajat, tämä yhden signaalin järjestely täyttää verkon ehdot.

Sequence.base Sequence.lean 67

Vaikka olisi vain yksi signaali, meillä on yhteinen lähde ja väistämätön postilaite, joka välittää kaiken tiedon.

## 68

**Jatkuva vastausten virta ja jatkuva elämä**

Kolmannesta päivästä alkaen päivittäin tehty testi antaa vahvimman varmuuden ajastamme. Henkilön tunnistamiseksi tarvitaan kaksi päällekkäistä lupaa.

Sequence.voice Sequence.lean 74

Nämä kokeet täyttävät henkilökohtaisen puheen säännön, jos ja vain jos jokainen puhuja on elossa joka hetki, kun tuo henkilö voisi puhua.

Sequence.ask Sequence.lean 84

Vertaa aiemman signaalin kanssa tehty koetta myöhempään signaaliin. Voimme havaita uuden eron, kun aikaisempi signaali katoaa.

Sequence.repeated Sequence.lean 100

Järjestä kokeet niin, että signaali on mahdollista joka päivä kolmannesta päivästä alkaen. Voimme sitten testata uusia vastauksia päivä päivältä.

Sequence.achieved Sequence.lean 106

Annamme konkreettisen esimerkin, jossa kaikki verkko-olosuhteet täyttyvät: kuolintapa ensimmäinen päivä, ei elämää toisena päivänä ja uusien vastausten testaus joka päivä kolmannesta päivästä alkaen.

Sequence.intermittence Sequence.lean 120

Jopa loputtoman moni uusi vastaus kolmantena, viidennellä, seitsemäntenä ja niin edelleen jättää tilaa päivälle ilman elämää väliin.

Identification.utterance Identification.lean 20

Kun kokeet eroavat vain yhdellä väliajalla ja samat aikaisemmat tiedot antavat tilaa erilaisille uusille vastauksille, väistämätön postilaite lähettää itse asiassa jotain kyseisessä väliajassa ainakin yhdessä kokeessa.

Identification. earlier\_source Identification.lean 38

Tässä deterministisessä verkossa varhaisempien tietojen tarkistaminen koko verkossa vastaa vain varhaisempien tietojen tarkastamista yhteisessä lähteessä.

Identification.listed Identification.lean 46

Jos vain luetteloituja henkilöitä voidaan lähettää viestejä, on henkilö, joka on väistämättä paikalla uuden vastauksen välivaiheessa, oltava luettelossa.

Identification.identify Identification.lean 54

Kaksi väliaikaa antaa uusia vastauksia. Jos sama henkilö on samassa asemassa koko ajan ja vain yksi ehdokas on molemmissa ehdokasluetteloissa, voimme tunnistaa hänet.

## 69

**Miten kaksi testiä voi tunnistaa B:n?**

Henkilön tunnistamista koskevan yleisen perustelun jälkeen tarkistetaan kolmea kiinteää ehdokasta yksi kerrallaan. Luettelo kertoo, kuka on kelvollinen. Meidän on edelleen varmistettava, kuka toimi.

Identification.named\_date Identification.lean 63

Käytä verkkoa ja kahta vastausta yhteisen paikan ja sen pitäjän tunnistamiseen. Lisää vahvistettu kuolema, ei elämää toisena päivänä ja henkilökohtainen puhe sääntö vahvistaa ensimmäisen paluu kolmantena päivänä.

Identification. named\_series Identification.lean 81

Lisäksi on vaadittava uusien vastausten testausta jokaisen vuorokauden kuluessa kolmannesta päivästä alkaen. Sitten sama henkilö, jonka nimi on mainittu kahdessa luettelossa, jatkaa elämäänsä.

Lists.overlap Lists.lean 38

Vain B voi olla kelpoisten henkilöiden luettelossa molemmissa jaksoissa.

Lists.not\_single Lists.lean 41

Jokaisella listalla on kaksi eri ehdokasta. Kumpikaan lista ei yksinään osoita yhtä ainutlaatuista ehdokasta.

Lists.past Lists.lean 46

Kolmen henkilön kokeilussa ei koskaan käytetä tietoja, jotka saapuvat vasta myöhemmin.

Lists.laws Lists.lean 56

Tämä kolmeen henkilöön sopiva johdotus kaavio täyttää kaikki lähetyksen edellytykset.

Lists.pin Lists.lean 69

Tässä laitteessa aina kun ihmisen asennus lähettää signaalin, johdotus tunnistaa B:n asennuksen ja kyseisen kokeen määritetyn ajan.

Lists.access Lists.lean 79

Laitteen jokainen henkilökohtainen tulos täyttää kelpoisuusvaatimukset sen tapahtuessa.

Lists.personal Lists.lean 84

Kun B on vastuussa koko ajan, jokainen ihmisen lähtö laitteesta tapahtuu, kun vastuussa oleva henkilö on elossa.

Lists.before Lists.lean 89

Esimerkissä B oli elossa aiemmin, kuollut ensimmäisenä päivänä ja edelleen kuollut toisena päivänä.

## 70

**Vuoroittain käyttäminen aikaisemman ajan määritelmän vastaesimerkkinä**

Tarkista ensin kolmen henkilön esimerkki, ja vertaa sitten elämän kalenteria edelliseen kirjaan. Vertailussa otetaan aikaisemmat tulkinnat erikseen huomioon.

Lists.repeated Lists.lean 92

Kolmannesta päivästä lähtien jokaisessa jaksossa on kaksi oikeudenkäyntiä, joiden historiat ovat samanlaiset siihen asti ja joiden vastaukset ovat sen jälkeen erilaisia.

Lists.realized Lists.lean 110

Esimerkissä, jonka olemme rakentaneet, löydämme ainutlaatuisen ensimmäisen väistämättömän postin ja tunnistamme B:n sen haltijaksi. B herää eloon kolmantena päivänä ja pysyy elossa neljäntenä päivänä.

Lists.continued Lists.lean 116

Sama kolmen henkilön kokemus täyttää myös edellytykset testin jatkamiseksi joka päivä. Tämä vahvistaa, että elämä jatkuu kolmannesta päivästä eteenpäin.

Lists.relay Lists.lean 124

A ja C vuorottelevat. Elävä, valtuutettu henkilö lähettää jokaisen viestin, kun taas B voi pysyä kuolleena koko ajan.

Comparison.exact17 Comparison.lean 28

Edellisessä kirjassa hyväksyttyyn tulkintaan kohdalla 17 tarkoitetaan ensimmäistä ihmisluonnon mukaista elämään palautumista kolmantena päivänä.

Comparison.transport17 Comparison.lean 36

Kun henkilö ja kuolinpäivä sovitaan, - edellisen kirjan kohta 17 ja uuden kalenterin kolmannen päivän ensimmäinen paluu - viittaavat toisiinsa.

Comparison.pattern17 Comparison.lean 41

Edellinen kirja vaatii jo elämää jatkamaan. Kun 17 pitää, se ratkaisee jokaisen päivän kuolemansa jälkeen.

Comparison.projection Comparison.lean 56

Vertaa vain elämän kalenteria kuoleman päivään. Mikä tahansa kalenteri, joka sopii 17 kohtaan, voi myös sopia edellisen kirjan esimerkkiin, jossa kaikki 31 kohtaa ovat voimassa. Tämä tulos koskee vain tätä saraketta.

Comparison.instantiates Comparison.lean 68

Esimerkki, jossa eliniän jatkaminen on aloitettu kolmannella päivällä, vastaa aika-arvoa edellisessä kirjassa, joka täyttää kaikki 31 kohdetta.

## 71

**Vertailua edellisen osan kohdasta 17**

Tarkista vain elämänkalenteri kuoleman päivästä. Edellisessä kirjassa on vielä esitettävä muut ehdot erikseen.

Comparison.never Comparison.lean 73

Kalenteri, joka ei ole palannut elämään, ei sovi edellisen kirjan numeroon 17.

Comparison.old\_independent Comparison.lean 77

Sama tallennettu viesti ja henkilö mahtuu kahteen kalenteriin. Yksi vastaa aika-arvoa täydellisessä aiemmassa esimerkissä. Toinen ei edes täytä kohtaa 17.

Comparison. fresh\_independent Comparison.lean 87

Vaikka uusi vastaus ja todellinen paluu elämään kuoleman jälkeen olisi vahvistettu, ensimmäinen päivämäärä voi vaihdella. Eräs kalenteri täyttää aikaisemmat ajankohdat ja toinen ei.

Comparison.alternative Comparison.lean 102

Kun henkilö ja aika ovat yhteensopivia, - vahvistakaa elämän puuttuminen toisena päivänä ja uusi henkilökohtainen vastaus kolmantena päivänä. Seuraavaksi on edellä luetulla kohtaa 17.

Comparison.nonvacuous Comparison.lean 111

Hyväksytty tietokanta todella täyttää nämä lisävaatimukset yhdessä. Päätelmä pitää paikkansa ilman, että edellytykset ovat ristiriidassa keskenään.

Comparison.complete\_time Comparison.lean 121

Kun päivittäin annetaan uusia vastauksia ja kun muut vaatimukset täyttyvät, kalenteri sopii täydelliseen aikaisempaan malliin. Edellinen esimerkki täyttää edelleen muut sarakkeet.

Comparison.gaps\_matter Comparison.lean 132

Vaikka vastaukset olisivat saatu ensimmäisen kerran kolmantena päivänä, kalenteri, jossa vastausten vuorottelupäivät ovat keskenään, ei täytä aiempaa jatkuvuuden vaatimusta. Se ei sovi koko 17 kohdan tulkintaan.

Comparison.read\_day Comparison.lean 143

Valitse alkamispäivä ja henkilö. Jos kalenterit täsmäävät, voimme tarkistaa ensimmäisen paluun.

## 72

**Takaisin oletukseen, että jokin on olemassa.**

Voimme täyttää kaksi vastakkaista elämänkalenteria jos muut matemaattiset olosuhteet jättävät kalenterin vapaaksi.

Comparison.named\_route Comparison.lean 150

Jätämme avoimena, mikä rooli on ratkaiseva. Verkosto, kaksi pätevyysluetteloa ja uusi vastaus antavat meille selville, kuka ottaa tehtävän hoitaakseen ja että ensimmäinen palautus tapahtuu kolmantena päivänä. Tämän henkilön tunnistaminen edellisen osan henkilön kanssa vaatii erillisen argumentin.

Comparison.three\_people Comparison.lean 161

Kolmen henkilön esimerkki antaa kalenterin, joka on yhdenmukainen edellisen osan 17 kohdan kanssa. Päivämäärät sopivat yhteen. Meidän on vielä vahvistettava, että kokeilussa oleva henkilö on historiallinen Jeesus.

Comparison.no\_name\_rescues Comparison.lean 171

Esimerkissä, jossa kukaan ei elä kuoleman jälkeen, ei edes nimien ja päivämäärän vapaan valinnan jälkeen voida antaa vastausta kohtaan 17.

Comparison.necessary\_part Comparison.lean 186

Jos henkilön elämän ja kuoleman kalenteri vastaa edellisen osan täydellistä mallia, se vastaa myös kyseisen mallin kohtaa 17.

Comparison.arbitrary\_name Comparison.lean 197

Valitse kuka tahansa. Voimme tehdä kalenterit sopiviksi toisena päivänä. Tämän jälkeen yksi vastaa aika-saraketta täydellisessä aiemmassa esimerkissä ja toinen ei täytä kohtaa 17 kaikkien osalta.

Comparison.free\_background Comparison.lean 216

Mikä tahansa lisäperusta ei-tyhjällä esimerkillä, joka jättää elämän kalenterin vapaaksi, sallii silti nuo kaksi vastakkaista täydentymistä.

Comparison. from\_bare\_existence Comparison.lean 224

Yksin ei-tyhjä alue ei takaa, että joku kuolee ja palaa, kuten kohta 17 vaatii, eikä sulje pois kalenteria, joka sopii täydellisesti aiempaan esimerkkiin.

Sivut · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[Olemassaolon sisäinen rakenne](book-3-1.md#1)

[Lukuopas](README.md) · [Lue yhdessä (5)](lessons.md) · [Raamatun kohdat (66)](scripture.md) · [Raamatun kysymykset (265)](questions.md) · [Mitä oletamme (144)](premises.md) · [Mitä voimme päätellä (49)](claims.md)
