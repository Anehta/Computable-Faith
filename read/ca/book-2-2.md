# Credo · 2 · De l'existència a Crist? · 41–72

[Guia de lectura](README.md) · [Llegeix junts (5)](lessons.md) · [Passatges de la Bíblia (66)](scripture.md) · [Preguntes de la Bíblia (265)](questions.md) · [El que suposem (144)](premises.md) · [El que podem concloure (49)](claims.md)

català · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Índex de llengua](../../LANGUAGES.md)

> Aquest text ha estat traduït per ordinador i pot contenir errors. Compareu aquesta traducció amb l’original abans d’ensenyar a partir d’ella. El text en anglès apareix on falta una traducció.

Aquesta edició de lectura segueix els números de pàgina originals. Comproveu l'original per a diagrames, fórmules i experiments.

Pàgines · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Com es diu "almenys aquest nombre"?**

Primer assegureu-vos que podem comptar el nombre requerit d'objectes. Després, combina preguntes més petites en una taula de respostes per nombre.

Equality.fill\_depth Spectrum.lean 43

Sol·licitar successivament objectes més diferents afegeix el mateix nombre de quantificadors anidats.

Equality.makes\_space Spectrum.lean 50

Una vegada que trobem un nombre determinat d'objectes diferents, cap llista més curta pot contenir-los a tots.

Equality.fill\_correct Spectrum.lean 64

Si tens alguns objectes diferents a mà, pots trobar el nombre exacte de nous quan la capacitat total és suficient.

Equality.atLeast\_correct Spectrum.lean 85

La frase que vam escriure per "almenys aquest nombre" realment expressa un límit inferior en el compte.

Equality.capacity Spectrum.lean 88

Una sala amb un nombre fix de seients pot acomodar un grup exactament quan les persones no són més nombroses que els seients.

Equality.sharp Spectrum.lean 98

Per provar si hi ha almenys un objecte més, aturar-se un de curta dóna una resposta equivocada. En general no podem baixar el límit de l'assegurança.

Equality.word\_ok Spectrum.lean 109

Escriure un programa de sí o no com una frase lògica conserva la seva resposta.

Equality.yes\_branch Spectrum.lean 112

Quan la condició es manté, només necessitem la primera de les dues respostes.

Equality.no\_branch Spectrum.lean 117

Quan la condició falla, només necessitem la segona resposta.

## 42

**Quines preguntes van més enllà del llenguatge mateix?**

Només utilitzem lògica de primer ordre, igualtat i variables sense cap altre significat. Afegir noms, colors o relacions requereix un nou estudi.

Equality.profile\_correct Spectrum.lean 126

Transforma les respostes per a cada compte en una seqüència de preguntes. Per a cada compte més enllà del límit triat, utilitzeu la resposta final de nou.

Equality.profile\_depth Spectrum.lean 140

Les preguntes sobre els comtes es mantenen dins del límit escollit sobre l'anidació.

Equality.sizes\_only Spectrum.lean 153

En un llenguatge amb igualtat només, cada frase sense variables obertes pot ser reemplaçada per una combinació de llindars en el compte. Això funciona en dominis finits i infinits.

Equality.spectra Spectrum.lean 165

Enumera els valors de veritat per a cada mida començant per zero. Les frases que utilitzen només igualtat expressen exactament les llistes que finalment deixen de canviar.

Equality.formula\_fixed Spectrum.lean 189

Amb només un lloc per identificar un objecte i sense noms o relacions addicionals, renombrar tot conserva el judici.

Equality. formulas\_cannot\_name Spectrum.lean 193

Si una fórmula d'aquest tipus selecciona exactament un objecte, no pot haver-hi dos objectes diferents per començar.

Equality.no\_parity Spectrum.lean 197

Cap frase que utilitzi només igualtat pot provar si la mida és parell per a cada mida positiva finita.

Equality.nat\_room Spectrum.lean 205

No importa quants llocs especifiquem, hi ha prou números naturals diferents per omplir-los.

Equality.no\_finiteness Spectrum.lean 209

Qualsevol frase que utilitzi la igualtat sola que es mantingui en cada domini no buit finit també es manté en el domini infinit de tots els nombres naturals.

## 43

**Existint aquí i existint a tot arreu**

La necessitat sempre és relativa a les possibilitats que admetem. Trobar alguna cosa aquí no ens dóna dret a suposar que cada cas no és buit.

Possibility.unavoidable Possibility.lean 21

Quan cada cosa ha de venir amb tot el que necessita, un cas és no vacum exactament quan la font comuna està present.

Possibility.necessary\_iff Possibility.lean 25

Quan totes les dependències són respectades, la font comuna està present en cada cas exactament quan cada cas no és buit.

Possibility. one\_necessary\_source Possibility.lean 30

Combina les tres regles per a una font comuna amb dues condicions en cada món. Cada món no és buit i conté tot el que els seus membres necessiten. Llavors una font única és present a tot arreu.

Possibility. path\_characterization Possibility.lean 42

Cada llista que respecta les dependències i inclou A ha d'incloure B exactament quan podem seguir les dependències de A a B.

Possibility. robust\_necessity Possibility.lean 46

Entre totes les llistes no buides que respecten les dependències, la font comuna és la única indispensable per a cada llista.

Possibility. no\_modal\_shortcut Possibility.lean 59

Fins i tot amb alguna cosa aquí i una font única en el diagrama, permetent una llista buida descartar qualsevol cosa que estigui present a tot arreu.

Possibility.shifting Possibility.lean 69

A i B es tornen. Algú sempre està present, però ningú està present sempre.

Possibility. common\_by\_omission Possibility.lean 82

Suposem que cap llista no està buida, podem combinar les absències de qualsevol de les dues llistes, i una llista és finita. Almenys una persona no s'absenteix mai.

Possibility.endless\_loss Possibility.lean 106

Segueix elevant el punt de partida de la llista de enters. Cada llista no està buida i podem continuar reduint-la. Finalment, cada nombre sencer es perd.

Possibility. indistinguishable\_doubles Possibility.lean 114

Dues persones sempre poden aparèixer juntes fins i tot quan totes les regles es mantenen. La presència constant deixa oberta la singularitat.

## 44

**Si hi ha gent present junts, per què encara no es sap el seu nombre?**

Restringir la llista tant com sigui possible només mostra que tothom que ha quedat sempre està present. Encara hem de preguntar si es poden distingir dos qualsevol.

Presence.minimum Presence.lean 23

Si podem combinar absències i tenir una llista finita, alguna llista conté exactament les persones que sempre estan presents.

Presence.iff\_minimum Presence.lean 49

Donada una llista finita, podem combinar qualsevol dos conjunts d'absències exactament quan existeix una llista que conté totes i només les persones sempre presents.

Presence.unique\_pattern Presence.lean 55

Les condicions de les llistes garanteixen que almenys una persona estigui sempre present. Totes aquestes persones comparteixen un patró d'aparences.

Presence.unique\_bearer Presence.lean 61

Exigir una llista que separi cada parell de persones diferents ens dóna una garantia addicional que només hi ha una persona sempre present.

Presence.joint\_room Presence.lean 72

En l'exemple on una persona és opcional i totes les altres estan sempre presents, podem preservar les absències de dues llistes alhora.

Presence.necessary\_room Presence.lean 80

En aquest exemple, tothom excepte la persona opcional sempre està present.

Presence.mem\_enum Presence.lean 92

La llista finita de nombres que generem realment inclou tots els nombres en el rang especificat.

Presence.any\_size Presence.lean 103

