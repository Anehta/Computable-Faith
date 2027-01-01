# Credo · 3 · L’estructura interior de l’existència · 81–92

[Guia de lectura](README.md) · [Llegeix junts (5)](lessons.md) · [Passatges de la Bíblia (66)](scripture.md) · [Preguntes de la Bíblia (265)](questions.md) · [El que suposem (144)](premises.md) · [El que podem concloure (49)](claims.md)

català · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Índex de llengua](../../LANGUAGES.md)

> Aquest text ha estat traduït per ordinador i pot contenir errors. Compareu aquesta traducció amb l’original abans d’ensenyar a partir d’ella. El text en anglès apareix on falta una traducció.

Aquesta edició de lectura segueix els números de pàgina originals. Comproveu l'original per a diagrames, fórmules i experiments.

Pàgines · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Exclusió de mostres impossibles**

Les premisses prou fortes poden ser impossibles de complir. També comprovem que almenys una màquina pot produir aquestes lectures.

Evidence.sample\_of\_pattern Evidence.lean 11

Pren qualsevol calendari complet que romangui "sí" per sempre després de la recuperació. Cada part finita des del principi compleix els requisits d'observació corresponents.

Evidence.possible Evidence.lean 14

Per a k i m positius el límit més petit que permet la mostra és k més el més petit de m i 2.

Evidence.useful Evidence.lean 28

Per a que la mostra sigui possible i per garantir la recuperació permanent, el límit ha de ser almenys k més 2 i estrictament menor que k més m.

Evidence.least\_days Evidence.lean 33

Suposem que el límit superior conegut n és almenys k més 2. La sèrie més curta de respostes que donen una garantia és exactament n menys k més 1 dia.

Evidence.every\_cut Evidence.lean 48

No importa quantes respostes sí conseqüents veiem, mentre es permetin k més m estats encara tenim un contraexemple a la garantia.

Evidence.four Evidence.lean 53

Amb quatre estats, tant les sessions de dos dies com les de tres dies de sí són possibles. Només la més llarga garanteix la permanència.

## 82

**Un rellotge de nombres enters que podem fer enrere**

El rellotge afegeix un a cada pas. Fixar el zero i preservar tant el pas com el punt de partida. Només queda la funció d'identitat. Encara podem canviar la prova per llegir el rellotge.

Shift.reversible Shift.lean 16

Afegir un a cada pas de la recta dels enters mai fusiona estats i cada posició té un predecessor.

Shift.forwards Shift.lean 19

Comença a zero en la línia dels enters i afegeix-hi un cada dia. El nombre del dia coincideix amb el nombre sencer assolit.

Shift.unbounded Shift.lean 26

El rellotge d'enters visita un estat nou per sempre. Cap límit finit cobreix els seus estats assolibles.

Shift.commutant Shift.lean 32

Cada funció del rellotge d'enters a si mateixa que conserva el seu pas desplaça tota la línia per una distància fixa.

Shift.rigid Shift.lean 55

Si també mantenim el zero fix, fins i tot el desplaçament ha de ser zero. Cada punt es queda on és.

Shift.without\_origin Shift.lean 60

Sense punt de partida designat, una propietat inalterada sota cada renomenatge que conserva passos dóna la mateixa resposta en qualsevol dos punts.

Shift.template Shift.lean 70

Un rellotge de nombre sencer i una prova fixa poden produir una interrupció de qualsevol longitud escollida seguida d'un sí permanent.

Shift.alternative Shift.lean 77

Una altra prova concorda al llarg del passat infinit fins a l'últim dia d'interrupció i després mai més diu que sí.

Shift.any\_horizon Shift.lean 91

Tria qualsevol últim dia d'observació. Sempre podem canviar a una prova que concordi durant tot el dia i que es desconeixi immediatament després.

Shift.unforced Shift.lean 103

Fixar el rellotge de nombres enters i el punt de partida. Canviar només la prova pot produir qualsevol calendari des de zero en endavant.

## 83

**Informació oculta al principi**

Utilitzeu el mateix pas reversible i el mateix test fix. Aquesta vegada l'estat inicial conté un interruptor que les lectures anteriors encara no han revelat.

Hidden.orbit Hidden.lean 18

En un estat que inclou un interruptor, un pas canvia només l'hora. L'interruptor es queda.

Hidden.reversible Hidden.lean 20

