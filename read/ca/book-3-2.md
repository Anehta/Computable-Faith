# Credo · 3 · L’estructura interior de l’existència · 41–80

[Guia de lectura](README.md) · [Llegeix junts (5)](lessons.md) · [Passatges de la Bíblia (66)](scripture.md) · [Preguntes de la Bíblia (265)](questions.md) · [El que suposem (144)](premises.md) · [El que podem concloure (49)](claims.md)

català · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Índex de llengua](../../LANGUAGES.md)

> Aquest text ha estat traduït per ordinador i pot contenir errors. Compareu aquesta traducció amb l’original abans d’ensenyar a partir d’ella. El text en anglès apareix on falta una traducció.

Aquesta edició de lectura segueix els números de pàgina originals. Comproveu l'original per a diagrames, fórmules i experiments.

Pàgines · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Com de petita pot ser una sola màquina?**

Ara la pregunta és més estricta que en l'exemple del quadrant. Ambdós futurs han d'utilitzar una màquina amb els mateixos passos, llum i taula d'estats. Només el punt de partida pot ser diferent.

Denominar el camí amb llum permanent després de k slots foscos A. Després de la mateixa interrupció, B també roman encesa per m slots però es torna fosc més tard. Tant k com m són positius. Compta els estats diferents que visiten els dos camins junts.

Aquí tenim dues respostes no seguides de dues respostes sí. A necessita almenys quatre estats. B necessita quatre slots més que no pot compartir amb A. Colors que coincideixen només mostren que les lectures del dia coincideixen.

**Per què poden compartir tan pocs espais?**

A té k més 2 estats diferents des de la ranura zero fins al primer retorn de la llum. B necessita k més m més des de la ranura zero a través de la ranura abans de l'última llum observada. Fins i tot l'estat inicial no pot repetir-se abans. En cas contrari, la fenda fosca després de la sortida cauria dins de l'estirada il·luminada.

Els dos conjunts tampoc es poden sobreposar. Diferents trams foscos estan a distàncies diferents de la primera llum. La llum d'obertura és seguida per la foscor mentre que la llum permanent mai ho és. Si els dos camins es trobessin al mateix temps, el seu futur coincidiria per sempre i B mai més tornaria a ser fosc.

Afegeix els dos conjunts de ranures que no podem reutilitzar. Això dóna el nombre mínim d'estats per a una màquina per acomodar ambdues vies.

<code dir="ltr">Limite inferior = (k + 2) + (k + m) = 2k + m + 2</code>

Amb k i m ambdós 2 obtenim 8. El resultat anterior de 4 era per a un sol camí. Aquí comptem ambdues vies en un sistema amb dos possibles punts de partida.

## 42

**Prova una línia recta de vuit cèl·lules**

N'hi ha prou amb vuit estats? Disposar-los en una línia de l'esquerra a la dreta. Es mou un lloc a la dreta sempre que sigui possible i romandrà a l'extrem més lluny una vegada que arribi.

A comença en 4 i B en 0. La lectura sota cada ranura és fixa. A arriba primer a la fi. B creuarà un altre tram de la foscor.

| Dia | Zero | Un | Dos | Tres | Quatre | Cinc |
| --- | --- | --- | --- | --- | --- | --- |
| Posició de A | 4 | 5 | 6 | 7 | 7 | 7 |
| Posició de B | 0 | 1 | 2 | 3 | 4 | 5 |
| Llum per a A | En | Fora | Fora | En | En | En |
| Llume per a B | En | Fora | Fora | En | En | Fora |

**On els dos punters difereixen**

A es queda al final des del tercer dia. El dia quatre B arriba al punt de partida de A, encara encès. Un pas més tard, B arriba a la primera ranura fosca d'A. B també s'aturarà en un racó il·luminat, però aquest dia fosc ja desmentirà que mai més es tornarà a fer fosc des del tercer dia.

Després de dues respostes no i dues respostes sí, la resposta pot ser sí per sempre? Per permetre que dos punts de partida d'una màquina no estiguin d'acord, set estats no són suficients i vuit són suficients.

<code dir="ltr">Limiteu els dos camins a 7 estats i el desacord és impossible. Permet 8 i podem escriure una taula completa.</code>

## 43

**El cas de límit que ens hem equivocat**

I si fixem el nombre de dies de llum observats a zero? Hem de fer més que canviar la fórmula. Aquí és exactament on la primera línia recta falla.

En l'últim disseny B arriba al punt d'inici As en l'últim dia de llum observat. Però si les nostres observacions s'aturen al segon dia, no hem vist cap llum després de la interrupció. Si portem B al punt de partida il·luminat d'A en aquell dia donaria una lectura equivocada per a l'últim espai fosc.

**Afegir dos estats**

Un alambique passa per quatre estats, una llum, dues ranures fosques i una llum permanent. Donar a B un arrancador amb llum i una buida d'espera. B hi entra el primer dia i pot quedar-se el segon. Deixeu B allà per sempre i la llum no tornarà mai. En una altra versió, B entra en la primera ranura fosca d'A el segon dia i es recupera un dia més tard que A.

| Última observació | Lectures de llum observades després de la recuperació | Total mínim que permet dues continuacions |
| --- | --- | --- |
| Dia dos | 0 | 6 estats |
| Dia tres | 1 | 7 estats |
| Quart dia | 2 | 8 estats |

Fins que s'observi la recuperació, B no pot compartir les seves dues primeres posicions amb el conjunt mínim que A necessita. Dues posicions addicionals són suficients.

<code dir="ltr">Quan el m = 0, el límit inferior és el k + 4. Utilitzar 2k + m + 2 només quan m és superior a 0.</code>

Amb k igual a 2, fins i tot la fórmula equivocada dóna 6. Proveu una interrupció de tres dies i la antiga fórmula dóna 8 mentre que la nova construcció només necessita 7. Una resposta correcta a un exemple encara requereix una prova.

## 44

**Què podem reconstruir d'un diari complet?**

Imagina que realment tenim el registre des del primer dia, estenent-se infinitament cap al futur. Podem ara identificar l'estat complet darrere de cada dia?

Per cada dia, talleu aquest dia i tot el registre que segueix. Si dos d'aquests trams coincideixen de principi a fi, cap prova basada en lectures futures d'aquesta llum pot distingir aquests dos moments. Compta-les com un estat observable.

Llegeix el mateix calendari des de diferents posicions. Les quatre primeres continuacions diferents difereixen entre si. Després només veiem la mateixa llum ininterrompuda.

**Construeix una màquina a partir del diari**

Tracta cada continuïtat distinta com un estat. Llegeix la llum de la primera entrada i fes un pas deixant caure aquesta entrada. Comença amb tot el diari. La màquina ens dóna les lectures originals dia a dia. Cada estat és accessible i qualsevol dos estats diferents eventualment donen lectures diferents.

Treu els estats inaccessibles de les dues màquines i combina els estats que mai podrem diferenciar. El mateix registre complet dóna una coincidència única de tots els seus estats.

<code dir="ltr">Calendaris complets idèntics ⇔ Les dues màquines reduïdes només es diferencien per un canvi de nom</code>

Es poden mantenir diferències internes ocults. La màquina més petita amb la llum encesa des del tercer dia té exactament quatre estats. El rellotge d'enters dóna el mateix calendari amb infinit nombre d'estats.

## 45

**Identificar la segona persona d'un registre finit**

Unir els dos arguments. Tenim tres candidats. La informació independent ja ha identificat el primer. Pot una sèrie de registres deixar només un camí que coincideixi amb els altres dos?

**Prova un exemple de treball**

Suposem que cada persona visiti, com a màxim, quatre estats complets. El segon paper requereix llum a la ranura zero, dues ranures fosques seguides i llum permanent després d'això. Només tenim les lectures finites.

| Candidat | Zero | Un | Dos | Tres | Quatre | Cinc |
| --- | --- | --- | --- | --- | --- | --- |
| B | En | Fora | Fora | En | En | En |
| C | En | En | En | En | En | En |

B comença a zero en un comptador de quatre posicions. C comença a l'extrem dret. El seu registre compleix el llindar de la pàgina 37. Les mostres i el límit superior ja impliquen que B quedarà encesa, així que no cal assumir-ho per endavant. C falla el primer dia. B és, per tant, l'únic candidat per a la segona posició.

Suposem que el límit d'estat en cada camí és inferior a la suma dels dies foscos i els dies il·luminats que hem vist des de llavors. Exactament una persona que passa la prova finita és equivalent a una única i completa correspondència de papers i calendaris.

<code dir="ltr">La primera persona és coneguda i la segona identificada de manera única ⇒ La tercera també és determinada</code>

**Mantingui una pregunta a part en vista**