Qualsevol entèrger positiu pot ser el nombre exacte de persones sempre presents. Encara que les llistes variïn, aquestes persones poden compartir un mateix patró d'aparences.

## 45

**Com es forma un camí de dependències individuals?**

Aquí seguim les fletxes des dels resultats fins a les condicions. Acabar cada camí, tornar a unir les branques i connectar el diagrama cada un tracta un problema diferent.

Path.one Dependence.lean 20

Una dependència directa única ja és un camí de dependència.

Path.append Dependence.lean 22

Si pots arribar a A i després anar d'A a B, unir els dos camins et porta a B.

Path.along Dependence.lean 27

Una propietat conservada al llarg de cada extrem es conserva fins a l'altre extrem de qualsevol camí finit.

Ground.pinned Dependence.lean 56

Retrocedir des d'un punt sense requeriments previ només ens porta a aquest punt.

Ground.bound Dependence.lean 61

Si cada recerca enrere acaba, podem arribar de qualsevol punt a un sense més requisits.

Ground.normal Dependence.lean 72

Si cada recerca enrere acaba i cada forquilla pot tornar a unir-se, arribem a un únic punt final de partida d'un lloc determinat.

Ground.transport Dependence.lean 90

Si cada recerca enrere acaba i les branques es poden reunir, dos punts connectats quan ignorem les direccions de les fletxes condueixen al mateix punt de partida final.

Ground.one\_source Dependence.lean 100

Una xarxa no buida, la terminació de cada cerca retroactiva, branques que poden tornar a unir-se i un diagrama connectat garanteixen una font comuna única.

Forks.without\_contact Forks.lean 11

Mantingui la terminació i la regla per a les forquilles però permeti dos punts aïllats. Podem perdre la font comuna.

Forks.without\_join Forks.lean 28

Mantingui la connexió i la terminació però que una cosa depengui de dues condicions no relacionades. Una vegada més podem perdre la font comuna.

## 46

**Tenir una font exclou el rastreig per sempre?**

Ser capaç d'arribar al mateix lloc finalment difereix de tenir tots els camins arribant a la fi.

Ground.near\_forward Dependence.lean 106

Qualsevol ruta que puguem seguir al llarg de les fletxes queda oberta després que esborrem les indicacions.

Ground.near\_backward Dependence.lean 111

Esborrar les indicacions i també podem seguir una ruta al llarg de les fletxes en sentit contrari.

Ground.conditions Dependence.lean 116

Amb una font comuna no hi ha parts aïllades. Les branques de cada forquilla es poden reunir a la font.

Ground.exact Dependence.lean 122

En una xarxa no buida on cada cerca enrere acaba, tenir una font comuna única és equivalent a estar connectat amb cada forquilla capaç de tornar a unir-se.

Ground.unique\_primitive Dependence.lean 126

Un cop tenim una font comuna sense requeriments, no hi ha un segon punt de partida independent en el diagrama.

Ground.rank Dependence.lean 129

Si un nivell marcat per un nombre natural disminueix estrictament amb cada pas cap enrere, la recerca ha de acabar.

Forks.without\_stop Forks.lean 51

Cada número depèn d'un més gran. El diagrama està connectat i les branques es poden trobar, però mai arribem a un punt de partida.

Forks. termination\_not\_required Forks.lean 76

En cada pas podem anar directament a zero o seguir anant a nombres més grans. Encara hi ha una font comuna única, però alguns camins no acaben mai.

## 47

**Què podem aprendre dels registres?**

Per poder buscar una resposta només cal una correspondència. Deixa obert si algú ha après a utilitzar-lo o pot controlar el resultat.

Info.readable\_iff Information.lean 35

Podem buscar una resposta d'un senyal sol exactament quan la resposta és la mateixa en qualsevol de les dues situacions que donen aquest senyal.

Info.complete\_iff Information.lean 45

Un senyal respon a cada pregunta de sí o no sobre els assaigs si i només si assaigs diferents sempre donen senyals diferents.

Info.propagate Information.lean 54

Suposem que hi ha una font comuna, cada recerca enrere acaba i les entrades determinen els resultats en aval. Els registres idèntics a la font donen registres idèntics per tota la xarxa.

Info.source\_criterion Information.lean 63

En aquesta xarxa determinista, la font pot distingir tots els assajos exactament quan els registres de tota la xarxa junts poden distingir-los.

Info.first\_difference Information.lean 71

Si la xarxa canvia i les entrades determinen els resultats descendents, només la font pot canviar mentre que totes les seves entrades directes romanen fixes.

Info.frozen Information.lean 83

Quan les entrades determinen els resultats de la part descendent i cada cerca enrere acaba, la fixació de la font comuna fixa tota la xarxa.

Info.powers Information.lean 87

Si el senyal distingeix cada cas, ser capaç de configurar-lo a qualsevol valor possible és equivalent a ser capaç de realitzar qualsevol descripció assolible d'un cas.

Info.signal\_not\_control Information.lean 96

La mateixa pantalla distingeix dues situacions. Un controlador pot seleccionar ambdós i un altre pot seleccionar només un. Veure la diferència no garanteix el control.

Info.internal\_limit Information.lean 106

Si cada estat pot codificar només una pregunta, al menys una pregunta de sí o no sobre els estats no apareixerà a la llista.

Info.two\_laws Information.lean 118

Dos punts amb una sola dependència unidireccional compleixen les tres condicions. Els camins acaben, les branques es poden unir i el diagrama està connectat.

Info.need\_local\_law Information.lean 129

Deixem que un punt a la baixa canviï per si mateix. La font pot quedar fixa mentre els registres combinats encara distingeixen dos casos.

## 48

**Com podem connectar dos noms?**

Primer necessitem pistes consistents. Llegeix cada enllaç de la mateixa persona en qualsevol direcció i segueix els enllaços un per un al llarg d'una cadena.

Names.rev Names.lean 25

Si una cadena d'indicis de la mateixa persona condueix de A a B, també condueix de B a A.

Names.trans Names.lean 30

Si les proves enllacen A amb B com a la mateixa persona, i també enllacen B amb C d'aquesta manera, enllacen A amb C.

Names.same Names.lean 32

Si cada pista de la mateixa persona és fiable, una cadena d'aquestes pistes encara identifica una persona.

Names.conflict Names.lean 40

Si un registre fiable diu que els noms de dos grups diferents es refereixen a persones diferents, les persones d'aquests grups han de ser diferents.

Names.card Names.lean 48

Dos noms estan connectats per enllaços de la mateixa persona exactament quan les llistes de noms accessibles des de cadascun són idèntiques.

Names.faithful Names.lean 55

Sense conflictes, podem assignar una persona diferent a cada grup de noms connectats i satisfer totes les pistes.

Names.consistent Names.lean 59

Assignar tots els noms a les persones és possible exactament quan cap parell explícitament anomenat diferent també està connectat per enllaços de la mateixa persona.

Names.equality Names.lean 65

Amb pistes consistents i sense límits en el nombre de persones, dos noms han de referir-se a la mateixa persona només si una cadena de pistes de la mateixa persona els connecta.

## 49

**Quan podem descartar una altra persona?**

Podem unir dos noms? Compara una pregunta similar a la xarxa. Si tothom ha de passar per una persona, això exclou altres equips d'èxit?

Names.fuse Names.lean 71

Un cop substituïm el nombre de Bs per As, tots dos tenen el mateix nombre.

Names.changed Names.lean 73

Quan fusionem dos grups de nombres, qualsevol nombre anteriorment distint que es converteixi en igual ha de venir d'aquests dos grups.

Names.can\_merge Names.lean 82