Fins i tot amb l'interruptor inclòs en l'estat complet, encara podem rastrejar cada pas enrere.

Hidden.state\_at Hidden.lean 25

Comença amb l'interruptor en una posició. Després d'un nombre determinat de dies arribem a la data corresponent amb el interruptor sense canvis.

Hidden.twin Hidden.lean 33

Ambdues configuracions d'interruptor coincideixen en el passat fins a l'últim dia d'interrupció. Després, un dóna un sí permanent i l'altre mai dóna un sí de nou.

Hidden.both\_gaps Hidden.lean 50

Ambdós punts de partida encaixen realment amb el sí inicial i la següent interrupció. Les premisses són coherents.

Hidden.two\_outcomes Hidden.lean 54

Sota la mateixa regla i prova, un punt de partida finalment dóna un sí per sempre mentre que l'altre mai dóna un altre sí.

Hidden.same\_full\_state Hidden.lean 61

Si els estats complets en dos moments coincideixen, les lectures després d'un nombre igual de passos addicionals també coincideixen.

Hidden.externally\_distinct Hidden.lean 67

Cap traducció pot preservar tant el pas diari com la lectura mentre es pren el primer punt de partida al segon.

## 84

**Un límit inferior en els dos camins combinats**

Un calendari es recupera permanentment a temps. Un altre està d'acord a través del tall però després no coincideix. Comptar tots els estats visitats pels dos camins junts.

Diverge.mismatch Diverge.lean 16

Si dos registres en una màquina comencen igualment, una ranura fosca anterior no pot compartir el seu estat amb una ranura observada posteriorment en l'altre camí. Per a la franja inicial comproveu la lectura següent també.

Diverge.bad\_segment Diverge.lean 34

En el camí que fallarà més tard, cada estat des de zero fins a excloure l'últim sí conegut ha de ser distint.

Diverge.aligned Diverge.lean 41

Si els camins es troben en horaris coincidents o el camí que falla s'uneix al tram permanent de l'altre camí massa aviat, no poden divergir com es requereix.

Diverge.apart Diverge.lean 53

Cap dels primers k més 2 estats en el camí de recuperació permanent pot ser compartit amb els primers k més m estats en l'altre camí.

Diverge.cost Diverge.lean 63

Afegeix els dos conjunts d'estats disjunts. Una màquina ha de tenir espai per al menys dues vegades k més m més 2 estats.

## 85

**Pot la mateixa màquina acomodar dos futurs?**

La mateixa línia amb un punt final, dos punts de partida i un conjunt de lectures. Haver vist almenys un senyal de recuperació és important.

Common.offset Common.lean 17

Que dos punters seguin la mateixa línia recta. El punter principal comença a la ranura k més m i s'atura a l'última ranura.

Common.persistent Common.lean 27

Des del punt de partida principal obtenim exactament k slots foscos seguits per llum permanent.

Common.early Common.lean 36

Des del punt inicial de la darrera les lectures poden coincidir amb el primer camí a tota la mostra, sempre que ja s'hagi observat una certa recuperació.

Common.extinguished Common.lean 45

Un espai després de l'última observació, el punter darrere dóna no de nou.

Common.witness Common.lean 53

Sota la mateixa regla i lectures, aquests dos punts de partida donen realment el desacord necessari.

Common.budget Common.lean 62

Una recta amb dues vegades k més m més 2 estats té espai per a ambdós camins.

Common.sharp Common.lean 72

Una vegada que hem observat la recuperació, una màquina compartida pot produir aquest desacord exactament quan té almenys dues vegades k més m més 2 estats.

Common.against\_known Common.lean 78

Suposem que sabem que un punt de partida dóna una recuperació permanent i el nombre total d'estats cau per sota del llindar de desacord. Un altre punt de partida que coincideixi amb la mostra també ha d'encaixar en tot el calendari.

Common.seven\_or\_eight Common.lean 85

Després de dos dies de no seguits per dos dies de sí, set estats compartits no poden acollir ambdós futurs. Vuit pots.

## 86

**Quan encara no hem vist una sola recuperació**

Tractem m igual a zero per separat. La construcció de la pàgina anterior necessita una m positiva.

Before.disjoint Before.lean 9

Abans de veure cap recuperació, les dues primeres ranures de l'altre camí tampoc poden compartir els primers k més 2 estats necessaris pel camí permanent.

Before.cost Before.lean 32