Si ja sabem exactament que una persona s'ajusta a tot el calendari, podem utilitzar el límit en dos camins junts per preguntar si un registre finit identifica aquesta persona. No podem utilitzar aquest argument per establir que qualsevol persona s'ajusta. L'exemple anterior funciona sense assumir que algú s'ajusti.

Aquest pas identifica un candidat que compleix les condicions especificades. Encara necessitem raons per les quals aquest calendari descriu Crist i proves d'un límit en els estats de la història real.

## 46

**Comparació amb la partida 8 del volum anterior**

Només ara podem desbloquejar el codi anterior. Els números provenen de les afirmacions d'estudi distingides en aquest projecte. Aquí comparem només l'estructura de tres persones en el punt 8. El credo complet requeriria molt més.

El volum anterior comença amb un punt, un reflex que et torna al punt de partida quan s'aplica dues vegades, i una operació en parells. Tots els membres han de ser accessibles des del punt de partida d'aquestes operacions. Aquí hem derivat una taula de forma independent, requereixen que l'ordre no fa cap diferència i que el treball de renombrament de manera consistent.

**Fins a quin punt podem coincidir amb els dos punts de partida?**

Les regles per generar l'estructura en el volum anterior impliquen que la seva operació d'aparellament compleix els nostres requisits aquí. Per contra, donada la taula d'aquest volum, triar qualsevol dos membres diferents com el punt de partida i la seva reflexió. Llavors podem completar aquesta part de l'estructura anterior. Encara tenim una opció de punt de partida.

| Què implica el punt 8? | El que pot fer la nova prova |
| --- | --- |
| El Pare, Jesús i l'Esperit Sant són diferents i junts esgoten els tres | Accepta el punt anterior i podem prendre aquests tres com a grup. Un cop fem el nom de dues persones de la taula, la resta està fixada. |
| Tres persones comparteixen una mateixa essència. | Un registre compartit d'aparences per si sol no pot explicar l'essència. Encara no hem de derivar aquest pas. |
| La necessitat i la perfecció d'aquesta essència | Aquestes també utilitzen les lectures anteriors de necessitat i perfecció. La nova operació només els deixa oberts. |

Fins i tot si comparem A amb el pare, B i C poden canviar de lloc i conservar tota la taula. Interpretar el resultat d'un emparejament com l'origen d'una persona afegeix un significat absent de la taula.

## 47

**Quina columna comparem per a l'element 17?**

"El Senyor va ressuscitar el tercer dia" és una confessió amb un tema, un esdeveniment i un temps. Per a una comparació precisa, pren només una columna de l'antic model, el registre de si aquesta mateixa persona era viva d'acord amb la seva naturalesa humana.

**Què requeria el model anterior?**

En la narració anterior la persona és morta el dia de la mort. Si és viu en qualsevol dia posterior, la persona també és viva el dia següent. Aplica aquesta regla repetidament per arribar cada dia més tard. Aquesta regla de continuïtat ja era en el model anterior.

En aquesta lectura, el punt 17 posa la primera devolució dos slots després del dia de la mort. El llibre II ha comprovat que les lectures del dia de la mort són...

| Temps en el nou projecte | Posició coincident en el projecte anterior | Llegir per comparar |
| --- | --- | --- |
| Lloc zero | Registre inicial abans del dia de la mort | El nou projecte també requereix un primer sí |
| Plaques 1 i 2 | El dia de la mort i el dia següent | No, no |
| Des de la ranura tres en endavant | Dos dies després del dia de la mort i després | Sempre sí |

Suport un sí a l'empassada zero. Si homenegem un calendari que compleix el punt anterior 17 és equivalent al model complet d'aquest llibre de dos dies de no seguits de sí per sempre.

<code dir="ltr">El model de calendari d&#x27;aquest llibre ⇔ Un primer sí i una correspondència dia a dia amb algun calendari que satisfaga el punt anterior</code>

El model anterior també té un exemple en el qual tots els 31 elements són vàlids. La seva columna corresponent coincideix també amb cada ranura. La comparació cobreix només una columna i no ens dóna cap derivació dels altres trenta elements d'aquesta columna.

## 48

**Fixació del nombre de persones, les seves identitats i el calendari**

I si ens posem tant de l'estructura anterior juntes com puguem? Això forçaria una conclusió? Donem a aquest enfocament una oportunitat justa concedint-li moltes condicions favorables.

Pren qualsevol grup que compleix els requisits d'aparellament. Especifiqui dos membres diferents A i B. Ara tenim tres persones. Compari A amb la primera persona del model antic. Tothom segueix la mateixa regla reversible per al temps i la mateixa prova per a la vida. Fixeu les lectures de tothom fins al segon dia.

**Deixa només una diferència oculta**

Canvia només el commutador inicial B entre els dos casos. La diferència en aquest interruptor apareix per primera vegada en el registre el tercer dia.

En el cas que les lectures posteriors de B poden ser verídiques, hi ha un model que compleix tots els 31 elements anteriors amb una coincidència única en la primera identitat i la columna de calendari. Canvia l'estat inicial i ningú tornarà a la vida. No importa com canviem el nom de la gent, cap calendari coincideix amb el punt 17.

Fins i tot amb la mateixa operació de tres persones, una identitat compartida, una regla i una prova fixes, i les mateixes observacions fins ara, més d'un resultat al tercer dia segueix sent possible.

<code dir="ltr">Un costat coincideix amb un model anterior. A l&#x27;altre costat, cap opció de noms pot completar la correspondència.</code>

Aquests exemples només qüestionen l'afirmació que les premisses enumerades forcen la conclusió. Si l'evidència independent identifica la diferència inicial o descarta una continuació, hem de raonar de nou amb aquesta evidència inclosa.

## 49

**Això exclou Crist?**

Si un argument no pot demostrar que alguna cosa va passar, aquest mateix argument no pot dir-nos que mai va passar.

**Tornar al punt de partida més feble**

Tot el que concedem al principi és que alguna cosa existeix. Un món amb un punt només es qualifica. Fins i tot si afegim un pas diari, l'únic estat complet possible és el mateix cada dia. Amb una prova fixa, aquest món no pot ni tan sols donar-nos "vius primer i morts després".

Si permetem mons amb molts objectes i temps, tenim les dues continuacions a la pàgina 48 de nou. Tots dos tenen objectes i compleixen moltes condicions més fortes també. Aquests contraexemples mostren que l'existència d'alguna cosa sola no pot resoldre aquesta columna del calendari històric.

**Quines inferències hem descartat?**

| Pas que va fallar | Per què va fallar |
| --- | --- |
| Algú existeix, així que hi ha un Senyor particular | Ens falta una raó distintiva per identificar una persona en particular d'un objecte. |
| Comparteixen les mateixes propietats necessàries, de manera que només hi ha un | Qualsevol nombre de persones poden compartir el mateix registre. |
| Hi ha tres, així que hem identificat el Pare, el Fill i l'Esperit Sant | No hem interpretat l'operació com a essencial ni hem descartat un intercanvi d'identitats. |
| Viu durant uns dies, així que viu per sempre d'ara endavant. | Ens falta una raó independent per descartar una altra interrupció més tard. |

Les matemàtiques poden tenir en compte més evidències. Quan l'evidència es refereix al que algú va dir, a qui va veure o si els registres són independents, hem de dir com els hem obtingut i comprovat. Deixem aquestes qüestions obertes fins llavors.

## 50

**Fins on ens han portat els tres llibres?**

El canvi més útil aquí va ser fer tres preguntes separades que podem provar. És possible alguna cosa? Ha de ser així en tots els casos? Hem identificat una persona en particular?

| Etapa | El que hem comprovat | Com llegir el compte |
| --- | --- | --- |
| El primer llibre | Compartir aigua, testimoni, arguments de l'Escriptura i una lectura comuna. Les 31 conclusions triades poden coincidir en un model anterior. | 1 421 resultats anomenats, ja incloent els 265 arguments de les Escriptures. |
| Llibre II | Comencem de nou amb un domini no buit. Què podem establir sense noms? Com afegim el temps i la identitat per separat? | 317 resultats en el projecte independent i 20 comparacions entre llibres. |
| Llibre III | Recuperar objectes de totes les operacions matemàtiques. Estudiar qui pot tenir totes les propietats, el que requereix tres persones, observacions finites i com coincidir les identitats. | 314 resultats en el projecte independent i 26 comparacions entre llibres. |

**Per què resistir-se a sumar tots els números com a mesura d'èxit?**

Algunes proves comproven direccions oposades de la mateixa afirmació. Alguns donen exemples contraris. Altres només comproven un càlcul de dates. Reutilitzar un teorema anterior en una nova comparació no ens dóna una segona peça de prova històrica independent.

Si demanem una doctrina completa derivada només de l'existència d'almenys una cosa sense assumir cap doctrina cristiana, el nou compte i el compte acumulat romanen tots dos en zero.