Si cap pista diu que els dos grups anomenen persones diferents, tractar-los com una sola persona encara encaixa en totes les condicions conegudes.

Names.inequality Names.lean 92

Amb pistes consistents, dos noms han de referir-se a persones diferents si i només si almenys una pista entre els dos grups diu que les persones són diferents.

Names.undecided Names.lean 98

Sense cap cadena de la mateixa persona ni proves de persones diferents, podem arreglar un cas amb una sola persona i un altre amb dues.

Names.elimination Names.lean 104

Si la llista realment inclou a tothom i hem descartat tots els altres candidats, podem identificar el que queda.

Network.aligns Network.lean 10

En la xarxa de prova, la persona que decideix si l'equip cobreix totes les rutes és la mateixa persona per la qual ha de passar cada ruta a una terminal pública.

Network.one Network.lean 24

Marqueu les dues terminals com a persones també. Encara hi ha una sola persona a través de la qual han de passar totes les rutes.

Network.both\_teams Network.lean 36

Que una sola persona pot cobrir totes les rutes. Els altres també poden tenir èxit cobrint ambdues terminals.

Network.weaker Network.lean 44

Fins i tot amb només una persona en cada ruta, ambdós equips d'una divisió poden tenir èxit. Els dos requisits difereixen en intensitat.

## 50

**Per quins punts ha de passar cada ruta?**

Especificar quins punts podem utilitzar al llarg d'un camí. Si hi ha un camí per aquesta regió, podem estudiar quins punts necessita cada ruta.

Route.start Routes.lean 19

Una regió que permeti una ruta completa ha d'incloure el seu punt de partida.

Route.last Routes.lean 24

Una regió que permeti una ruta completa també ha d'incloure la seva destinació.

Route.relax Routes.lean 29

Ampliar la regió i totes les rutes obertes anteriorment es mantindran obertes.

Route.prepend Routes.lean 34

Afegeix un pas al front i inclosa el nou punt de partida de la regió per fer una ruta més llarga.

Route.append Routes.lean 38

Dos camins que es troben cap a cap en la mateixa regió també formen un camí en aquesta regió.

Route.plain Routes.lean 43

Si es treuen les restriccions en els punts del camí, totes les rutes que abans estaven obertes, continuaran obertes.

Route.paths Routes.lean 48

Si existeix un camí, podem seguir-lo quan tots els punts siguin permesos.

Route.tails Routes.lean 53

Des de cada punt d'una ruta permesa podem continuar cap a la seva destinació original.

Route.trim Routes.lean 58

L'eliminació de punts inaccessibles des d'un lloc de partida anterior conserva aquesta part de la ruta a través del punt de partida actual.

RouteOrder.closed Routes.lean 71

Si el rastreig d'un pas enrere ha de acabar, el rastreig d"almenys un pas enrere no pot continuar per sempre.

RouteOrder.lower\_of\_ne Routes.lean 80

Per arribar d'un punt A a un altre punt B cal fer almenys un pas.

RouteOrder.no\_loop Routes.lean 85

Si cada recerca enrere acaba, cap nombre positiu de passos pot portar-nos de tornada al mateix lloc.

## 51

**En quin ordre hem de passar per aquests punts?**

Rastrejar un missatge del destinatari de nou a la font. Si cada ruta de tornada des de B passa per C, llavors C és més propera a la font que B o és B mateix.

RouteOrder.antisym Routes.lean 89

Suposem que tota recerca retroactiva ha d'aturar. Si podem rastrejar A fins a B i B fins a A, han de ser de la mateixa posició.

RouteOrder.minimal Routes.lean 95

Quan cada cerca enrere acaba, qualsevol conjunt no buit de punts candidats té almenys un que podem rastrejar fins a cap altre candidat.

RouteOrder.self Routes.lean 108

Cada ruta que comença en un punt inclou aquest punt.

RouteOrder.endpt Routes.lean 109

Totes les rutes cap a un destí determinat inclouen aquest destí.

RouteOrder.transfer Routes.lean 111

Si un punt requerit és diferent del punt de partida, segueix sent inevitable després de qualsevol primer pas.

RouteOrder.below Routes.lean 114

Si podem arribar a la font, també podem arribar a tots els punts que es troben en tots els camins cap a ella.

RouteOrder.comesAfter Routes.lean 117

Cada camí cap a la font passa per A. Cada camí des de A fins a la font passa per B. Així que el camí original també ha de passar per B.

RouteOrder.if\_children Routes.lean 120

Abans d'arribar a la font, si un punt és inevitable després de cada primer pas possible, ja és inevitable.

RouteOrder.compare Routes.lean 127

Els punts en cada ruta des d'un lloc donat fins a la font tenen un ordre. Almenys una de les dues està en cada ruta de l'altra a la font.

RouteOrder.nearest Routes.lean 142

De qualsevol grup no buit de punts inevitables compartides podem triar el més proper a la font. Tots els altres han de passar per ella per arribar a la font.

## 52

**Quan les reunions en parelles impliquen que una sola persona estigui present durant tot el dia?**

Compta només els punts marcats com a persones per endavant. Les rutes poden compartir una màquina sense compartir una sola persona.

Bottleneck.flip Bottleneck.lean 25

Si les rutes des de A i B comparteixen un punt inevitable, intercanviar A i B conserva aquest fet.

Bottleneck.backwards Bottleneck.lean 29

Si les marques en dos camins no tenen sobreposició, intercanviar els camins els deixa disjunts.

Bottleneck.consolidate Bottleneck.lean 35

Suposem que cada possible pas enrere d'aquest costat comparteix una persona inevitable amb l'altre costat. Podem trobar una persona que tots dos costats ja han de passar.

Bottleneck.advance Bottleneck.lean 48

Si els bàndols no tenen cap persona inevitable en comú, un bàndol que encara no tingui la font pot fer almenys un pas enrere i conservar aquesta propietat.

Bottleneck.lift Bottleneck.lean 55

Suposem que dues rutes no comparteixen gent. Si el punt que volem afegir no comparteix cap persona amb l'altra ruta, podem afegir amb seguretat que el pas.

Bottleneck.base Bottleneck.lean 63

Quan un extrem ja és la font i els dos costats no comparteixen cap persona inevitable, podem triar directament dues rutes que no comparteixen cap gent.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Si cada recerca enrere acaba, dos costats sense cap persona inevitable en comú tenen rutes completes que no comparteixen cap persona.

Bottleneck.pair\_iff Bottleneck.lean 92

Cada parell de rutes traçades des dels dos destinataris comparteixen una persona exactament quan hi ha una persona que cap dels dos camps pot evitar.

Bottleneck.common Bottleneck.lean 113

Donat una font i un destinatari, suposem que cada cerca retroactiva acaba i cada parell de rutes completes comparteix una persona. Entre les persones de cada ruta, exactament una és la més propera a la font.

Bottleneck.from\_gate Bottleneck.lean 130

Si hi ha una persona en cada ruta, qualsevol de les dues rutes, per descomptat, es trobarà amb aquesta persona.

Bottleneck.criterion Bottleneck.lean 133

En les condicions de la nostra xarxa, provar si cada parell de rutes comparteix una persona és equivalent a provar un missatger comú únic més proper a la font.

Bottleneck.failure Bottleneck.lean 139

Si no hi ha cap persona en cada ruta a través de la xarxa, podem triar dues rutes que no comparteixen cap persona.

## 53

**Rastrejar les diferències en el que rebem de nou al remitent**

Reuni tots els missatges dels destinataris. Si les entrades determinen les sortides, una diferència en les sortides condueix a una diferència a la part superior.