Compta ambdós punts de partida junts. Aquesta ambiguïtat requereix almenys k més 4 estats complets.

Before.on\_time Before.lean 62

En l'exemple addicional, començar a zero ens porta a l'extrem a temps i ens deixa allà.

Before.waits Before.lean 72

El segon punter comença a la ranura k més 2 i primer es mou a una ranura d'espera especial.

Before.range Before.lean 77

Si mai es llança, el segon punter es queda en la ranura d'espera des del primer pas en endavant.

Before.later Before.lean 87

Si es deixa anar, el segon punter es uneix al camí original fins al punt final un pas més tard.

Before.different Before.lean 98

Les dues configuracions per al llançament donen al segon punter o bé cap resposta sí més o una tornada un dia més tard del previst.

Before.witness Before.lean 110

Ambdós exemples de desacord, un dia tard i cap retorn, utilitzen només k més 4 estats.

Before.zero\_boundary Before.lean 139

Abans de veure cap recuperació, el límit inferior exacte per a un model amb desacord és k més 4.

Before.all\_lengths Before.lean 147

Abans del primer nou sí, el límit inferior és k més 4. Després de veure un nou sí es converteix en dues vegades k més m més 2.

## 87

**Cada lectura d'ara endavant**

Una màquina té un punt de partida, un pas i una prova per llegir-la. Dos estats es poden distingir si donen lectures diferents en algun dia futur.

Observer.suffix Observer.lean 27

Començar a gravar de nou en l'estat assolit després de n passos. Llegim la part del registre original des de l'emplaçament n en endavant.

Observer.shift Observer.lean 32

Fes un pas des d'un estat donat i després comença a llegir. Això deixa exactament la primera entrada del registre original.

Observer.preserves Observer.lean 38

Una traducció que conserva passos i lectures també conserva totes les lectures futures de cada estat.

Observer.agreement Observer.lean 44

Compari els punts de partida també i tots els calendaris abans i després de la traducció coincideixen.

Observer.route Observer.lean 48

Una traducció que conserva el començament i el pas coincideix amb els estats complets que les dues parts visiten cada dia.

Observer.one\_route Observer.lean 52

Si cada estat és accessible des del principi, com a màxim una traducció pot preservar el punt de partida, el pas i les lectures.

Observer.into\_reduced Observer.lean 58

Suposem que tots els estats de tots dos costats són alcançables i el futur distingeix els estats del costat receptor. Els registres idèntics donen una traducció única que cobreix tot aquest sistema.

## 88

**Com podem eliminar les diferències que no podem veure?**

Substitueix cada estat amb tot el registre futur començant per allà. Els registres diferents donen el nombre mínim d'estats distingibles que necessitem, tot i que alguns estats interns poden romandre amagats.

Minimal.reconstruction Minimal.lean 10

Dues màquines amb tots els estats redundants eliminats donen el mateix registre exactament quan hi ha una coincidència única de les seves estructures senceres.

Minimal.path Minimal.lean 34

Pren les restes de les parts d'un calendari com a estats. Després de n passos tenim la part que comença a la ranura n.

Minimal.actual Minimal.lean 44

Una màquina construïda a partir de les parts restants llegeix el calendari original dia a dia.

Minimal.reduced Minimal.lean 50

Cada una d'aquestes parts és accessible, i qualsevol dues parts diferents donen lectures diferents en algun moment.

Minimal.compress Minimal.lean 62

Si cada estat de la màquina original és accessible, hi ha una manera única de mapejar-lo a la màquina mantenint només les continuacions distingibles.

Minimal.tails Minimal.lean 67

La màquina reduïda té com a màxim n estats exactament quan dues de les primeres n més 1 contínuacions coincideixen.

Minimal.lower Minimal.lean 74

Cada límit superior dels estats alcançables d'una màquina que produeix el mateix calendari ha de cobrir el conte d'estats de la màquina reduïda.

Minimal.exact\_memory Minimal.lean 79

Podem produir el calendari amb com a màxim n estats? Només cal comprovar si la màquina estàndard construïda a partir de les possibles continuacions encaixa dins d'aquest límit.

Minimal.price Minimal.lean 86

Per a la recuperació permanent després de k slots foscos consecutius amb k positiu, la màquina reduïda necessita exactament k més 2 estats.

Minimal.invisible Minimal.lean 95

El mateix calendari pot venir d'una sèrie de passos finits o d'un rellotge d'enters que visita noves posicions per sempre.