<code dir="ltr">El llibre III explica 340 resultats individualment. Doctrines completes derivades de l&#x27;existència d&#x27;alguna cosa sola · 0.</code>

Per comprovar un canvi en particular, obre el fitxer de progrés de la recerca a la carpeta arrel. Els números de la pàgina 6 en endavant segueixen aquest registre. Les entrades 18 i 19 donen un exemple concret d'una falla i la seva reparació.

## 51

**Què va comprovar exactament el Lean 4?**

Per evitar que els arxius antics donessin suport a un nou argument, primer vam compilar el volum tres sol en un directori buit. Només llavors vam construir un entorn separat per als dos primers volums i compilar el fitxer comparant-los.

**Tres comprovacions amb diferents treballs**

- Torna a fer les proves. El nucli Lean 4.14.0 va reproduir 616 declaracions segures en el projecte independent i 32 en la comparació entre llibres. Cap part va afegir un axioma lògic. Les declaracions inclouen definicions i resultats de suport, de manera que n'hi ha més que teoremes escrits a mà.

- Test per detectar errors. Vam subministrar 18 judicis deliberadament erronis, incloent una data desplaçada per un slot. Tots van ser rebutjats. Les seves versions corregides van ser aprovades.

- Calcular exemples de forma independent. Un altre programa va enumerar les taules petites una per una. Va seguir els estats fins a la primera repetició abans de decidir lectures posteriors i també va comprovar 900 construccions de diferents llargors.

| El que hem enumerat | Distància coberta | Compte |
| --- | --- | --- |
| Conjuntes no buits de situacions possibles | Un a quatre objectes, amb algú en cada escena | 32,902 |
| Taules on l'intercanvi de les entrades conserva el resultat | Un a quatre objectes, enumerats primer i després provats per a la renovació de noms | 1,049,314 |
| Combinacions d'etapes, punts de partida i lectures | Un a cinc estats, amb 3 413 regles per fer un pas | 517,066 |

No hem afegit axiomes lògics i encara ens basem en els fonaments lògics de Lean. La llista de control mostra dependències estàndards com l'extensionalitat proposicional, l'elecció clàssica i els tipus de quocient. Hem de decidir per nosaltres mateixos quin calendari coincideix amb la història real.

En la impressió, cada pàgina enumera teoremes relacionats al peu. En el llibre electrònic, selecciona un nom per a la seva explicació. El lector offline també dóna les condicions originals, la prova i la línia en el fitxer d'origen.

## 52

**Quina pregunta hauríem de fer després?**

Si això realment hagués succeït, quina observació diferiria del que veuríem si no hagués succeït? Aquesta pregunta ens porta més a prop de l'últim pas que afegir més propietats ideals als nostres supòsits.

**Transformar tres buitres en preguntes que podríem resoldre amb proves**

Qui és la persona? Un cop coneixem el primer, els altres dos poden canviar de lloc. Quina informació seria falsa si ho fessin? Qualsevol cosa que es mantingui igual no pot identificar la segona persona. La propera vegada podríem començar amb una taula de pistes independents per a la identificació.

Què fa que una persona sigui la mateixa persona? Dues respostes idèntiques poden venir d'una persona o d'algú que respon per elles. Corps, memòria, identitat i testimoniatge separats per veure quina continuïtat hem mostrat. El llibre anterior va donar un contraexemple que implica un substitut.

Per què la vida no seria mai més interrompida? Aquest llibre dóna un límit prou fort en el nombre d'estats. Si no tenim cap raó per pensar que la realitat es troba amb ella, busquem una altra llei que descartés una nova interrupció. Llavors comproveu si aquesta llei simplement repeteix "mai més morir".

**Mantingui el mateix estàndard la propera vegada**

Cada vegada que provem una nova condició, escriviu d'on ha vingut. Llavors, construeix dos casos tan semblants com sigui possible. Si mantenen la condició i donen conclusions oposades, guardeu el contraexemple. Si ho descartem, comproveu que almenys un cas sigui possible.

Prendre la fe seriosament comença amb fer aquest pas correctament. Què ens segueix de les nostres premisses? Quan necessitem confiar en un testimoni? Què queda desconegut?

<code dir="ltr">Aquesta ronda acaba amb condicions sobre estructura i evidència. La identificació de la persona real encara necessita fonaments independents.</code>

Un índex en llenguatge senzill comença a la pàgina següent. Si has vingut per la discussió, pots tancar el llibre aquí.

## 53

**Què ens diu cada prova?**

Cada teorema té una explicació d'una frase en xinès. Per comprovar-ne un, mira aquí sota el seu tema. Si tries el nom en anglès al peu de la pàgina, també et portarà directament a la seva explicació.