Transmission.trace\_change Transmission.lean 22

En una xarxa on les entrades determinen els resultats descendents, registres diferents al receptor ens permeten traçar un camí de diferències fins a la font.

Transmission. carries\_difference Transmission.lean 40

Si els registres a la aval distingeixen dos assajos, el registre de cada lloc inevitable també els ha de distingir.

Transmission.clarity Transmission.lean 46

Si els registres rebuts distingeixen tots els casos, el registre en qualsevol lloc comú a cada ruta també els distingeix a tots.

Transmission.source\_clear Transmission.lean 54

Si els registres rebuts distingeixen tots els casos, el registre a la font també els distingeix a tots.

Transmission.read\_together Transmission.lean 58

En aquestes condicions, la font i el missatge compartit poden respondre les mateixes preguntes de sí o no sobre els assaigs dels seus registres.

Transmission.source Transmission.lean 91

En condicions de xarxa completa hi ha una única font comuna. Està present en cada cas i els seus registres distingeixen tots els judicis.

Transmission.channel Transmission.lean 97

Per a una font com aquesta hi ha exactament un lloc humà més proper comú a cada ruta. Ocupa un lloc diferent de la font i distingeix com a molts assaigs.

Transmission.combined Transmission.lean 104

L'unificació dels dos arguments en una xarxa identifica tant la font comuna única com el lloc compartit més proper a ella.

Transmission.no\_visibility Transmission.lean 111

Si els registres descendents no distingeixen tots els assajos, podem donar un exemple on la font distingeix assajos que el post inevitable no pot.

## 54

**Combinar llistes d'una infinitat de persones**

Comencem amb un mètode matemàtic general. Afegeix una persona a la vegada i permet que qualsevol cadena de llistes anidades es combini.

Chain.le\_self Chain.lean 26

Tothom d'una llista pertany a aquesta llista.

Chain.antisym Chain.lean 28

Si cadascuna de les dues llistes conté l'altra, enumeren les mateixes persones.

Chain.trans Chain.lean 31

Tothom de la llista A està en la llista B. Tothom de la llista B està en la llista C. Així que tothom de la llista A és en la llista C.

Chain.member Chain.lean 34

Combina les persones de diverses llistes i cada llista original està continguda en la combinada.

Chain.extend Chain.lean 50

Afegir una persona escollida manté a tothom que ja està a la llista.

Chain.compareWith Chain.lean 52

Compara qualsevol etapa amb una etapa que compleix la regla per afegir una persona a la vegada. L'altra etapa o bé encaixa dins d'ella o ja conté el seu següent pas.

Chain.tight Chain.lean 72

Cada etapa que construïm segons les especificacions compleix la regla d'afegir una persona a la vegada.

Chain.tower Chain.lean 102

Es poden comparar les llistes cultivades de la manera especificada. De qualsevol dos, un ha de contenir l'altre.

Chain.top Chain.lean 108

Seleccioneu algú nou sempre que algú falti i permetiu que les llistes anidades es combinin. Finalment podem incloure a tothom.

Chain.induction Chain.lean 120

Suposem que una propietat és vàlida per a la llista buida, sobreviu afegint qualsevol persona i sobreviu combinant llistes anidades. Llavors és per a la llista de tothom.

## 55

**Quant suposen tres regles de vot juntes?**

Més vots sí no poden fer mal. Invertir cada vot invertirà el resultat. Comptar les files primer i les columnes primer dóna la mateixa resposta en cada taula quadrada.

Selection.endpoints Selection.lean 31

Si més vots sí no poden fer mal i revertir tots els vots inverteix el resultat, el rebuig unànime perd i l'aprovació unànime guanya.

Selection.exclusive Selection.lean 36

Segons aquestes dues regles, dos equips sense membres compartits no poden portar la proposta per si sols.

Selection.no\_split Selection.lean 40

Quan totes les tres regles de votació es mantenen, dos equips que perden per separat també perden junts.

Selection.chain\_limit Selection.lean 68

Pren una cadena d'equips perdedors anidats de qualsevol longitud. Les tres regles garanteixen que fins i tot l'equip combinat perd.

Selection.single Selection.lean 86

Fins i tot amb un nombre infinit de votants, les tres regles asseguren que algú pot portar la proposta amb un sol vot.

Selection.individual Selection.lean 95

Suposem que més vots sí no poden fer mal i revertir cada vot inverteix el resultat. Si una persona pot guanyar sola, la proposta ha de perdre sense aquesta persona.

Selection.identity Selection.lean 106

Si el resultat de cada vot coincideix sempre amb el vot de A i el vot de B, A i B han de ser la mateixa persona.

Selection.exactly\_one Selection.lean 109

En conjunt, les tres regles donen un votant decisiu únic. El resultat sempre coincideix amb la resposta d'aquesta persona.

Selection.point\_laws Selection.lean 114

Seleccionar un votant decididor per endavant i prendre la resposta d'aquesta persona com a resultat realment satisfà les tres regles.

Selection.as\_point Selection.lean 117

Si una regla coincideix amb el vot d'una persona en cada votació, és la mateixa funció que llegir aquest vot directament.

Selection.characterization Selection.lean 122

Les tres condicions de votació juntes són equivalents a tenir exactament un votant el vot del qual sempre determina el resultat.

Selection.no\_anonymous Selection.lean 132

Amb dues persones diferents, no podem mantenir les tres condicions i també insistir que intercanviar dos vots no canvia el resultat.

## 56

**Què pot canviar si deixem caure una regla?**

Comprova les tres condicions en petits exemples. Després, pregunta per separat si pots ajudar a tots junts i a cada persona per separat.

Choices.more\_mono Choices.lean 19

Quan una majoria de tres ja aprou, un vot més per si no pot causar una pèrdua.

Choices.more\_dual Choices.lean 25

Inverteix els tres vots i també inverteix el resultat de la majoria.

Choices.table\_result Choices.lean 33

A la mateixa taula de tres persones, la majoria de la fila guanya i la majoria de la columna perd.

Choices.without\_exchange Choices.lean 36

La majoria de vot entre tres compleix les dues primeres regles. Sense la regla de la fila i la columna, una persona no ha de decidir el resultat.

Choices.without\_dual Choices.lean 46

Que un vot sí sigui suficient. Més vots sí no poden fer mal i les files i columnes estan d'acord, però revertir tots els vots pot mantenir el resultat sense canvis. No ho ha de decidir cap votant.

Choices.without\_mono Choices.lean 62

Sempre pren el contrari d'un vot particular. Això respecta la inversió i l'ordre de comptar, però més vots sí poden fer mal. La regla no copia el vot de ningú.

Choices.common Choices.lean 82

Suposem que l'èxit per a tothom segueix les tres regles i cap beneficiari individual té dos equips d'èxit desarticulats. Una mateixa persona decideix el èxit de cada beneficiari.

Choices. joint\_can\_hide\_backups Choices.lean 99

Fins i tot quan l'èxit de tots depèn d'una sola persona, un beneficiari en particular pot tenir altres ajudants. Comprovar "tots junts" i "cada persona" per separat.

## 57

**A qui ens trobem en cada camí?**

Un equip té èxit quan cada ruta completa compleix almenys un membre de l'equip.

Cuts.increasing Cuts.lean 23

Un cop un equip cobreix totes les rutes de transmissió, afegint persones manté totes les rutes cobertes.

Cuts.presence Cuts.lean 28

Donat un receptor i una font accessible, algú pot cobrir cada ruta per si sol exactament quan aquesta persona està en cada ruta.

Cuts.all\_or\_none Cuts.lean 40