## 89

**Quina pista ens pot donar el calendari sobre la identitat?**

La primera posició ja ha estat identificada de manera independent. En la recerca del segon, distingeix entre provar només una mostra finita i saber per endavant que algú encaixa en tot el calendari.

Identify.source Identify.lean 14

Si la correspondència coneguda per a la primera persona ha de romandre fixa, la font d'una segona posició distinta ha de ser una persona qualificada diferent.

Identify.one\_match Identify.lean 19

Amb tres de cada costat i el primer ja identificat, tot el partit és únic exactament quan només un dels altres dos es qualifica.

Identify.detect Identify.lean 48

Quan cada camí utilitza menys estats que el llindar d'observació, un candidat que passa la mostra és equivalent a una coincidència única que s'ajusta al calendari complet.

Identify.known\_source Identify.lean 56

Suposem que ja sabem exactament que una persona encaixa en tot el calendari i les dues juntes tenen massa pocs estats per amagar un desacord. Llavors només aquesta persona pot passar la mostra.

Identify.zero\_known Identify.lean 63

Si encara no hem vist la recuperació però encara sabem exactament que una persona s'ajusta, un conte combinat per sota de k més 4 estats també ens permet identificar aquesta persona de la mostra.

Recognition.fits Recognition.lean 16

Donar als dos candidats punts de partida en el mateix sistema. Ara podem utilitzar el límit combinat per a dos camins en l'exemple de tres persones.

Recognition.distinguishes Recognition.lean 25

En un parell de camins que divergeixen, exactament una persona encaixa en tot el calendari, però la mostra finita no pot identificar aquesta persona de manera única.

Recognition.sharp Recognition.lean 39

Si sabem exactament que una persona encaixa en el registre complet, l'estat precís que garanteix la identificació per observacions finites depèn si ja hem vist la primera recuperació.

Recognition.demo\_small Recognition.lean 58

En la demostració, el camí des del punt de partida de qualsevol persona visita al màxim quatre estats complets.

Recognition.demo\_sample Recognition.lean 68

Només una de les altres dues persones de la manifestació diu no els dos primers dies i sí des del tercer fins al cinquè dia.

Recognition. demo\_identifies Recognition.lean 75

En aquest exemple, donada la primera persona i una segona posició distinta, la mostra finita determina una taula única de coincidències vàlida.

## 90

**L'operació original del volum anterior i la partida 8**

Les comparacions que es mostren a continuació importen els dos primers llibres per separat. Aquí comparem l'operació de valor únic en aquest llibre amb el sistema de generació anterior i preguntem si l'operació sola pot resoldre tres noms.

Calibration.number Comparison.lean 14

Els dos llibres expressen "exactament tres persones" de manera diferent. Comprovar cada part mostra que les expressions són equivalents.

Calibration.generation Comparison.lean 23

Les condicions de reflexió i generació en el llibre anterior són suficients per fer que la seva operació d'aparellament compleix els requisits d'intercanvi i reanomenament arbitrari d'aquest llibre.

Calibration.all\_choices Comparison.lean 37

Pren l'operació d'aquest llibre i triar qualsevol de dues persones diferents com el punt de partida i la seva contrapartida. Podem completar un sistema que compleix les condicions de la generació anterior.

Calibration.forget\_origin Comparison.lean 50

Amb més d'una persona, deixa de banda el punt de partida i la reflexió. Les condicions de l'operació restant són exactament les nostres dues regles.

Calibration.built\_in Comparison.lean 60

La interpretació anterior inclou les condicions de generació per definició. L'operació que porta automàticament compleix les noves regles.

Calibration.eight Comparison.lean 63

El punt 8 del llibre anterior diu que el Pare, Jesús i l'Esperit Sant són diferents i junts representen les tres persones en qüestió.

Calibration.named\_points Comparison.lean 67

Sota els rols que es donen en el punt 8, aplicant l'operació original al Pare i Jesús dóna la persona restant.

Calibration.every\_eighth Comparison.lean 76

Una vegada que especifiquem quines dues persones del nou model corresponen al Pare i Jesús, la tercera correspondència i tota la taula són úniques.

Calibration.no\_second Comparison.lean 82

Identifica només el pare i dues coincidències encara conserven tota l'operació. Un d'ells correspon a una persona determinada amb Jesús i l'altre no.

## 91

**Les lectures diàries en el punt 17**