- [Deixant tot sense canvis i resetting tot · 54](book-3-2.md#54)

- [Com llegir una taula d'operacions · 55](book-3-2.md#55)

- [Reconstruint el món juntament amb cada acció · 56](book-3-2.md#56)

- [Una relació pot apuntar en una sola direcció? · 57](book-3-2.md#57)

- [Renomenatge únic i transformacions arbitràries · 58](book-3-2.md#58)

- [Tenint totes les propietats que no es poden evitar · 59](book-3-2.md#59)

- [Una llista finita i un llindar infinit · 60](book-3-2.md#60)

- [Veure el mateix color i reconèixer la mateixa persona · 61](book-3-2.md#61)

- [La condició de no estar mai absent · 62](book-3-2.md#62)

- [El cost de la prova d'una dependència comuna · 63](book-3-2.md#63)

- [Per què dues entrades impliquen una tercera persona? · 64](book-3-2.md#64)

- [Treballar enrere de tres persones a una operació · 65](book-3-2.md#65)

- [I si poguéssim tornar una llista? · 66](book-3-2.md#66)

- [Podem donar-los noms a les tres persones? · 67](book-3-2.md#67)

- [Cuidar-nos a nosaltres mateixos i cuidar a tothom · 68](book-3-2.md#68)

- [Qualsevol nombre de persones que emetin invitacions · 69](book-3-2.md#69)

- [Combinar les respostes de tots · 70](book-3-2.md#70)

- [Buscant una persona en les respostes · 71](book-3-2.md#71)

- [Transcripció i numeració interna · 72](book-3-2.md#72)

- [Registrament de cada acció · 73](book-3-2.md#73)

- [Qualsevol nombre de dies a un ritme fixat · 74](book-3-2.md#74)

- [Avançant el temps un pas a la vegada · 75](book-3-2.md#75)

- [Apareixent de nou i desapareixent de nou · 76](book-3-2.md#76)

- [L'estat en l'últim dia de la interrupció · 77](book-3-2.md#77)

- [Comptar els estats complets · 78](book-3-2.md#78)

- [Què ens pot dir sobre el futur una mostra limitada? · 79](book-3-2.md#79)

- [Un quadrant rotatiu i un comptador que s'atura · 80](book-3-2.md#80)

- [Exclusió de mostres impossibles · 81](book-3-3.md#81)

- [Un rellotge de nombres enters que podem fer enrere · 82](book-3-3.md#82)

- [Informació oculta al principi · 83](book-3-3.md#83)

- [Un límit inferior en els dos camins combinats · 84](book-3-3.md#84)

- [Pot la mateixa màquina acomodar dos futurs? · 85](book-3-3.md#85)

- [Quan encara no hem vist una sola recuperació · 86](book-3-3.md#86)

- [Cada lectura d'ara endavant · 87](book-3-3.md#87)

- [Com podem eliminar les diferències que no podem veure? · 88](book-3-3.md#88)

- [Quina pista ens pot donar el calendari sobre la identitat? · 89](book-3-3.md#89)

- [L'operació original del volum anterior i la partida 8 · 90](book-3-3.md#90)

- [Les lectures diàries en el punt 17 · 91](book-3-3.md#91)

- [Comparar la identitat i el calendari junts · 92](book-3-3.md#92)

Cada entrada de referència resumeix el punt d'una prova en una frase. De vegades cal llegir-lo amb les condicions a la part superior de la pàgina. Per a les premisses completes i el codi font, obre la secció de prova del lector offline. El número al costat d'un nom de fitxer és la línia del codi font.

## 54

**Deixant tot sense canvis i resetting tot**

Permet que cada funció matemàtica d'un conjunt sigui ella mateixa. Els tres primers resultats expliquen la correspondència de dues vies. Després ens preguntem quines operacions podem reconèixer només per la forma en què es combinen en seqüència.

Iso.injective Change.lean 31

Un canvi de nom que podem desfer en ambdues direccions mai dóna als objectes diferents el mateix nom.

Iso.onto Change.lean 35

Cada nom nou té un nom antic que li correspon. Cap nom queda sense propietari.

Iso.same Change.lean 39

Si dues coincidències reversibles coincideixen en cada punt que va cap endavant, també han d'acordar que van cap enrere.

Change.identity\_only Change.lean 61

Exactament una operació deixa el resultat sense canvis quan es col·loca abans o després de qualsevol operació.

Change.center Change.lean 65

De totes les funcions d'un conjunt a si mateix, només la identitat pot intercanviar llocs amb cada operació en una seqüència.

Change.erases Change.lean 73

Enviar cada entrada al mateix lloc esborra l'efecte de qualsevol cosa feta en el pas anterior.

Change.represented Change.lean 75

Per a una operació que esborra qualsevol pas anterior, una entrada ens diu cada sortida.

Change.reset\_inj Change.lean 78

Enviar tot a un destí i enviar tot a un destí diferent donen dues operacions diferents.

## 55

**Com llegir una taula d'operacions**

Aplicar una operació després de l'altra s'anomena composició. Aquí hem de distingir un món buit d'un món que conté almenys un objecte.

Change.points Change.lean 80

Mentre hi hagi un objecte, cada operació que esborra completament el pas anterior correspon a una destinació única.

Change.composition Change.lean 88

Envia tot a A, i després realitza una operació. La destinació és on aquesta operació envia A.

Change.determined Change.lean 90

Si dues operacions coincideixen després de cada reinicialització, són la mateixa operació.

Change.closed Change.lean 99

En un món no buit, els resets formen un grup no buit d'operacions. Posar qualsevol operació abans o després d'un reinici encara dóna un reinici.

Change.least Change.lean 105

Tot conjunt no buit d'operacions que es manté tancat sota l'addició de qualsevol operació abans o després dels seus membres conté tots els reajustaments.

Change.exceptional Change.lean 112

En un món buit fins i tot l'operació d'identitat esborra tots els passos anteriors, però no podem trobar cap destinació.

Change.collision Change.lean 117

Un món buit i un món amb un objecte tenen taules d'operacions que coincideixen, però els seus objectes no poden ser emparejats un a un.

## 56

**Reconstruint el món juntament amb cada acció**

Les dues taules han de coincidir entrada per entrada i conservar la composició. L'unicitat es refereix a aquesta correspondència particular entre les taules.

Recover.reverse Recover.lean 15

Si fer coincidir les operacions cap endavant conserva la composició, fer-les coincidir cap enrere també la conserva.

Recover.carries Recover.lean 22

Una operació que esborra qualsevol pas anterior en una taula manté aquesta capacitat en la taula corresponent.

Recover.transports Recover.lean 30

Traduir un reset a l'altra taula i provar qualsevol entrada per llegir el seu nou destí.

Recover.decoder\_left Recover.lean 34

Traduir la destinació d'un reset a l'altra taula i de tornada. Recuperem l'objecte original.

Recover.acts Recover.lean 44

La coincidència que recuperem de la restableixement fins i tot coincideix en el que cada operació fa a cada objecte.

Recover.unique Recover.lean 50

Si dues maneres d'aparellar objectes expliquen la mateixa coincidència entre taules d'operacions, els dos parellatges han de coincidir.

Recover.reconstruction Recover.lean 59

Quan ambdós costats no són buits, cada parell d'operacions que conserva la composició prové exactament d'un parell d'objectes.

Recover.lifting Recover.lean 70

Donat un parell d'objectes, traduir de nou al nom antic, realitzar l'operació i traduir cap endavant. Això dóna la taula d'operacions corresponent.

Recover.forced Recover.lean 78

Una vegada que coincideix com cada operació actua en cada objecte, la traducció entre taules és fix.

Recover. exact\_correspondence Recover.lean 86

Per a dos mons no buits la traducció donada d'operacions conserva la composició exactament quan prové d'un renomenatge únic d'objectes.

## 57

**Una relació pot apuntar en una sola direcció?**

Exigir que la relació es mantingui inalterada en cada canvi de nom. Aquí no tenim un punt de partida fixat que ha de romandre en el seu lloc.

Symmetry.swap Symmetry.lean 8

Tria dos objectes. Podem canviar només els seus noms i mantenir tots els altres noms en el seu lloc.

Symmetry.pair Symmetry.lean 23

Pren qualsevol dos parells ordenats, cadascun amb objectes diferents. Podem coincidir simultàniament el primer amb el primer i el segon amb el segon.

Symmetry.equal\_cases Symmetry.lean 40

Una relació no canviada pel canvi de nom dóna la mateixa resposta sempre que comparem un objecte amb ell mateix.

Symmetry.distinct\_cases Symmetry.lean 45

Sota la mateixa regla, sempre que els dos extrems difereixen obtenim la mateixa resposta qualsevol parella que escollim.

Symmetry.classification Symmetry.lean 50

Una relació binària no canviada per la reanomenada té exactament quatre formes possibles. Pot tenir per a parells sense, per a parells iguals, per a parells diferents o per a tots els parells.

Symmetry.mirror Symmetry.lean 80

Per a una relació binària independent dels noms, invertir l'ordre de dos objectes conserva la veritat de la relació.

Symmetry.no\_strict Symmetry.lean 84

Suposem que una relació no pot tenir mai en sentit invers quan es manté cap endavant. Si cada canvi de nom la conserva, no té cap valor.

Symmetry.no\_favorite Symmetry.lean 88

Un objecte es manté en el seu lloc sota cada renomenatge exactament quan cada objecte és igual a ell.

## 58

**Renomenatge únic i transformacions arbitràries**

Els quatre primers resultats es refereixen a la reanomenada dins d'un món. Els quatre següents requereixen també un acord quan fem llistes i agrupem les persones en qualsevol ordre, fins i tot en grups de diferents mides.

Intrinsic.table\_bound Intrinsic.lean 15

Fins i tot si podem consultar tota la taula d'operacions, només queden quatre tipus de relació entre destins de reajust quan els noms de la taula no tenen preferència.

Intrinsic.choices Intrinsic.lean 25

Una funció d'un conjunt a si mateix que respecta cada renomenatge deixa tot en el seu lloc o envia cada objecte al seu altre únic.

Intrinsic.two\_only Intrinsic.lean 47

Si cada objecte té exactament una destinació diferent d'ell mateix, llavors des de qualsevol punt tot el conjunt consisteix en aquest punt i el seu soci.

Intrinsic.flip\_example Intrinsic.lean 54

Invertir true i false commuta amb cada renombrament, però no cal commutar amb cada funció del conjunt a si mateix.

Pick.impartial Pick.lean 13

Permet qualsevol reordenació de les posicions d'entrada també i les úniques llistes que queden són la llista buida, tots els anomenats o tots en el grup.

Pick.projection Pick.lean 34

En cada grup no buit, triar exactament una persona d'una manera que respecti cada fusió és equivalent a copiar una posició fixa particular.

Pick.no\_slot Pick.lean 60

Si el resultat ha de ser únic, totes les posicions iguals i la regla compatible amb la fusió, només pot haver una posició d'entrada.

Pick.unpointed Pick.lean 67

Sense posicions d'entrada, cap manera de triar una persona funciona per a tots els grups no buits.

## 59

**Tenint totes les propietats que no es poden evitar**

"Inevitable" només significa que en cada escena alguna cosa té la propietat. Podem provar cada propietat, fins i tot una que exclou un candidat en particular.

Bearer.excludes Bearer.lean 23

Amb algú en cada escena, "sempre podem trobar algú més" falla exactament quan hi ha una escena amb aquesta persona sola.

Bearer.characterization Bearer.lean 36

Un objecte té totes les propietats que té algú en cada escena si i només si hi ha una escena on només està present.

Bearer.fixed\_iff Bearer.lean 43

Per estar sempre present i tenir totes les propietats inevitables requereix exactament que la persona apareixi en cada escena i apareixi sola en almenys una.

Bearer.one Bearer.lean 47

Una vegada que algú està sempre present i té totes les propietats inevitables, qualsevol altra persona sempre present ha de ser la mateixa persona.

Bearer.unique Bearer.lean 51

Tenir exactament una persona així és equivalent a no estar mai absent i poder aparèixer sol en una escena.

Bearer.interchange Bearer.lean 59

Podem combinar qualsevol col·lecció de propietats inevitables en cada escena exactament quan cada escena conté algú que pot aparèixer sol.

Bearer.conjunction Bearer.lean 69

Si podem combinar qualsevol nombre de propietats inevitables a la vegada, podem combinar qualsevol dos.

Bearer.uniform Bearer.lean 74

Tenir un portador constant únic és equivalent a tenir un objecte les propietats del qual són exactament les propietats inevitables.

## 60

**Una llista finita i un llindar infinit**

Una escena pot tenir molts objectes. La pregunta és si un objecte en cada escena pot trobar tota la llista d'una vegada.

Conjunction.finite\_list Conjunction.lean 10

Si cada escena no és buida i podem combinar dues propietats inevitables, també podem combinar qualsevol llista finita.

Conjunction.finite\_scene Conjunction.lean 29

En una escena amb un nombre finit de candidats, ser capaços de combinar propietats en parells ens permet trobar un candidat que té totes les propietats alhora.

Conjunction. finite\_equivalence Conjunction.lean 53

Si cada escena té un el·lustre finit, no buit, combinar qualsevol de les dues propietats és equivalent a combinar qualsevol nombre d'ells.

Conjunction.filled Conjunction.lean 67

El contraexemple només permet escenes que contenen nombres naturals arbitràriament grans. Tota aquesta escena és realment no buida.

Conjunction.eventually Conjunction.lean 72

En aquest exemple una propietat pertany a algú en cada escena exactament quan cada nombre més enllà d'algun llindar la té.

Conjunction.jointly Conjunction.lean 89

Podem superar dos llindars junts, de manera que qualsevol de les dues propietats es pot satisfer alhora.

Conjunction.none\_all Conjunction.lean 95

Per a cada número de candidat hi ha un llindar que no supera que algú sempre supera.

Conjunction.finite\_only Conjunction.lean 101

La regla per combinar dues propietats pot mantenir-se fins i tot quan la combinació de totes les propietats falla.

## 61

**Veure el mateix color i reconèixer la mateixa persona**

Si les preguntes depenen només del color de la placa, tots els presents poden donar només un tipus de lectura. Més endavant en aquesta pàgina permetem totes les llistes no buides.

Resolution.image Resolution.lean 14

Amb només una lectura visible, una pregunta sobre aquesta lectura dóna el mateix resultat que preguntar-la a l'objecte que va produir la lectura.

Resolution.class\_only Resolution.lean 24

Tenir totes les propietats visibles inevitables és equivalent a tenir una escena on tots els presents donen la mateixa lectura que aquest objecte.

Resolution.recovers Resolution.lean 39

Si les lectures distingeixen dos individus, les proves basades en les lectures són tan fortes com les proves directes d'individus.

Resolution.blurred Resolution.lean 49

Dues persones sempre apareixen juntes amb insignes del mateix color. Ambdós es qualifiquen pel color, però cap té totes les propietats inevitables dels individus.

Resolution.bare Resolution.lean 64

Permet totes les llistes no buides. Si algú de cada llista té una propietat, significa que tothom la té.

Resolution.everybody Resolution.lean 74

Quan totes les llistes no buides estan permeses, cada objecte té totes les propietats inevitables.

Resolution. unavoidable\_person Resolution.lean 76

Quan totes les llistes no buides estan permeses, algú mai és absent exactament quan no hi ha ningú més.

Resolution.no\_name Resolution.lean 85

Donada almenys una escena per comprovar, una propietat no canviada per cada canvi de nom que algú té en cada escena ha de pertànyer a tothom.

## 62

**La condició de no estar mai absent**

Aquí A depèn de B significa només que B està present sempre que A està. Quan el conjunt d'aparences creix estrictament, la nova persona apareix en almenys una escena addicional.

Support.chain Support.lean 19

Si A no pot estar present sense B, i B no pot estar present sense C, llavors A no pot estar present Sense C.

Support.profiles Support.lean 22

Dues persones depenen l'una de l'altra per les seves aparicions exactament quan els seus registres coincideixen escena per escena.

Support.ground Support.lean 29

Amb algú en cada escena, les persones de les quals depèn tothom són precisament les presents en cada escena.

Support.prevailing Support.lean 36

Si cada parella té una dependència compartida, les persones les quals no poden ampliar els conjunts d'aparences són exactament les que tothom depèn.

Support.climb\_from Support.lean 44

Si el conjunt d'aparences de cada objecte pot ser ampliat estrictament, podem començar en qualsevol objecte i construir una cadena ascendent infinita.

Support.either Support.lean 50

Donada una dependència compartida per a cada parella, o bé algú no es perd una escena o podem començar amb l'objecte escollit i ampliar el conjunt d'aparences per sempre.

Support.criterion Support.lean 62

Donat un candidat, sense escenes buides i sense ampliació infinita, algú sempre està present exactament quan cada parella té una dependència compartida.

Support.one\_profile Support.lean 73

Quan algú està sempre present, només hi ha un patró d'aparences compartit per totes aquestes persones.

Support.individuals Support.lean 80

Donat algú que sempre està present, l'unicitat també requereix que dos membres d'aquest grup siguin idèntics.

Support.collapse Support.lean 89

Suposem que algú no es perd una escena. La seva presència garanteix la presència de tothom exactament quan tothom està sempre present.

## 63

**El cost de la prova d'una dependència comuna**

Els dos primers resultats pregunten quines llistes conserven totes les dependències. Després donem contraexemples i construïm un model on qualsevol nombre de persones comparteixen un registre d'aparences.

Scenes.generated Scenes.lean 13

Les noves llistes que conserven cada regla de la forma "si A està present, B està present" són exactament les que es fan prenent els membres comuns de conjunts de escenes i després combinant els grups resultants.

Scenes.robust Scenes.lean 25

Amb algú en cada escena, qualsevol persona sempre present també apareix en cada llista nova no buida que conserva les dependències originals.

Scenes.unbounded Scenes.lean 34

En cada escena deixeu que apareguin els números per sobre del seu llindar. Cada parella té una dependència compartida, però els conjunts d'aparences poden créixer per sempre i ningú està sempre present.

Scenes.separated Scenes.lean 49

Que cada un apareixi sol. El creixement infinit és impossible, però no hi ha dependència compartida.

Scenes.common Scenes.lean 63

Escollir qualsevol grup de persones no buides i mantenir-los presents durant tot el procés. Afegeix un visitant ocasional. Les dues condicions addicionals encara es mantenen.

Scenes.exact\_copies Scenes.lean 83

En aquests exemples, les persones sempre presents coincideixen amb el grup escollit un a un, sigui quin sigui el grup.

## 64

**Per què dues entrades impliquen una tercera persona?**

Tornar una persona del mateix grup cada vegada. Intercanviar entrades conserva la resposta i renomenar a tothom un a un renombra la resposta en conseqüència. L'operació no escull a ningú per endavant.

Pairing.neither Pairing.lean 22

Si l'ordre i els noms no donen cap avantatge sota la regla, intercanviar dues entrades diferents mostra que cap entrada pot ser la resposta.

Pairing.no\_fourth Pairing.lean 34

Si la resposta està fora de les dues entrades, cada candidat fora d'elles ha d'equivar a aquesta resposta.

Pairing.trio Pairing.lean 41

Dues entrades diferents juntament amb la sortida ja enumeren tot el grup que compleix les regles.

Pairing.size Pairing.lean 50

Donat dos objectes diferents i una operació que respecta l'intercanvi i el canvi de nom d'aquesta manera, hi ha exactament tres objectes.

Pairing.diagonal Pairing.lean 54

Introduïu el mateix objecte dues vegades i l'únic resultat possible és l'objecte mateix.

Pairing.value Pairing.lean 61

Per a entrades iguals, retornar l'entrada. Per entrades distintes, retorna la persona que queda.

Pairing.determined Pairing.lean 66

En el mateix grup, com a màxim una operació de valor únic pot satisfer ambdues demandes.

Pairing.recovers Pairing.lean 74

Parel·lar una entrada amb la primera resposta i recuperar l'altra entrada original.

Pairing.nonassoc Pairing.lean 81

Amb més d'una persona, canviar els parèntesis en una seqüència d'operacions pot canviar la resposta canviant quin parell fem servir primer.

Pairing.no\_anchor Pairing.lean 89

Fins i tot si un canvi de nom ha de preservar la taula completa d'operacions, encara podem moure qualsevol persona que nomem per endavant.

## 65

**Treballar enrere de tres persones a una operació**

Ara treballa enrere. Amb més d'una persona, exigir que aquesta operació existeixi és lògicament equivalent a requerir tres persones.

Cardinal.transport Cardinal.lean 9

Si tres persones diferents formen tot el grup, encara ho fan després de qualsevol canvi de nom.

Cardinal.any\_pair Cardinal.lean 19

Donat un grup de exactament tres, triar qualsevol dues persones diferents. Sempre podem subministrar el tercer.

Cardinal.answer Cardinal.lean 25

Amb tres persones la regla retornar la entrada si els dos estan d'acord, en cas contrari retornar la persona restant sempre té una resposta única.

Cardinal.construct Cardinal.lean 38

Un grup de tres persones sempre admet una operació única que ignora l'ordre i no dóna preferència als noms.

Cardinal.exact\_three Cardinal.lean 59

Una vegada que hi ha més d'una persona, l'existència d'una operació és equivalent a haver-hi exactament tres.

Cardinal.unrestricted Cardinal.lean 62

Inclou fins i tot el grup buit. Una operació única d'aquest tipus existeix exactament quan hi ha com a màxim un membre o exactament tres.

Cardinal.few\_names Cardinal.lean 74

Utilitza en blanc, no i sí per construir un exemple amb exactament tres possibilitats.

Cardinal.not\_two Cardinal.lean 78

Cap operació de valor únic en un grup de només dos compleix ambdós requisits.

Cardinal.independent Cardinal.lean 85

Amb dues persones podem satisfer qualsevol dels requisits per separat, però cap operació satisfà ambdues.

Cardinal.actual\_model Cardinal.lean 89

Un model concret té dependències compartides, no un creixement infinit, tres persones sempre presents i una operació única d'aquest tipus.

Cardinal.single\_profile Cardinal.lean 100

Si més d'una persona està sempre present i l'operació existeix, obtenim un patró d'aparences amb tres persones compartint-ho. La gent es manté distinta.

## 66

**I si poguéssim tornar una llista?**

Una llista pot incloure diverses persones. Mantingui els requisits per a la reanomenada arbitrària i l'intercanvi de les dues entrades. Al final necessarem una opció única de nou.

Options.inclusive Options.lean 14

Si podem enumerar ambdues entrades com a resposta, no podem donar preferència a noms o ordre en un grup de qualsevol mida.

Options.inputs Options.lean 19

Per a un parell donat, una llista que respecti els intercanvis i el canvi de nom ha d'incloure ambdues entrades o cap d'elles.

Options.outsiders Options.lean 25

Per al mateix parell d'entrada, la llista també ha d'incloure totes les altres persones o cap d'elles.

Options.four Options.lean 31

Cada parell, per tant, permet només quatre formes de llista, ningú, les dues entrades, tots els altres o tots.

Options.single Options.lean 57

Si la llista de la justa per a cada parell d'entrada té exactament una persona, podem recuperar una operació de valor únic que compleix ambdues regles.

Options.no\_input\_only Options.lean 66

Amb més d'una persona, l'operació no pot triar sempre la seva resposta entre les dues entrades.

Options.no\_enlarging Options.lean 71

Si ja hi ha diverses persones i aquesta operació d'una sola elecció és possible, afegir un nou objecte fa que els mateixos requisits siguin impossibles.

## 67

**Podem donar-los noms a les tres persones?**

Saber qui compleix cada un dels dos rols és més que identificar només el primer de forma anticipada. L'operació en parells no pot proporcionar la segona identitat per si sola.

Names.labels Names.lean 13

Podem comparar una llista ordenada de tres persones un a un amb tres símbols diferents.

Names.match\_three Names.lean 35

Donada una llista completa ordenada de tres a cada costat, només hi ha una manera d'aparellar-les entrada per entrada en ordre.

Names.two\_anchors Names.lean 45

Una vegada que es combinen dos noms diferents en cada un dels dos grups de tres, es fixa el tercer nom i tota la taula de coincidència.

Names.one\_anchor Names.lean 59

Si només coincidim amb el primer nom, tenim dues maneres diferents de coincidir amb els altres.

Names.operation\_natural Names.lean 67

Qualsevol parellatge un a un entre grups que compleixin les regles automàticament conserva l'operació.

Names.order\_matters Names.lean 75

Fins i tot quan l'operació ha de ser preservada, fixar la primera persona deixa dos parells que no estan d'acord sobre el segon.

## 68

**Cuidar-nos a nosaltres mateixos i cuidar a tothom**

La nostra condició addicional requereix el mateix resultat si agrupem a la gent abans de fer una llista o si fem la llista primer i després combinem grups. Arribar a la llista és una il·lustració d'una relació.

Scope.renames Scope.lean 20

Si fer llistes està d'acord amb totes les formes de fusionar grups, un simple canvi de noms també conserva la regla.

Scope.test Scope.lean 25

Posa la persona en qüestió en un grup sol i tots els altres en un altre. Aquesta prova de pertinença a la llista utilitzant només dos grups.

Scope.other Scope.lean 38

Quan la persona que es considera és diferent de la que fa la llista, cada grup dóna el mateix judici que una prova de dues persones.

Scope.two\_to\_one Scope.lean 43

Si es pot seleccionar una altra persona, fusionar aquesta persona amb la que fa la llista ha de posar el seu propi grup a la llista.

Scope.self Scope.lean 54

L'exemple de dues persones ens diu si algú s'inclourà a si mateix. Fins i tot un grup d'una persona segueix el mateix judici.

Scope.universal Scope.lean 70

Si les llistes sempre coincideixen després de fusionar-se, triar algú altre fins i tot una vegada obliga a la regla de triar a tothom en cada grup.

Scope.classification Scope.lean 78

Exactament tres tipus de regles funcionen sota cada fusió. No triar ningú, triar només a si mateix o triar a tothom.

Scope.selfish Scope.lean 100

Enlistar-se només a si mateix passa totes les proves de grup i encara deixa a algú fora d'un grup de dos.

Scope.others\_fail Scope.lean 104

Enlistar només altres persones no dóna preferència als noms, però fusionar noms pot canviar quins grups es seleccionen.

## 69

**Qualsevol nombre de persones que emetin invitacions**

Pot haver infinitament moltes posicions d'entrada o cap. Una persona pot ocupar-ne diverses. Fins i tot quan el nombre de persones canvia, les llistes han de coincidir abans i després de l'agrupament.

Lists.unnamed Lists.lean 20

Pren dos objectes que no tenen noms d'entrada. Si un és seleccionat, també ho és l'altre.

Lists.extra\_copies Lists.lean 29

En la prova amb una etiqueta separada en cada posició, si s'escolli un objecte addicional, es seleccionaran qualsevol nombre d'objectes addicionals.

Lists.generic Lists.lean 40

Per comprovar quina posició d'entrada es copia, una persona sense nom per a la comparació funciona igual de bé que qualsevol número.

Lists.formula Lists.lean 58

Podem reconstruir la llista a partir de dos fets. Inclouem una persona sense nom? Quines posicions d'entrada copiem?

Lists.classification Lists.lean 78

Una manera de fer una llista de persones que funcioni amb cada agrupació o bé sempre selecciona a tothom o copia només un conjunt fix de posicions.

Lists.no\_accidental\_extra Lists.lean 96

La regla selecciona algú que mai es va nomenar en almenys un cas exactament quan sempre selecciona a tothom.

Lists.unique\_positions Lists.lean 107

Si la regla sempre copia un conjunt fix de posicions d'entrada, podem identificar aquest conjunt de forma única.

## 70

**Combinar les respostes de tots**

Repetir un informe del mateix tipus deixa la decisió sense canvis. Un vot sí o no també ha de respectar l'acord unànim en un grup no buit.

Judgment.range\_test Judgment.lean 13

Un judici ignora informes repetits exactament quan depèn només de quins informes diferents ocorren.

Judgment.mixed Judgment.lean 40

Quan uns voten sí i altres no, la fusió es repeteix i el cas es redueix a un sí i un no.

Judgment.signs Judgment.lean 54

Passar l'aprovació unànime i rebutjar l'oposició unànime ja posa el llindar en algun lloc entre un sí i tots els que diuen sí.

Judgment.classification Judgment.lean 68

Si un sí i un no passa, un sí és suficient. Si perden, només passa un "sí" unànime.

Judgment.alternatives Judgment.lean 85

En tots els grups no buits les dues condicions deixen només aquestes dues maneres de decidir.

Judgment.some\_rule Judgment.lean 92

Aprovar quan algú diu que sí respecta tant l'unanimitat com la repetició de fusions. Un vot per cada banda que passa.

Judgment.all\_rule Judgment.lean 103

Exigint que tothom digui que sí també compleix ambdues exigències. Un vot per cada costat perd.

Judgment. reversal\_impossible Judgment.lean 114

No podem exigir que la resposta global es reverteixi quan totes les respostes individuals es reverteixen i al mateix temps fusionen informes repetits lliurement.

## 71

**Buscant una persona en les respostes**

Aquí permetem qualsevol pregunta de veritat o falsetat sobre un objecte. En "Almenys una de les alternatives és vàlida?" la llista d'alternatives pot tenir qualsevol longitud.

Answer.order Answer.lean 18

Les respostes consistents a cada pregunta requereixen acceptar qualsevol cosa que sigui el resultat d'una afirmació que acceptem.

Answer.pinpoint Answer.lean 33

Accepta "és A" i respecta la negació i la implicació. Cada resposta està d'acord amb preguntar directament sobre les propietats d'As.

Answer.identifiable Answer.lean 43

Si un conjunt complet de respostes representa tant A com B, han de ser el mateix objecte.

Answer.exact\_point Answer.lean 46

Sota les regles de negació i implicació, un sí a alguna pregunta que nomeni només una persona és equivalent a identificar de manera única l'individu representat.

Answer.coverage Answer.lean 54

La coherència amb la negació i les preguntes arbitràries "almenys una" obliga a un sí a almenys una pregunta sobre un sol individu.

Answer.representation Answer.lean 64

Satisfaure aquests dos requisits en respostes és equivalent a tenir exactament un objecte les propietats del qual coincideixen amb cada resposta.

Answer.no\_privilege Answer.lean 75

Si exigim també que cap canvi de noms alteri les respostes, hi ha d’haver exactament un objecte. El recíproc també és cert.

Answer.diagonal Answer.lean 89

Assigna a cada objecte només una pregunta de si o no. Poseu cada pregunta sobre el seu propi objecte i inverteu la resposta. Això dóna una pregunta que falta de la llista.

## 72

**Transcripció i numeració interna**

Els quatre primers resultats estenen les respostes sí o no a lectures arbitràries. Els següents set comproven quantes preguntes podem encaixar en una taula que dóna a cada objecte un número de preguntes.

Readout.recode\_iff Readout.lean 13

Una manera de retransmetre lectures respecta totes les conversions posteriors exactament quan cada punt de recepció sempre pren el seu valor d'una font fixa.

Readout.reports Readout.lean 26

Una manera de transmetre respostes sí o no respecte la negació i cada pregunta "almenys una" exactament quan prové d'una taula única de fonts.

Readout.extend Readout.lean 39

Aquesta regla per a respostes de sí o no s'estén únicament a una regla per a tots els tipus de lectures que respecta la conversió.

Readout.reverse\_comp Readout.lean 63

Un informe va de A a B i després a C. Per rastrejar la lectura fins a la seva font, comença a C, torna a B i acaba a A.

Inside.fixed Inside.lean 13

Poseu cada pregunta del seu propi objecte i canvieu les respostes per la mateixa regla. Si la pregunta resultant també està en la taula, la regla ha de deixar com a mínim una resposta sense canvis.

Inside.smaller Inside.lean 18

Si una regla canvia cada resposta, la pregunta que construïm a partir de les entrades de la taula utilitzant aquesta regla ha de faltar.

Inside.two\_answers Inside.lean 24

Amb dues respostes possibles diferents, un número de pregunta per objecte no pot cobrir totes les preguntes.

Inside.capacity Inside.lean 35

Donats els objectes que podem numerar, una taula interna d'aquest tipus pot enumerar totes les preguntes exactament quan totes les respostes possibles són idèntiques.

Inside.cannot\_close Inside.lean 44

Suposem que una taula interna enumera totes les preguntes d'una classe tancada sota negació. La pregunta que es fa preguntant a cada entrada sobre el seu propi número no pot pertànyer a aquesta classe.

Inside.self\_allowed Inside.lean 53

Tothom pot preguntar: "Sóc jo?" La dificultat ve de tractar d'ajustar totes les preguntes possibles a la taula.

Inside.outside Inside.lean 56

Deixem que les preguntes siguin etiquetes externes i cada pregunta té una etiqueta.

## 73

**Registrament de cada acció**

La regla s'ha d'aplicar a tot sistema amb un punt de partida i accions. Una traducció que preserva accions ha de preservar el resultat. En el codi, l'acció més recent va al front de la llista.

Word.commutes Word.lean 25

Si una traducció conserva el que fa cada acció, traduir després de qualsevol seqüència d'accions també dóna un resultat corresponent.

Word.universal Word.lean 31

Envia el registre buit al punt de partida i respecta cada acció. Això determina de manera única com traduir cada seqüència en un estat.

Word.remembers Word.lean 39

En la màquina que només registra accions, seguir qualsevol seqüència d'un registre buit deixa aquesta mateixa seqüència en el fitxer.

Word.read Word.lean 44

Si un mètode comú simplement realitza una seqüència d'accions, provar-ho una vegada en el gravador revela la seqüència.

Word.action Word.lean 47

Una regla que respecta totes les accions de preservació de traducció és equivalent a realitzar una seqüència única i fixa d'accions.

Word.every\_word Word.lean 58

Cada seqüència finita fixat amb antelació realment funciona de manera coherent a través de màquines.

Word.rename Word.lean 64

Renomenar les accions en el registrator i la seqüència resultant segueix la entrada de renomenat per entrada.

Word.only\_silence Word.lean 69

Amb almenys dos tipus d'acció, una regla comuna que respecta les traduccions i també afavoreix cap nom d'acció pot realitzar només la seqüència buida.

Word.no\_labels Word.lean 82

Quan no hi ha cap tipus d'acció, el mètode consistent simplement ens deixa al punt de partida.

## 74

**Qualsevol nombre de dies a un ritme fixat**

Els primers cinc resultats pregunten si una manera de triar un temps pot funcionar en tots els llocs. Els següents cinc arreglen una màquina i un punt de partida. Les lectures depenen només dels estats complets, però podem variar la prova.

Policy.clock Policy.lean 13

Prova un rellotge a comptar nombres naturals una vegada. Revela el nombre de passos fixos únics per a qualsevol regla que respecti totes les traduccions que conserven passos.

Policy.all\_numbers Policy.lean 23

Cada nombre de passos no negatius fixos compleix aquest requisit de coherència.

Policy.not\_forced Policy.lean 27

Nomina qualsevol nombre de passos. Una altra regla coherent pot prendre un nombre diferent de passos.

Policy.double Policy.lean 36

Canvia de sumar un a sumar dos. Començant a zero i fent el mateix nombre de passos ara dóna el doble de resultat.

Policy.neutral\_pace Policy.lean 43

Si fins i tot combinar dos passos en un ha de preservar el resultat d'aquesta mateixa regla, només pot retornar el punt de partida.

Trace.test Trace.lean 20

Una prova fixa pot produir un registre complet si i només si cada visita a un estat complet donat dóna la mateixa resposta.

Trace.unrestricted Trace.lean 30

Un camí pot suportar qualsevol registre de lectures exactament quan visita un estat complet diferent cada dia.

Trace.single Trace.lean 43

Donada la regla i el camí, les observacions anteriors estableixen una lectura exactament quan ja hem observat l'estat per a aquell dia.

Trace.future Trace.lean 63

Després d'observar a través de l'emplaçament k, sabem totes les lectures exactament quan l'emplaçament següent torna a un estat complet que hem vist abans.

Trace.reachable\_known Trace.lean 79

Dues proves produeixen el mateix registre complet exactament quan coincideixen en cada estat visitat.

## 75

**Avançant el temps un pas a la vegada**

Podem aplicar la mateixa regla repetidament. Una repetició significa que un estat complet es repeteix. Un retorn a l'inici significa que l'estat és el de la ranura zero.

Step.add Step.lean 17

Fes un pas i després un altre. Arribem al mateix punt que si haguéssim fet el nombre combinat de passos des del principi.

Step.move Step.lean 22

Des de dos estats complets idèntics, fer el mateix nombre de passos addicionals dóna resultats idèntics.

Step.push Step.lean 26

Una traducció que conserva un pas també conserva el resultat d'un nombre qualsevol de passos successius des del principi.

Step.count Step.lean 32

Comença a zero i afegeix-hi un cada cop. La lectura és igual al nombre de passos realitzats.

Step.injective Step.lean 37

Si un pas mai fusiona estats diferents, cap nombre finit de passos els fusiona.

Step.forward Step.lean 42

Si un estat complet es repeteix, cada estat arribat més tard al llarg d'aquest camí també es repeteix.

Step.no\_early\_repeat Step.lean 50

Si l'estat en el slot k mai torna, ni aquest slot ni cap slot anterior pot tornar a repetir el seu estat més tard.

Step.cycle Step.lean 58

Quan un pas mai fusiona estats, una repetició en qualsevol lloc del camí és equivalent al retorn de l'estat inicial.

Step.far Step.lean 68

Si l'estat inicial torna una vegada, tornarà més enllà de qualsevol termini que nominem.

Step.rare Step.lean 77

Quan un pas mai fusiona estats, l'estat en un moment escollit mai tornar significa exactament que tot el camí és lliure de repeticions.

## 76

**Apareixent de nou i desapareixent de nou**

Comencem amb sí, després no des de l'emplaçament 1 fins a l'emplaçament k. Sempre que un resultat requereixi que el registre sigui possible, mantingui aquesta condició explícita.

Again.earliest Again.lean 24

Amb un sí inicial i k no respostes en una fila, cap d'aquestes k ranures pot tenir l'estat inicial.

Again.minimal Again.lean 31

Mentre l'estat inicial es mantingui fora durant la interrupció, dir que sí només en l'estat inicial reproduirà el registre.

Again.admissible Again.lean 33

Un sí inicial seguit de k no respostes és possible exactament quan la màquina evita l'estat inicial durant aquest estirament.

Again.at\_time Again.lean 38

Donat aquest registre, cada prova permesa diu que sí en un moment determinat exactament quan la màquina torna a l'estat inicial llavors.

Again.infinitely Again.lean 47

Si l'estat inicial dóna un sí i es repeteix, hi haurà un sí posterior per molt que esperem.

Again.weak Again.lean 52

Donat un possible registre d'interrupció, cada prova permesa ha de dir que sí de nou exactament quan es repeteix l'estat inicial.

Again.often\_iff Again.lean 60

En la mateixa premissa, les condicions que garanteixen un altre sí també garanteixen un sí posterior més enllà de qualsevol termini.

Again.after\_loss Again.lean 65

Cada prova que comença amb sí i no dóna cap pas més tard ha de dir que sí de nou exactament quan l'estat inicial es repeteix.

Again.relapse Again.lean 75

Si la interrupció dura almenys un interval i l'estat inicial es repeteix, les respostes no es repeteixen també més enllà de cada termini.

Again.incompatible Again.lean 85

Si un no pot passar cada termini, no hi ha cap moment en què la resposta sigui sí per sempre.

Again.no\_law Again.lean 90

Una regla i una possible interrupció de longitud positiva per si sola no poden forçar cada prova fixa a dir sí per sempre.

Again.split Again.lean 97

O totes les proves permeses diuen que sí repetidament sense quedar-se sí o alguna prova permesa mai diu que sí de nou.

## 77

**L'estat en l'últim dia de la interrupció**

Llegeix no des de l'emplaçament 1 fins a l'emplaçament k i sí per sempre després. Per a k positiu l'estat a l'últim no determina si aquesta lectura és possible.

Restoration.unpack Restoration.lean 14

Un calendari que comença amb sí, es trenca per diversos intervals i després es manté amb sí té una interrupció i una continuïtat eventual.

Restoration.forbid Restoration.lean 21

Si un sí permanent finalment segueix la interrupció, l'estat complet de la seva slot final mai pot tornar.

Restoration.optimistic Restoration.lean 32

Si aquest últim estat no torna mai, exclou tots els estats visitats durant la interrupció. Llavors cada slot des del següent en endavant dóna un sí.

Restoration.pessimistic Restoration.lean 44

Sota la mateixa condició, deixar que només l'estat inicial compti com a sí dóna un calendari amb només un sí a l'emplaçament zero.

Restoration.criterion Restoration.lean 54

Després d'almenys un no consecutiu, la recuperació permanent el dia especificat és possible exactament quan l'estat final de la interrupció mai es repeteix.

Restoration.eventual Restoration.lean 60

Si alguna lectura es recupera definitivament després de la interrupció, hi ha una lectura que es recupera permanentment tan aviat com acaba la interrupció.

Restoration.alternatives Restoration.lean 67

Sempre que sigui possible la recuperació permanent, la mateixa regla també permet una altra lectura que mai diu que sí després de la interrupció.

Restoration. never\_compelled Restoration.lean 76

Donada una possible interrupció, la regla per si sola no pot fer que cada lectura es recuperi de manera permanent immediatament després.

Restoration.all\_lengths Restoration.lean 81

Si un pas mai fusiona estats i un registre de recuperació permanent després d'una interrupció positiva és possible, llavors cada registre és possible.

Restoration.shorter Restoration.lean 85

Si la recuperació permanent és possible després d'una interrupció més llarga, una lectura diferent pot produir una interrupció més curta també.

Restoration.boundary Restoration.lean 89

Amb una interrupció de longitud zero, un sol punt estacionari pot donar un sí permanent. Ja no necessitem que l'últim estat s'allunyi.

## 78

**Comptar els estats complets**

Comptar només estats diferents realment accessibles des del punt de partida triat. Les lectures idèntiques poden venir de diferents estats en dies diferents.

Size.count\_bound Size.lean 14

Una llista que conté una seqüència d'estats diferents ha de ser almenys tan llarga com aquesta seqüència.

Size.segment Size.lean 28

Si els estats en un tram d'un camí són tots diferents, qualsevol límit superior en el compte per a tot el camí ha de ser almenys la longitud d'aquest tram.

Size.grow Size.lean 35

Un límit superior vàlid en el conte de l'estat es manté vàlid si el augmentem.

Size.collision Size.lean 39

Si al màxim n estats són alcançables, almenys dos slots de zero a n ja comparteixen un estat.

Size.forced\_cycle Size.lean 47

Amb un nombre finit d'estats assolibles i sense fusió en un pas, l'estat inicial ha de tornar.

Size.two\_signs Size.lean 51

En un sistema tan finit, un cop un sí dóna lloc a un no, ambdues lectures es repeteixen més enllà de qualsevol data futura.

Size.minimum Size.lean 57

La recuperació permanent després d'una interrupció de k slots consecutius requereix almenys k més 2 estats complets.

Size.merging Size.lean 61

Si un nombre finit d'estats assolibles produeixen recuperació permanent, la funció de pas no pot ser un a un en tot l'espai d'estats.

Size.autonomous\_cover Size.lean 68

Si l'emplaçament j repeteix un estat anterior, cap estat nou apareixerà mai després. Veiem com a màxim j estats en tot.

Size.exact\_cap Size.lean 81

Un límit de n cobreix tots els estats assolibles si i només si algun estat ja es repeteix en els primers n més 1 slots.

## 79

**Què ens pot dir sobre el futur una mostra limitada?**

Que k comenci a comptar les respostes no consecutives i m les respostes sí consecutives que hem vist després. A menys que digui el contrari, ja hem vist almenys un sí després de la interrupció.

Window.from\_forever Window.lean 15

Si la resposta inicial és sí i cada slot després de la interrupció dóna sí, tot el calendari compleix el patró objectiu.

Window.across Window.lean 27

Un cop hem vist una recuperació, l'estat complet en qualsevol slot de la interrupció difereix de cada estat posterior de la mostra.

Window.loop Window.lean 42

Si un estat complet es repeteix durant la recopilació de respostes sí després de la recuperació, la resposta es manté sí per sempre.

Window.cost Window.lean 58

Després de k respostes no consecutives seguides de m respostes sí consecutives, un no posterior requereix almenys k més m estats complets.

Window.guarantee Window.lean 66

Donat un estirament positiu de la recuperació observada, un límit superior estrictament per sota de k més m garanteix una recuperació permanent.

Window.universal Window.lean 70

Aquesta inequalitat estricta funciona per a cada màquina que hem definit. No necessitem cap diagrama de cables per a cap màquina en particular.

Window.three\_observations Window.lean 73

Amb un màxim de quatre estats, dos dies de no seguits de sí des del tercer dia fins al cinquè dia garanteixen que sí per sempre.

## 80

**Un quadrant rotatiu i un comptador que s'atura**

Un exemple es torna a escurcir just després que la mostra s'acabi. L'altre es manté encès després. Mostren els límits de quant de temps hem de veure i quants estats necessitem per produir el disc.

Wheel.position Wheel.lean 14

El rellotge avança una posició a cada vegada. Divideix el nombre total de passos pel nombre de posicions i la resta ens diu on estem.

Wheel.wheel\_size Wheel.lean 21

Un quadrant amb un nombre positiu de posicions els visita a tots. Qualsevol límit que la cobreix ha de ser almenys el nombre de posicions.

Wheel.sample Wheel.lean 32

Un quadrant amb només k més m posicions pot donar un primer sí, després k no respostes seguides per m respostes sí.

Wheel.fails\_next Wheel.lean 48

L'endemà després de l'últim sí conegut, aquest quadrant torna a ser no.

Wheel.sharp Wheel.lean 54

Per a k i m positius, la mostra garanteix que sí des d'aleshores per a totes les màquines permeses exactament quan el límit superior és inferior a k més m.

Wheel.stops Wheel.lean 64

Un comptador diferent avança una posició a la vegada i s'atura per sempre a la posició k més 1.

Wheel.lasts Wheel.lean 71

Aquest comptador d'aturaments produeix tot el registre de exactament k slots foscos seguits de sí per sempre.

Wheel.hold\_size Wheel.lean 78

Començar a zero i parar al final només requereix k més 2 estats per a tot el camí.

Wheel.attainable Wheel.lean 81

Amb almenys un forat fosc, hi ha un exemple de recuperació permanent exactament quan permetem almenys k més 2 estats.

Wheel.twin Wheel.lean 88

El cadàver i el comptador d'aturament coincideixen en cada ranura fins al final de les observacions. En la següent ranura una es va a fosc i l'altra es manté encesa.

Wheel.threshold Wheel.lean 104

Amb un límit de quatre estats, sí en els dies tres i quatre queda curt. Veure que sí fins al dia cinc és suficient.

Pàgines · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Entrada següent · 81](book-3-3.md#81)

[Guia de lectura](README.md) · [Llegeix junts (5)](lessons.md) · [Passatges de la Bíblia (66)](scripture.md) · [Preguntes de la Bíblia (265)](questions.md) · [El que suposem (144)](premises.md) · [El que podem concloure (49)](claims.md)