Si un equip falla, la gent restant ha de tenir èxit. Aquesta condició és equivalent a exigir que cada parell de rutes comparteixin una persona.

Cuts.sole Cuts.lean 61

Tothom, excepte una persona determinada, falla fins i tot junts exactament quan hi ha una ruta que no es troba amb cap altre missatger.

Cuts.exact\_person Cuts.lean 76

L'èxit d'un equip depèn només de si una persona en particular s'uneix exactament quan cada ruta es troba amb aquesta persona i almenys una ruta es troba només amb aquesta persona.

Cuts.dual\_point Cuts.lean 89

En una xarxa amb una arrel on el rastreig cap enrere sempre acaba, exactament un costat de cada divisió té èxit si i només si algú està en cada ruta i és l'única persona en almenys una ruta.

Cuts.coincide Cuts.lean 103

Per a aquestes regles sobre la cobertura de rutes, si exactament un costat té èxit en cada divisió, les tres condicions de votació ja estan en vigor.

Cuts.no\_second Cuts.lean 111

Si exactament un costat té èxit en cada divisió, dues persones diferents no poden cobrir totes les rutes per si soles.

## 58

**Ser capaç i disposat a ajudar**

Hi ha dues maneres d'utilitzar un bon. Primer especifiqui el que es pot fer i el que costa. Després compara les opcions sota diferents maneres de puntuació.

Gift.singles Gift.lean 23

Si els noms no fan cap diferència en la puntuació, qualsevol dels dos resultats que beneficien només una persona haurien de tenir puntuacions iguals.

Gift.strict\_iff Gift.lean 31

Suposem que tots els destinataris solters compten igualment i ajudar una persona més sempre millora el resultat. Una alternativa és millor que ajudar una persona quan ajuda almenys a dues.

Gift.capacity Gift.lean 57

Segons les regles de votació, si cada persona no té un equip de suport independent, exactament un participant pot portar l'èxit a tothom per si sol i és necessari per a cada equip d'èxit.

Gift.outcome Gift.lean 74

Si el participant clau pot beneficiar a tothom i decideix renunciar a la seva pròpia part, exactament les altres persones es beneficien.

Gift.offered Gift.lean 78

Sota aquestes suposicions sobre habilitat i puntuació, hi ha una persona clau única que pot transferir el seu benefici a altres. El resultat millora estrictament quan almenys dues persones més en beneficien.

Gift.still\_more Gift.lean 90

Donar punts addicionals a una persona en particular encara pot preservar la regla que manté tots els destinataris actuals i afegir un més millora el resultat.

Gift.reversal Gift.lean 101

Per als dos mateixos usos del cupó, donar un pes extra només a un mateix pot revertir la preferència mentre encara valora cada destinatari addicional.

Roster.sample Roster.lean 10

Amb prou objectes diferents en una llista, podem coincidir cada un d'un nombre donat d'etiquetes amb un objecte diferent.

Roster.expand Roster.lean 25

Si podem comparar cada persona de A amb una altra de B, llavors B té espai per a almenys tanta gent com A.

Roster.capacity\_of Roster.lean 29

Si tothom encaixa en un conjunt finit de seients separats, hi ha un nombre exacte. Podem enumerar tanta gent i no més.

Roster.finite\_score Roster.lean 41

Per a qualsevol població finita hi ha una manera de puntuar que ignora noms i recompenses per ajudar una persona més i mantenir tots els receptors anteriors.

Roster.test\_case Roster.lean 81

Donar a tres persones les mateixes opcions per a la conversió d'un bon. Dues maneres de valorar un destinatari addicional encara poden discrepar sobre renunciar al cupó.

## 59

**El moment d'un missatge i la vida del seu remitent**

Dos assaigs tenen entrades idèntiques i respostes diferents. En el lloc inevitable la persona ha de parlar en persona mentre sigui viva.

History.view\_iff History.lean 54

Dos registres coincideixen fins a una hora quan coincideixen en cada moment en o abans d'aquesta hora.

History.causal History.lean 62

Si les entrades fins a cada moment determinen els resultats fins a aquell moment, tot el historial d'entrada determina tot el resultat.

History.lost\_signal History.lean 68

En un lloc reservat per a una persona viva que parla en persona, cap missatge surt en un moment en què aquesta persona és morta.

History.silent History.lean 74

Suposem que els registres anteriors coincideixen, la persona es manté morta durant tot el període posterior i ningú pot enviar un missatge en el seu lloc. Els registres del lloc coincideixen en tots dos judicis.

History.living\_window History.lean 85

Si les entrades anteriors coincideixen però les noves respostes difereixen, i la diferència ha de passar per un post on només una persona viva pot parlar en persona, aquesta persona va estar viva durant almenys un moment entre ells.

History.actual\_again History.lean 94

Vincula una mort confirmada amb un moment posterior quan la mateixa persona està viva. Això dóna la seqüència de la vida després de la mort.

History.same\_bearer History.lean 101

En condicions de xarxa plena, suposeu que la mateixa persona inevitable mor realment. Una nova resposta que compleix les condicions per a la parla personal implica que la persona va tornar a viure en el període donat.

History.next\_slot History.lean 110

Si el interval de temps es redueix a només el següent interval, l'activitat en qüestió es realitza en aquest interval.

History.fresh\_origin History.lean 117

En una xarxa on els punts a la aval no poden canviar sense causa o veure el futur, una diferència en les noves respostes ha de reflectir una nova diferència a la font.

## 60

**Test de respostes en directe i enregistades**

Una terminal es connecta a un sol post de retransmissió. Canviar el cablejat pot deixar la sortida sense canviar, així que els registres sols poden portar-nos a identificar la persona equivocada com inevitable.

Relay.src Relay.lean 34

Amb el cablejat en l'experiment de relè, cada punt condueix de nou a la mateixa font que no depèn d'un altre punt.

Relay.graph Relay.lean 43

Aquest cablejat compleix les tres condicions. Traçant cap enrere, les branques es poden unir i tot el diagrama està connectat.

Relay.gate Relay.lean 52

El missatger connectat a la terminal es troba en cada ruta completa.

Relay.short Relay.lean 63

Per a cada terminal podem donar una ruta completa amb només tres punts, la terminal, la persona connectada a ella i la font.

Relay.unique\_gate Relay.lean 69

Segueix la ruta més curta. Cap missatger diferent del connectat a la terminal pot estar en cada ruta.

Relay.first Relay.lean 77

Aquest missatger és el missatger comú més proper a la font.

Relay.signal Relay.lean 91

Enviar un senyal en el moment escollit i el registre de senyal distingeix els dos valors d'entrada.

Relay.echo Relay.lean 96

Si la recepció no pot precedir l'enviament i dos registres d'enviament es convien fins a una data determinada, el retard en la entrega no pot crear una diferència anterior.

Relay.causalPast Relay.lean 106

Quan un missatge és enviat a o abans de la recepció, aquest experiment de relè no utilitza cap entrada abans que existeixi.

Relay.laws Relay.lean 117

Si l'enviament precedeix la recepció o es produeixen alhora, l'experiment de relè compleix totes les condicions de xarxa enumerades aquí.

## 61

**Com afecta la diferència horària al nostre judici?**

Utilitza interval 0 per a la vida abans de la mort i interval 1 per a la mort. Comparar les explicacions d'un missatge rebut només en l'interval 2.

Relay.original Relay.lean 128

La font de l'experiment està present en cada cas i el seu registre distingeix tots els casos.

Relay.channel Relay.lean 131

El post inevitable ocupa un punt diferent de la font i transmet prou informació per distingir cada cas.