Compara només la columna que registra la vida humana des del dia de la mort en el model anterior. La seva interpretació ja requereix que la vida continuï després de la recuperació.

Calibration.Days.clock Comparison.lean 100

Compta el dia de la mort com el primer dia. Afegeix un sí inicial a l'antic registre amb un sí des del tercer dia en endavant per obtenir el nou patró.

Calibration. Days.projection Comparison.lean 115

En la columna que és coherent tant amb el punt 17 del volum anterior com amb el model de tots els 31 punts, afegint el sí inicial dóna una sèrie ininterrompuda de respostes sí que comencen precisament el tercer dia.

Calibration. Days.admissible Comparison.lean 121

Algun test fix pot coincidir amb una columna de calendari del model anterior juntament amb el dia zero exactament quan l'estat complet del dia dos mai es repeteix.

Calibration.Days.same\_law Comparison.lean 128

Si els dos primers dies de no són possibles, la regla fixa no pot obligar a cada prova permesa a encaixar en el calendari del punt 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Si un pas mai fusiona estats i obtenim el calendari incloent el dia zero i el punt 17, cap límit superior finit pot cobrir els estats.

Calibration. Days.hidden\_state Comparison.lean 139

Sota la mateixa regla i prova, dues configuracions de commutador donen registres anteriors idèntics. Un coincideix amb el calendari d'un model que reuneix tots els 31 elements. L'altre no arriba ni al calendari del punt 17.

Calibration.Days.enough Comparison.lean 148

Amb un màxim de quatre estats, passar la mostra pel dia cinc ens dóna un model de tots els 31 elements que coincideixen amb aquesta columna.

Calibration. Days.insufficient Comparison.lean 152

El quadril de quatre posicions amb la llum encesa als dies tres i quatre no pot encaixar en tot el calendari de l'anterior punt 17.

Calibration. Days.arbitrary\_length Comparison.lean 160

Sense cap limitació en els estats, qualsevol sèrie finita de respostes observades sí permet dues continuacions. Un coincideix amb la columna i un no coincideix.

## 92

**Comparar la identitat i el calendari junts**

Encara comparem només una identitat i una columna de calendari. El model anterior compleix els 31 elements. Altres dades que coincideixen amb aquestes dues característiques encara necessiten fonaments independents per a tots els 31.

Calibration.Joint.dated Comparison.lean 182

Per a un model anterior concret que ja compleix el punt 17, el calendari d'aquest llibre és equivalent a un sí al dia zero i un acord dia a dia des de la mort en endavant.

Calibration. Joint.coordinate Comparison.lean 188

Una vegada que fixem les condicions del calendari anterior, comparar tant la primera persona com les lectures diàries és equivalent a la condició del nou projecte per a coincidir amb dues posicions.

Calibration. Joint.identification Comparison.lean 195

Si el model anterior compleix tots els 31 elements i cada camí visita al màxim quatre estats, un candidat únic que passa la mostra dóna exactament una manera de coincidir amb la identitat utilitzant aquesta columna.

Calibration. Joint.actual\_example Comparison.lean 201

Entre els models anteriors que vam compilar, un té una coincidència única amb la nostra demostració en primera persona i una columna de calendari.

Calibration. Joint.same\_record Comparison.lean 210

Canvia l'interruptor amagat del candidat escollit. El registre de tots durant el segon dia es manté igual.

Calibration.Joint.detected Comparison.lean 222

Amb una de les tres persones ja coincidides amb la primera, encendre l'interruptor d'una altra persona pot donar una coincidència única amb aquestes dues peces d'informació en el model anterior.

Calibration.Joint.nobody Comparison.lean 236

Amb el desenclavament, el calendari des de la mort en endavant fallarà el punt 17 del llibre anterior per a cada persona que puguem triar.

Calibration. Joint.all\_structure Comparison.lean 241

Mantingui l'operació de tres persones, la primera persona, la regla, la prova i els dos primers dies fixos. Una diferència en el tercer dia pot deixar un costat amb una coincidència única i l'altre sense cap.

Pàgines · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Algunes suposicions i la doctrina cristiana](book-4-1.md#1)

[Guia de lectura](README.md) · [Llegeix junts (5)](lessons.md) · [Passatges de la Bíblia (66)](scripture.md) · [Preguntes de la Bíblia (265)](questions.md) · [El que suposem (144)](premises.md) · [El que podem concloure (49)](claims.md)