Relay.chosen\_iff Relay.lean 135

Una persona és el primer intermediari inevitable que busquem si i només si la connexió passa efectivament per aquesta persona.

Relay.timing Relay.lean 141

En aquest experiment una nova resposta requereix l'enviament després del límit original i la recepció per la nova data límit. Aquestes condicions també són suficients.

Relay.involved Relay.lean 170

Cada post humà dóna la seva sortida al mateix temps. Exigir que només parlin els vius és equivalent a exigir que totes aquestes persones estiguin vives quan envien.

Cases.died Cases.lean 26

En tots dos calendaris la persona que vam triar estava viva abans i morta el primer dia.

Cases.recovered Cases.lean 30

En aquests calendaris, el canvi per a un posterior retorn a la vida determina exactament si la persona escollida torna a viure.

Cases.still Cases.lean 39

En el calendari sense retorn a la vida, aquesta persona roman morta des del primer dia.

Cases.old Cases.lean 57

Un registre fet amb antelació permet que la persona torni a viure més tard o que romanguin morts per sempre. Tots dos casos encaixen en l'experiment.

Cases.newTrial Cases.lean 62

L'alternativa en la qual la persona torna a viure i dóna una nova resposta en el moment també compleix totes les condicions.

Cases.late\_but\_old Cases.lean 67

Cap retard en la lliurament de l'enregistrament anterior fa que sigui una nova resposta en el sentit d'enregistraments anteriors idèntics seguits de respostes diferents.

## 62

**Com funciona un guió escollit de manera anticipada?**

Envia un número al principi. Un sistema automàtic l'utilitza per seleccionar una resposta. Aquesta construcció permet qualsevol taula de consulta i deixa oberta la seva viabilitat en el món real.

Archive.coding Archive.lean 38

Posar un marcador de format comú en cada registre públic i encara podem dir quin contingut original era el mateix.

Archive.key\_read Archive.lean 42

Donar a cada prova un número propi. Llegint-la una vegada distingeix les proves.

Archive.read Archive.lean 47

Si els registres públics eren diferents des del principi, aplicar el mateix format de publicació els manté diferents.

Archive.key\_iff Archive.lean 51

En aquesta construcció, dos assajos diferents poden tenir històries idèntiques a la font o al post clau només abans que s'enviixi el número.

Archive.causal\_iff Archive.lean 67

Podem publicar tots els registres a temps sense utilitzar informació futura abans exactament quan diferents assaigs tenen resultats idèntics abans que arribi el número.

Archive.laws Archive.lean 89

Quan els assajos tenen registres diferents i no hi ha diferències abans que arribi el nombre, el nostre sistema compleix tots els requisits per a la xarxa.

Archive.role Archive.lean 99

El sistema preconfigurat encara té una font comuna vàlida i un post inevitable que transmet tota la informació distintiva.

Archive.active Archive.lean 105

Mentre tothom estigui viu quan es lliuri el número, la publicació automàtica posteriorment respectarà la regla que les persones només parlin en persona mentre estiguin vives.

Archive.fresh\_iff Archive.lean 112

Amb l'ordre temporal correcte, una nova diferència apareix exactament quan el nombre surt després del límit original i els registres públics difereixen pel nou termini.

## 63

**Quant de temps necessitem un registre públic?**

Sense un límit independent sobre quan es va triar el guió, podem mantenir cada missatge públic exactament igual i donar resultats oposats per a la vida.

Archive.recordable Archive.lean 147

Suposem que cada judici té un registre públic distint. Si assignem números al principi, podem donar aquests registres exactes si la persona torna a la vida més tard o no.

Archive.no\_public\_test Archive.lean 155

Deixeu que el guió sigui escollit amb antelació i fins i tot un registre públic de qualsevol longitud pot encaixar en dos calendaris de vida oposats. Tots dos passen les revisions de la xarxa.

Archive.compatible\_live Archive.lean 163

Alguns registres que només divergeixen després també poden provenir d'una persona que ha tornat a la vida i respon al moment. Aquestes reuneixen les condicions per a una resposta realment nova.

Archive.remove\_duplicates Archive.lean 171

Tractar registres públics idèntics com una única sortida. Cada assaig original encara pot recuperar el seu registre complet.

Archive.nobody Archive.lean 184

En una història de dues persones, una mor i es queda morta mentre que l'altra es queda viva. Ningú viu després de la mort.

Archive.stronger\_target Archive.lean 194

Si permetem que es preparin per endavant, ni tan sols un registre que segui una ruta personal especificada pot garantir cap afirmació més forta que requereixi que algú visqui de nou després de la mort.

Archive.existence\_only Archive.lean 202

Si una reivindicació requereix que almenys una persona visqui de nou després de la mort, la mera existència d'alguna cosa no pot establir-ho en tots els dominis no buits i en tots els calendaris de la vida.

Archive.both\_signs Archive.lean 209

En el mateix domini no buit podem arreglar que algú torni a viure després de la mort o que ningú ho faci.

Archive.all\_logs Archive.lean 217

Si permetem una elecció anticipada d'un guió i taules de consulta il·limitades, cada conjunt de registres públics permet resultats oposats per a la vida. Això inclou registres repetits.

## 64

**Què pot excloure el mateix missatge?**

Fixar el registre públic difereix de fixar els registres complets en cada punt. Fins i tot aquest últim pot deixar la vida posterior sense tranquil·litat.

Cases.fresh Cases.lean 70

L'exemple d'una resposta al lloc compleix el requisit d'enregistraments anteriors idèntics i de noves respostes diferents el segon dia.

Cases.same\_visible\_history Cases.lean 73

Una gravació anterior i una resposta en el lloc poden utilitzar el mateix cablejat i donar registres idèntics a cada terminal públic en tot moment.

Cases.output\_is\_sensitive Cases.lean 79

Fins i tot les respostes que reflecteixen amb exactitud dues entrades diferents poden haver estat registrades amb antelació.

Cases.both Cases.lean 86

Fixar els noms, les rutes i tots els missatges de la xarxa. Encara tenim un calendari on la persona torna a viure i un altre on mai ho fa.

Cases.even\_identified Cases.lean 94

Fins i tot si la mateixa persona compleix els papers de font i missatger, el registre anterior encara permet ambdós resultats per a la vida.

Cases.strong\_independence Cases.lean 100

Totes aquestes condicions estructurals, juntament amb una mort confirmada, no garanteixen ni una posterior recuperació de la vida ni una absència continuada de la vida.

Cases.stronger Cases.lean 108

Si una afirmació més forta requereix que la persona escollida visqui de nou després de la mort, les condicions compartides per aquests experiments tampoc poden garantir aquesta afirmació més forta.

Cases.from\_existence Cases.lean 113

En aquest model, el fet de tenir un domini no buit no pot establir afirmacions que fins i tot les condicions experimentals més fortes no poden establir.

Cases.next\_life Cases.lean 120

Suposem que només aquesta persona pot parlar en persona al post, la persona és morta el primer dia i una resposta genuïnament nova apareix el segon dia. La persona està viva el segon dia.

## 65

**En quin dia es torna a la vida per primera vegada?**

Testar una resposta automàtica, una persona que compleix dos papers i els mateixos registres sota diferents cablejades per separat. La data encara necessita proves per a ambdós límits.

Cases.realized Cases.lean 128

Podem escriure un exemple matemàtic concret de l'argument condicional anterior. Les seves premisses encaixen.

Cases.machine Cases.lean 131

Deixar que una màquina respongui després que la persona mori i fins i tot una resposta realment nova després no dóna cap garantia que la persona estigués viva de nou.

Cases.no\_identification Cases.lean 139

Conserva l'experiment complet, la mort i la nova resposta posterior. Una persona pot omplir tant la font com el post, o dues persones poden omplir-los per separat.

Cases. same\_records\_different\_gate Cases.lean 148

Mantingui els missatges en cada punt i canviï només el cablejat. Una persona diferent pot esdevenir la que ha de passar per cada ruta.

Calendar.unique\_time Calendar.lean 19

Després d'una mort, dues dates diferents no poden ser el primer dia de la vida.

Calendar.interval Calendar.lean 22

Per establir un primer retorn en un dia determinat, descartar la vida en el període intermedi i confirmar la vida per aquell dia. Tots junts, aquests també són suficients.

Calendar.third\_iff Calendar.lean 34

Compta el dia de la mort com el primer dia. Un primer retorn el tercer dia significa exactament que la persona encara està morta el segon dia i viva el tercer dia.

Calendar.date Calendar.lean 48

Si la persona és morta cada dia anterior en l'interval i una nova resposta que requereix que la persona es verifiqui en el termini, podem identificar el primer dia de tornada a la vida.

Calendar.inclusive Calendar.lean 56

Combina la mort, l'absència de vida al segon dia, una nova resposta al tercer dia i la regla que requereix una resposta personal en una sola xarxa. Tenim un primer retorn al tercer dia i un temps de vida després de la mort.

## 66

**Com precisament una nova resposta fixa el dia?**

Mantingui les respostes fixes i canvieu només el calendari de la vida. Trobem les entrades que han de dir "viu" i les que poden quedar en blanc.

Calendar.dies Calendar.lean 73

Qualsevol que sigui la data de retorn després del dia 1 que escollim per a aquest calendari, el dia 1 compleix la definició de ser mort.

Calendar.when Calendar.lean 76

En un calendari on la vida es reprèn i continua des d'un dia determinat, aquest és realment el primer dia de tornada a la vida.

Calendar.test\_at Calendar.lean 84

Si la persona torna en el moment de l'enviament i envia en el moment de la recepció, la mort, el discurs personal i la transmissió poden complir les condicions en aquest tipus d'experiment.

Calendar.any\_time Calendar.lean 91

Mantingui la nova resposta i totes les dades d'enviament fixes. La primera tornada a la vida pot caure en qualsevol dia després del dia 1 fins al dia de la resposta.

Calendar.fixed\_data Calendar.lean 98

La mateixa resposta al tercer dia s'ajusta tant a una devolució al segon dia com a una primera devolució al tercer dia.

Calendar.actual\_third Calendar.lean 106

Un exemple concret té la mort el primer dia, no hi ha vida el segon dia, una nova resposta el tercer dia i un primer retorn aquell dia. Aquestes condicions poden mantenir-se juntes.

Coverage.sound Coverage.lean 26

"Una persona només pot parlar mentre és viva" requereix exactament que cada moment de la parla personal es compti entre els moments de la vida.

Coverage.range Coverage.lean 31

Donat el temps conegut per ser viu i l'abast de la vida possible, els calendaris permesos es troben exactament entre aquests límits i inclouen cada dia de discurs personal.

Coverage.extremes Coverage.lean 38

Sempre que les condicions tenen una solució, tant el conjunt més petit com el més gran possible de dies vius donen calendaris vàlids.

Coverage.complete Coverage.lean 47

Per molt que esmenem les dates, per comprovar si els estats requeris es mantenen en cada calendari permès només hem de comprovar els dos calendaris extrems.

## 67

**Fins on podem estendre el registre d'activitat?**

Compara preguntar sobre cada interval amb preguntar moltes vegades o fins i tot infinitament moltes vegades.

Coverage.forced Coverage.lean 57

Sense cap altra llei sobre la vida, un dia està garantit per ser un dia de vida exactament quan el registre existent o el discurs personal confirmat ho requereix.

Coverage.excluded Coverage.lean 61

Quan les restriccions s'ajusten, la persona ha de ser morta en un dia determinat exactament quan l'interval de vida permès l'excluixi.

Coverage.after\_iff Coverage.lean 65

Per garantir la vida almenys una vegada després d'un dia determinat, un registre o un discurs personal ha de forçar almenys un dia posterior a ser un dia de vida.

Coverage.finite\_limit Coverage.lean 74

Si les garanties independents i els missatges personals s'aturen en una data finita, sempre podem afegir un dia posterior sense vida. La vida per sempre continua sense ser provada.

Sequence.earlier Sequence.lean 15

Quan els registres anteriors de dos assaigs coincideixen en tot, podem moure el límit abans i la diferència posterior en respostes encara es manté.

Sequence.forever Sequence.lean 21

La mort, l'absència continuada de vida al dia següent, un paper personal necessari i respostes genuïnament noves cada dia des del tercer dia en endavant són suficients per establir la vida continuada dia a dia des del tercer dia.

Sequence.past Sequence.lean 46

Un sistema que envia només un senyal en un moment donat en cada assaig pot operar íntegrament amb la informació que ja està disponible en cada moment.

Sequence.laws Sequence.lean 53

Si totes les proves tenen temps de senyal diferents, aquesta disposició de senyal únic compleix les condicions de la xarxa.

Sequence.base Sequence.lean 67

Fins i tot amb un senyal per assaig, podem tenir una font comuna i un post inevitable que transmet tota la informació.

## 68

**Un continu corrent de respostes i una vida continuada.**

Testar cada dia des del tercer dia dóna la garantia més forta sobre el temps. Per identificar la persona, necessitem dos registres de permís que es superposen.

Sequence.voice Sequence.lean 74

Aquests assajos compleixen la regla de la parla personal si i només si cada orador està viu en cada moment en què aquesta persona podria parlar.

Sequence.ask Sequence.lean 84

Compara un assaig amb un senyal anterior a un altre amb un senyal posterior. Podem detectar una nova diferència quan el senyal anterior s'esgota.

Sequence.repeated Sequence.lean 100

Disposar les proves de manera que un senyal sigui possible cada dia a partir del tercer dia. Llavors podem provar noves respostes dia a dia.

Sequence.achieved Sequence.lean 106

Donem un exemple concret de complir totes les condicions de la xarxa amb mort el primer dia, cap vida el segon dia i una prova de noves respostes cada dia a partir del tercer dia.

Sequence.intermittence Sequence.lean 120

Fins i tot infinites respostes noves vàlides en els dies tres, cinc, set i així successivament deixen espai per a un dia sense vida en el mig.

Identification.utterance Identification.lean 20

Quan els assajos difereixen només d'un interval i els registres idèntics anteriors donen lloc a diferents respostes noves, el correu inevitable en realitat envia alguna cosa en aquest interval en almenys un assaig.

Identification. earlier\_source Identification.lean 38

En aquesta xarxa determinista, comprovar que els registres anteriors coincideixen a tota la xarxa és equivalent a comprovar només els registres anteriors a la font comuna.

Identification.listed Identification.lean 46

Si només les persones que figuren en la llista poden enviar missatges, la persona que es troba en el lloc inevitable en l'interval de la nova resposta ha d'estar en la llista.

Identification.identify Identification.lean 54

Dos intervals donen noves respostes. Si la mateixa persona ocupa el mateix lloc i només hi ha un candidat en les dues llistes de persones elegibles, podem identificar aquesta persona.

## 69

**Com poden dues proves identificar B?**

Després de l'argument general per identificar una persona, comproveu tres candidats fixos un per un. Una llista ens diu qui és elegible. Encara hem d'establir qui va actuar.

Identification.named\_date Identification.lean 63

Utilitza la xarxa i les dues respostes per identificar el lloc comú i la persona que el té. Afegeix la mort confirmada, no hi ha vida al segon dia i la regla de la paraula personal per establir un primer retorn al tercer dia.

Identification. named\_series Identification.lean 81

També requereix una prova per a noves respostes en cada interval des del tercer dia. Després, la vida continua per a la mateixa persona identificada per les dues llistes.

Lists.overlap Lists.lean 38

Només B pot estar en les llistes de persones elegibles en ambdós intervals.

Lists.not\_single Lists.lean 41

Cada llista té dues persones elegibles. Cap de les dues llistes identifica un candidat únic.

Lists.past Lists.lean 46

L'experiment de tres persones mai utilitza informació que arriba només més tard.

Lists.laws Lists.lean 56

Aquest diagrama de cablejat per a tres persones compleix totes les condicions per a la transmissió.

Lists.pin Lists.lean 69

En aquest dispositiu, sempre que un post humà envia un senyal, el cablejat identifica el post B i l'hora assignada a aquesta prova.

Lists.access Lists.lean 79

Cada sortida personal del dispositiu compleix els requisits d'elegibilitat en el moment en què es produeix.

Lists.personal Lists.lean 84

Amb B al capdavant, cada sortida humana del dispositiu es produeix mentre la persona responsable està viva.

Lists.before Lists.lean 89

En l'exemple B estava viu abans, mort el primer dia i encara mort el segon dia.

## 70

**Repartir-se els papers com a contraexemple a la definició anterior de temps**

Comença per veure l'exemple de tres persones, i després compara el calendari de la vida amb el llibre anterior. La comparació importa les interpretacions anteriors per separat.

Lists.repeated Lists.lean 92

En cada interval des del tercer dia en endavant podem trobar dos judicis amb històries idèntiques fins a aquest punt i respostes diferents després.

Lists.realized Lists.lean 110

En l'exemple que vam construir, trobem un primer post inevitable i identificem B com el seu titular. Hem establert que B torna a la vida el tercer dia i segueix viu el quart dia.

Lists.continued Lists.lean 116

L'experiment de tres persones també compleix les condicions per continuar la prova cada dia. Això estableix la continuïtat de la vida des del tercer dia en endavant.

Lists.relay Lists.lean 124

Que A i C es tornin. Una persona viva i autoritzada encara envia cada missatge, mentre que B pot romandre morta durant tot el temps.

Comparison.exact17 Comparison.lean 28

Segons la lectura adoptada en el llibre anterior, el punt 17 és equivalent a un primer retorn a la vida d'acord amb la naturalesa humana en el tercer dia.

Comparison.transport17 Comparison.lean 36

Una vegada que comparem la persona i el dia de la mort explícitament, el punt 17 del llibre anterior i el primer retorn el tercer dia del nou calendari s'impliquen entre si.

Comparison.pattern17 Comparison.lean 41

El llibre anterior ja requereix la vida per continuar. Un cop el punt 17 es manté, això estableix l'estat de cada dia després de la mort.

Comparison.projection Comparison.lean 56

Compara el calendari de la vida amb el dia de la mort. Qualsevol calendari que s'ajusti al punt 17 també pot encaixar un exemple del llibre anterior on es mantenen tots els 31 punts. Aquest resultat es refereix només a aquesta columna.

Comparison.instantiates Comparison.lean 68

L'exemple amb vida continuada des del tercer dia coincideix amb la columna de temps d'un model en el llibre anterior que compleix tots els 31 elements.

## 71

**Comparació amb la partida 17 del volum anterior**

Consulteu només el calendari de la vida des del dia de la mort. Encara hem de subministrar les altres condicions del llibre anterior per separat.

Comparison.never Comparison.lean 73

El calendari sense retorn a la vida no pot encaixar amb el punt 17 del llibre anterior.

Comparison.old\_independent Comparison.lean 77

El mateix missatge i persona enregistrats poden encaixar en dos calendaris. Una coincideix amb la columna de temps de l'exemple anterior complet. L'altre no arriba ni al punt 17.

Comparison. fresh\_independent Comparison.lean 87

Fins i tot quan es estableix una nova resposta i un retorn real a la vida després de la mort, la primera data pot variar. Un calendari compleix les condicions de temps anteriors i un altre no.

Comparison.alternative Comparison.lean 102

Una vegada que coincideixi amb la persona i l'hora, confirme l'absència de vida el segon dia i una nova resposta personal el tercer dia. El punt 17 segueix en la lectura anterior.

Comparison.nonvacuous Comparison.lean 111

Un conjunt de dades vàlids realment compleix aquests requisits addicionals junts. La conclusió és que no hi ha cap contradicció entre les condicions.

Comparison.complete\_time Comparison.lean 121

Amb noves respostes cada dia i els altres requisits en lloc, el calendari pot encaixar un model anterior complet. L'exemple anterior encara subministra les altres columnes.

Comparison.gaps\_matter Comparison.lean 132

Fins i tot amb una primera resposta al tercer dia, el calendari amb buits entre dies alterns de respostes no compleix el requisit anterior de continuïtat. No pot encaixar amb la lectura completa del punt 17.

Comparison.read\_day Comparison.lean 143

Escolliu qualsevol data i persona. Amb una coincidència genuïna entre els calendaris, podem comprovar la afirmació sobre el primer retorn a través d'ells.

## 72

**Tornem a la suposició que alguna cosa existeix**

En qualsevol domini no buit podem omplir dos calendaris oposats de la vida si les altres condicions matemàtiques deixen el calendari lliure.

Comparison.named\_route Comparison.lean 150

Deixem obert quin és el paper decisiu. A partir de la xarxa, les dues llistes de qualificacions i la nova resposta, es deriva qui assumeix la tasca i que la primera recuperació es produeix al tercer dia. Identificar aquesta persona amb la de l'anterior volum requereix un argument separat.

Comparison.three\_people Comparison.lean 161

L'exemple amb tres persones dóna un calendari coherent amb el punt 17 del volum anterior. Les dates coincideixen. Encara hem d'establir que la persona de l'experiment és el Jesús històric.

Comparison.no\_name\_rescues Comparison.lean 171

En un exemple on ningú viu després de la mort, fins i tot triar noms i dates després no pot donar-nos una correspondència amb el punt 17.

Comparison.necessary\_part Comparison.lean 186

Si el calendari de la vida i la mort d'una persona s'adapta a un model complet del volum anterior, també s'adapta al punt 17 d'aquest model.

Comparison.arbitrary\_name Comparison.lean 197

Tria qualsevol candidat. Podem fer que dos calendaris coincideixin fins al segon dia. Després d'això, un coincideix amb la columna de temps de l'exemple anterior complet i l'altre no compleix el punt 17 per a tothom.

Comparison.free\_background Comparison.lean 216

Qualsevol fons addicional amb un exemple no buit que deixa el calendari de la vida lliure encara permet aquestes dues complementacions oposades.

Comparison. from\_bare\_existence Comparison.lean 224

Un domini no buit per si sol no garanteix que algú mori i torni com requereix el punt 17 ni descarta un calendari que s'ajusti al exemple anterior complet.

Pàgines · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[L’estructura interior de l’existència](book-3-1.md#1)

[Guia de lectura](README.md) · [Llegeix junts (5)](lessons.md) · [Passatges de la Bíblia (66)](scripture.md) · [Preguntes de la Bíblia (265)](questions.md) · [El que suposem (144)](premises.md) · [El que podem concloure (49)](claims.md)
