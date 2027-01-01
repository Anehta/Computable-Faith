# Credo · 2 · De l’existence au Christ ? · 41–72

[Guide de lecture](README.md) · [Lire ensemble (5)](lessons.md) · [Les passages de la Bible (66)](scripture.md) · [Questions bibliques (265)](questions.md) · [Prémisses (144)](premises.md) · [Conclusions (49)](claims.md)

Français · [English](../en/book-2-2.md) · [简体中文](../zh-Hans/book-2-2.md) · [Indice des langues](../../LANGUAGES.md)

> Cette traduction est en partie automatique et peut contenir des erreurs. Avant d’enseigner ou de partager ce texte, comparez-le à l’original. La mention EN signale les passages en anglais.

Cette édition conserve la pagination d’origine. Consultez l’original pour les schémas, les formules et les expériences.

Pages · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72)

## 41

**Comment on dit "au moins autant" ?**

D’abord nous assurer que nous pouvons compter le nombre requis d’objets. Combinez ensuite les petites questions en un tableau de réponses par chiffres.

Equality.fill\_depth Spectrum.lean 43

Demander successivement des objets plus distincts ajoute le même nombre de quantificateurs imbriqués.

Equality.makes\_space Spectrum.lean 50

Une fois que nous avons trouvé un nombre donné d’objets distincts, aucune liste plus courte ne peut les contenir tous.

Equality.fill\_correct Spectrum.lean 64

Étant donné certains objets distincts en main, nous pouvons trouver le nombre requis de nouveaux exactement lorsque la capacité totale est suffisante.

Equality.atLeast\_correct Spectrum.lean 85

La phrase que nous avons écrite pour "au moins ce nombre" exprime vraiment une limite inférieure sur le compte.

Equality.capacity Spectrum.lean 88

Une salle avec un nombre fixe de sièges peut accueillir un groupe exactement lorsque les personnes ne sont pas plus nombreuses que les sièges.

Equality.sharp Spectrum.lean 98

Pour vérifier s’il y a au moins un objet de plus, arrêter un court donne une mauvaise réponse. En général, nous ne pouvons pas baisser la limite du chèque.

Equality.word\_ok Spectrum.lean 109

Écrire un programme qui dit oui ou non comme une phrase logique préserve sa réponse.

Equality.yes\_branch Spectrum.lean 112

Lorsque la condition est vraie, nous n’avons besoin que de la première des deux réponses.

Equality.no\_branch Spectrum.lean 117

Lorsque la condition échoue, nous n’avons besoin que de la deuxième réponse.

## 42

**Quelles questions dépassent la langue elle-même ?**

Nous n’utilisons que la logique de premier ordre, l’égalité et les variables sans autre sens. L’ajout de noms, de couleurs ou de relations requiert une nouvelle étude.

Equality.profile\_correct Spectrum.lean 126

Transformez les réponses pour chaque compte en une séquence de questions. Pour chaque compte au-delà de la limite choisie, utilisez à nouveau la réponse finale.

Equality.profile\_depth Spectrum.lean 140

Les questions relatives au nombre restent dans la limite choisie pour la nidification.

Equality.sizes\_only Spectrum.lean 153

Dans un langage avec l’égalité seule, chaque phrase sans variables ouvertes peut être remplacée par une combinaison de seuils sur le compte. Cela fonctionne dans des domaines finis et infinis.

Equality.spectra Spectrum.lean 165

Listez les valeurs de vérité pour chaque taille en commençant par zéro. Les phrases utilisant uniquement l’égalité expriment exactement les listes qui finissent par cesser de changer.

Equality.formula\_fixed Spectrum.lean 189

Il ne reste plus qu’une place pour identifier un objet et sans noms ou relations supplémentaires, tout renommer préserve le jugement.

Equality. formulas\_cannot\_name Spectrum.lean 193

Si une formule de ce type sélectionne exactement un objet, il ne peut pas y avoir eu deux objets distincts au départ.

Equality.no\_parity Spectrum.lean 197

Aucune phrase utilisant uniquement l’égalité ne peut tester si la taille est paire pour chaque taille finie positive.

Equality.nat\_room Spectrum.lean 205

Quel que soit le nombre d’endroits que nous spécifions, il y a suffisamment de nombres naturels distincts pour les remplir.

Equality.no\_finiteness Spectrum.lean 209

Toute phrase utilisant l’égalité seule qui tient dans chaque domaine non vide fini tient également dans le domaine infini de tous les nombres naturels.

## 43

**Exister ici et exister partout**

La nécessité est toujours relative aux possibilités que nous admettons. Trouver quelque chose ici ne nous donne pas le droit de supposer que chaque cas est non vide.

Possibility.unavoidable Possibility.lean 21

Quand chaque chose doit venir avec tout ce dont elle a besoin, un cas est non vide exactement quand la source commune est présente.

Possibility.necessary\_iff Possibility.lean 25

Lorsque toutes les dépendances sont respectées, la source commune est présente dans chaque cas exactement lorsque chaque cas n’est pas vide.

Possibility. one\_necessary\_source Possibility.lean 30

Combinez les trois règles pour une source commune avec deux conditions sur chaque monde. Chaque monde est non vide et contient tout ce dont ses membres ont besoin. Une source unique est donc présente partout.

Possibility. path\_characterization Possibility.lean 42

Chaque liste qui respecte les dépendances et comprend A doit inclure B exactement quand nous pouvons suivre les dépendances de A à B.

Possibility. robust\_necessity Possibility.lean 46

Parmi toutes les listes non vides respectant les dépendances, la source commune seule est indispensable à chaque liste.

Possibility. no\_modal\_shortcut Possibility.lean 59

Même avec quelque chose ici et une source unique dans le diagramme, en permettant une liste vide exclure tout ce qui est présent partout.

Possibility.shifting Possibility.lean 69

A et B se relaient. Quelqu’un est toujours présent, mais personne n’est toujours présent.

Possibility. common\_by\_omission Possibility.lean 82

Supposons qu’aucune liste n’est vide, nous pouvons combiner les absences de deux listes, et une liste est finie. Au moins une personne n’est jamais absente.

Possibility.endless\_loss Possibility.lean 106

Continuez à augmenter le point de départ de la liste des entiers. Chaque liste est non vide et nous pouvons continuer à la réduire. Finalement, chaque entier tombe.

Possibility. indistinguishable\_doubles Possibility.lean 114

Deux personnes peuvent toujours apparaître ensemble même quand toutes les règles sont respectées. La seule présence constante laisse l’unicité ouverte.

## 44

**Si les gens sont présents ensemble, pourquoi leur nombre est-il encore incertain ?**

Réduire la liste autant que possible montre seulement que tous ceux qui sont restés sont toujours présents. Nous devons encore nous demander si l’on peut distinguer les deux.

Presence.minimum Presence.lean 23

Si nous pouvons combiner les absences et avoir une liste finie, une liste contient exactement les personnes qui sont toujours présentes.

Presence.iff\_minimum Presence.lean 49

Compte tenu d’une liste finie, nous pouvons combiner deux ensembles d’absences exactement quand une liste existe contenant toutes et seulement les personnes toujours présentes.

Presence.unique\_pattern Presence.lean 55

Les conditions sur les listes garantissent qu’au moins une personne est toujours présente. Toutes ces personnes partagent un modèle d’apparences.

Presence.unique\_bearer Presence.lean 61

L’exigence d’une liste qui sépare chaque paire de personnes distinctes nous donne la garantie supplémentaire qu’une seule personne est toujours présente.

Presence.joint\_room Presence.lean 72

Dans l’exemple où une personne est facultative et tous les autres sont toujours présents, nous pouvons préserver les absences de deux listes à la fois.

Presence.necessary\_room Presence.lean 80

Dans cet exemple, tout le monde sauf la personne facultative est toujours présent.

Presence.mem\_enum Presence.lean 92

La liste finie de nombres que nous générons inclut vraiment tous les nombres dans la plage spécifiée.

Presence.any\_size Presence.lean 103

N’importe quel nombre entier positif peut être le nombre exact de personnes toujours présentes. Même si les listes varient, ces personnes peuvent partager un même modèle d’apparence.

## 45

**Comment les dépendances individuelles forment-elles une voie ?**

Ici, nous suivons les flèches des résultats vers les conditions. La fin de chaque chemin, la réunification des branches et la connexion du diagramme traitent chacun d’un problème différent.

Path.one Dependence.lean 20

Une seule dépendance directe est déjà une voie de dépendance.

Path.append Dependence.lean 22

Si vous pouvez atteindre A et ensuite aller de A à B, joindre les deux chemins vous amène à B.

Path.along Dependence.lean 27

Une propriété préservée le long de chaque bord est préservée jusqu’à l’autre extrémité de n’importe quel chemin fini.

Ground.pinned Dependence.lean 56

Tracer en arrière à partir d’un point sans prérequis nous amène seulement à ce point lui-même.

Ground.bound Dependence.lean 61

Si chaque recherche arrière s’arrête, nous pouvons aller de n’importe quel point à un point sans autre condition préalable.

Ground.normal Dependence.lean 72

Si chaque recherche arrière se termine et chaque fourche peut se rejoindre, nous atteignons un seul point de départ ultime à partir d’un endroit donné.

Ground.transport Dependence.lean 90

Si chaque recherche arrière se termine et que les branches peuvent se rejoindre, deux points connectés quand nous ignorons les directions des flèches nous ramènent au même point de départ ultime.

Ground.one\_source Dependence.lean 100

Un réseau non vide, la fin de chaque recherche en arrière, des branches qui peuvent se rejoindre et un diagramme connecté ensemble garantissent une source commune unique.

Forks.without\_contact Forks.lean 11

Gardez la terminaison et la règle pour les fourchettes, mais laissez deux points isolés. On peut perdre la source commune.

Forks.without\_join Forks.lean 28

Gardez la connexion et la terminaison mais laissez une chose dépendre de deux conditions non liées. Encore une fois, nous pouvons perdre la source commune.

## 46

**Le fait d’avoir une source exclut de remonter pour toujours ?**

Être capable d’arriver au même endroit à la fin diffère d’avoir tous les chemins à la fin.

Ground.near\_forward Dependence.lean 106

Toute route que nous pourrions suivre le long des flèches reste ouverte après que nous effaçons les directions.

Ground.near\_backward Dependence.lean 111

Effacer les directions et nous pouvons également suivre un itinéraire le long des flèches à l’envers.

Ground.conditions Dependence.lean 116

Avec une source commune, il n’y a pas de parties isolées. Les branches de chaque fourche peuvent se rencontrer à la source.

Ground.exact Dependence.lean 122

Dans un réseau non vide où chaque recherche arrière se termine, avoir une source commune unique équivaut à être connecté à chaque fourche capable de se rejoindre.

Ground.unique\_primitive Dependence.lean 126

Une fois que nous avons une source commune sans conditions préalables, il n’y a pas de deuxième point de départ indépendant dans le diagramme.

Ground.rank Dependence.lean 129

Si un niveau marqué par un nombre naturel diminue strictement à chaque pas en arrière, la recherche doit cesser.

Forks.without\_stop Forks.lean 51

Chaque nombre dépend d’un plus grand. Le diagramme est connecté et les branches peuvent se rencontrer, mais nous n’arrivons jamais à un point de départ.

Forks. termination\_not\_required Forks.lean 76

À chaque étape, nous pouvons aller directement à zéro ou continuer à aller à des nombres plus grands. Il y a toujours une source commune unique, mais certains chemins ne finissent jamais.

## 47

**Que pouvons-nous apprendre des enregistrements ?**

Pouvoir chercher une réponse ne nécessite qu’une correspondance. Il laisse ouvert si quelqu’un a appris à l’utiliser ou peut contrôler le résultat.

Info.readable\_iff Information.lean 35

Nous pouvons rechercher une réponse à partir d’un seul signal exactement quand la réponse est la même dans deux situations donnant ce signal.

Info.complete\_iff Information.lean 45

Un signal répond à chaque question "oui ou non" sur les essais si et seulement si des essais distincts donnent toujours des signaux distincts.

Info.propagate Information.lean 54

Supposons qu’il y ait une source commune, chaque recherche arrière se termine et les entrées déterminent les résultats en aval. Des enregistrements identiques à la source donnent ensuite des enregistrements identiques dans tout le réseau.

Info.source\_criterion Information.lean 63

Dans ce réseau déterministe, la source peut distinguer tous les essais exactement quand les enregistrements de l’ensemble du réseau peuvent les distinguer.

Info.first\_difference Information.lean 71

Si le réseau change et que les entrées déterminent les résultats en aval, seule la source peut changer tandis que toutes ses entrées directes restent fixes.

Info.frozen Information.lean 83

Lorsque les entrées déterminent les résultats en aval et que chaque recherche arrière se termine, la fixation de la source commune fixe l’ensemble du réseau.

Info.powers Information.lean 87

Si le signal distingue tous les cas, être capable de le régler à n’importe quelle valeur possible équivaut à être capable de réaliser n’importe quelle description possible d’un cas.

Info.signal\_not\_control Information.lean 96

Le même affichage distingue deux situations. Un contrôleur peut sélectionner les deux et un autre ne peut sélectionner qu’un seul. Voir la différence n’est pas une garantie de contrôle.

Info.internal\_limit Information.lean 106

Si chaque état ne peut encoder qu’une seule question, au moins une question oui ou non sur les États sera manquante de la liste.

Info.two\_laws Information.lean 118

Deux points avec une seule dépendance unidirectionnelle remplissent les trois conditions. Les chemins se terminent, les branches peuvent se rejoindre et le diagramme est connecté.

Info.need\_local\_law Information.lean 129

Permettez à un point en aval de changer par lui-même. La source peut rester fixe tant que les dossiers combinés distinguent encore deux cas.

## 48

**Comment pouvons-nous relier deux noms ?**

Il faut d’abord des indices cohérents. Lisez chaque lien de la même personne dans n’importe quelle direction et suivez les liens un par un le long d’une chaîne.

Names.rev Names.lean 25

Si une chaîne d’indices de la même personne mène de A à B, elle mène aussi de B à A.

Names.trans Names.lean 30

Si les preuves relient A à B comme étant la même personne, et relient aussi B à C de cette manière, elles relient A à C.

Names.same Names.lean 32

Si chaque indice de la même personne est fiable, une chaîne de ces indices identifie toujours une personne.

Names.conflict Names.lean 40

Si un récit fiable indique que les noms de deux groupes différents désignent des personnes différentes, les membres de ces groupes doivent être distincts.

Names.card Names.lean 48

Deux noms sont reliés par des liens de même personne exactement lorsque les listes de noms accessibles à partir de chacun sont identiques.

Names.faithful Names.lean 55

Sans conflit, nous pouvons assigner une personne différente à chaque groupe de noms connectés et satisfaire tous les indices.

Names.consistent Names.lean 59

L’attribution de tous les noms aux personnes est possible exactement lorsqu’aucune paire explicitement appelée différente n’est également connectée par des liens de même personne.

Names.equality Names.lean 65

Avec des indices cohérents et aucune limite sur le nombre de personnes, deux noms doivent se référer à la même personne seulement si une chaîne d’indices de la même personne les relie.

## 49

**Quand peut-on écarter une autre personne ?**

On peut fusionner deux noms ? Comparer une question similaire dans le réseau. Si tout le monde doit passer par une seule personne, cela exclut-il d’autres équipes ?

Names.fuse Names.lean 71

Une fois que nous remplaçons le numéro de B par celui de A, les deux ont le même numéro.

Names.changed Names.lean 73

Lorsque nous fusionnons deux groupes de nombres, tous les nombres précédemment distincts qui deviennent égaux doivent provenir de ces deux groupes.

Names.can\_merge Names.lean 82

Si aucun indice ne dit que les deux groupes nomment des personnes différentes, les traiter comme une seule personne correspond toujours à chaque condition connue.

Names.inequality Names.lean 92

Avec des indices cohérents, deux noms doivent se référer à des personnes différentes si et seulement si au moins un indice entre les deux groupes indique que les personnes sont différentes.

Names.undecided Names.lean 98

Sans une chaîne de la même personne ni la preuve de personnes différentes, nous pouvons organiser un cas avec une seule personne et un autre avec deux.

Names.elimination Names.lean 104

Si la liste inclut vraiment tout le monde et que nous avons exclu tous les autres candidats, nous pouvons identifier celui qui reste.

Network.aligns Network.lean 10

Dans le réseau d’essai, la personne qui décide si l’équipe couvre tous les itinéraires est la personne même par laquelle tous les itinéraires menant à un terminal public doivent passer.

Network.one Network.lean 24

Marquez les deux terminaux comme des personnes aussi. Il n’y a encore qu’une seule personne à travers laquelle tous les chemins doivent passer.

Network.both\_teams Network.lean 36

Une seule personne peut couvrir toutes les routes. Les autres peuvent aussi réussir en couvrant les deux terminaux.

Network.weaker Network.lean 44

Même avec une seule personne sur chaque route, les deux équipes d’une division peuvent réussir. Les deux exigences diffèrent par leur force.

## 50

**Par quels points doit passer chaque route ?**

Spécifiez les points que nous pouvons utiliser le long d’un chemin. Si un chemin à travers cette région existe, nous pouvons étudier quels points chaque itinéraire a besoin.

Route.start Routes.lean 19

Une région permettant un trajet complet doit inclure son point de départ.

Route.last Routes.lean 24

Une région permettant un trajet complet doit également inclure sa destination.

Route.relax Routes.lean 29

Élargissez la région et chaque route précédemment ouverte reste ouverte.

Route.prepend Routes.lean 34

Ajoutez une étape à l’avant et incluez le nouveau point de départ dans la région pour faire une route plus longue.

Route.append Routes.lean 38

Deux chemins qui se rencontrent d’un bout à l’autre dans la même région forment également un chemin dans cette région.

Route.plain Routes.lean 43

Supprimez les restrictions sur les points le long du chemin et toutes les routes précédemment ouvertes resteront ouvertes.

Route.paths Routes.lean 48

Si un chemin existe, nous pouvons le suivre quand chaque point est autorisé.

Route.tails Routes.lean 53

À partir de chaque point le long d’un itinéraire autorisé, nous pouvons continuer vers sa destination initiale.

Route.trim Routes.lean 58

En supprimant les points inaccessibles à partir d’un point de départ antérieur, cette partie du parcours à travers le point de départ actuel est préservée.

RouteOrder.closed Routes.lean 71

Si le fait de remonter un pas à la fois doit s’arrêter, le fait de revenir au moins un pas à la fois ne peut pas non plus durer éternellement.

RouteOrder.lower\_of\_ne Routes.lean 80

Pour aller d’un point A à un autre point B, il faut au moins une étape.

RouteOrder.no\_loop Routes.lean 85

Si chaque recherche arrière s’arrête, aucun nombre positif d’étapes ne peut nous ramener au même endroit.

## 51

**Dans quel ordre devons-nous passer par ces points ?**

Tracer un message du destinataire jusqu’à la source. Si chaque route de retour de B passe par C, alors C est plus proche de la source que B ou est B lui-même.

RouteOrder.antisym Routes.lean 89

Supposons que chaque recherche en arrière doit s’arrêter. Si nous pouvons retracer A à B et B à A, ils doivent être à la même position.

RouteOrder.minimal Routes.lean 95

À la fin de chaque recherche à l’envers, tout ensemble non vide de points candidats a au moins un point à partir duquel nous pouvons remonter à aucun autre candidat.

RouteOrder.self Routes.lean 108

Chaque itinéraire commençant à un point inclut ce point.

RouteOrder.endpt Routes.lean 109

Tous les itinéraires menant à une destination donnée incluent cette destination.

RouteOrder.transfer Routes.lean 111

Si un point requis est différent du point de départ, il reste inévitable après toute première étape.

RouteOrder.below Routes.lean 114

Si nous pouvons atteindre la source, nous pouvons aussi atteindre chaque point qui se trouve sur tous les chemins qui y mènent.

RouteOrder.comesAfter Routes.lean 117

Chaque chemin vers la source passe par A. Chaque chemin de A à la source passe par B. Donc le chemin d’origine doit passer par B aussi.

RouteOrder.if\_children Routes.lean 120

Avant d’atteindre la source, si un point est inévitable après chaque première étape possible, il est déjà inévitable.

RouteOrder.compare Routes.lean 127

Les points sur chaque route d’un endroit donné à la source ont un ordre. Au moins un des deux se trouve sur chaque route de l’autre à la source.

RouteOrder.nearest Routes.lean 142

De n’importe quel groupe non vide de points partagés inévitables nous pouvons choisir celui le plus proche de la source. Tous les autres doivent le traverser pour atteindre la source.

## 52

**Quand les rencontres par paires impliquent-elles qu’une personne soit présente tout au long ?**

Comptez uniquement les points marqués comme personnes à l’avance. Les routes peuvent partager une machine sans partager une seule personne.

Bottleneck.flip Bottleneck.lean 25

Si les routes de A et B partagent un point inévitable, l’échange de A et B préserve ce fait.

Bottleneck.backwards Bottleneck.lean 29

Si les marques sur deux chemins ne se chevauchent pas, l’échange des chemins les rend disjoints.

Bottleneck.consolidate Bottleneck.lean 35

Supposons que chaque pas en arrière possible de ce côté partage une personne inévitable avec l’autre côté. Nous pouvons trouver une personne que les deux parties doivent déjà traverser.

Bottleneck.advance Bottleneck.lean 48

Si les côtés n’ont pas de personne inévitable en commun, un côté encore court de la source peut prendre au moins un pas en arrière et garder cette propriété.

Bottleneck.lift Bottleneck.lean 55

Supposons que deux routes ne partagent pas de personnes. Si le point que nous voulons ajouter ne partage personne avec l’autre route, nous pouvons ajouter cette étape en toute sécurité.

Bottleneck.base Bottleneck.lean 63

Quand une extrémité est déjà la source et que les deux côtés ne partagent aucune personne inévitable, nous pouvons directement choisir deux routes qui ne partagent pas de personnes.

Bottleneck.disjoint\_routes Bottleneck.lean 70

Si chaque recherche arrière s’arrête, deux parties sans personne inévitable en commun ont des itinéraires complets qui ne partagent aucune personne.

Bottleneck.pair\_iff Bottleneck.lean 92

Chaque paire de routes remontant aux deux destinataires partage une personne exactement quand il y a une personne qu’aucune des deux parties ne peut éviter.

Bottleneck.common Bottleneck.lean 113

Compte tenu d’une source et d’un destinataire, supposons que chaque recherche arrière se termine et que chaque paire de routes complètes partage une personne. Parmi les gens de chaque route, exactement un est le plus proche de la source.

Bottleneck.from\_gate Bottleneck.lean 130

Si une personne est sur chaque itinéraire, deux itinéraires rencontreront bien sûr cette personne.

Bottleneck.criterion Bottleneck.lean 133

Dans nos conditions de réseau, tester si chaque paire de routes partage une personne équivaut à tester un messager commun unique le plus proche de la source.

Bottleneck.failure Bottleneck.lean 139

Si aucune personne n’est sur chaque route du réseau, nous pouvons choisir deux routes qui ne partagent aucune personne.

## 53

**Tracer les différences dans ce que nous recevons de retour à l’expéditeur**

Mettez tous les messages des destinataires ensemble. Si les entrées déterminent les sorties, une différence dans les sorties conduit à une différence en amont.

Transmission.trace\_change Transmission.lean 22

Dans un réseau où les entrées déterminent les résultats en aval, différents enregistrements au destinataire nous permettent de tracer un chemin des différences jusqu’à la source.

Transmission. carries\_difference Transmission.lean 40

Si l’enregistrement en aval distingue deux essais, l’enregistrement à chaque poste inévitable doit également les distinguer.

Transmission.clarity Transmission.lean 46

Si les dossiers reçus distinguent tous les cas, les dossiers de tout poste commun à chaque itinéraire les distinguent également tous.

Transmission.source\_clear Transmission.lean 54

Si l’enregistrement reçu distingue tous les cas, l’enregistrement à la source les distingue également tous.

Transmission.read\_together Transmission.lean 58

Dans ces conditions, la source et le message partagé peuvent répondre aux mêmes questions oui ou non sur les essais à partir de leurs dossiers.

Transmission.source Transmission.lean 91

Dans des conditions de réseau complet, il existe une source commune unique. Il est présent dans chaque cas et ses dossiers distinguent tous les procès.

Transmission.channel Transmission.lean 97

Pour une telle source, il y a exactement un poste humain le plus proche commun à chaque route. Il occupe une place différente de la source et distingue autant d’épreuves.

Transmission.combined Transmission.lean 104

L’intégration des deux arguments dans un seul réseau permet d’identifier à la fois la source commune unique et le poste partagé le plus proche.

Transmission.no\_visibility Transmission.lean 111

Si les dossiers en aval ne parviennent pas à distinguer tous les essais, nous pouvons donner un exemple où la source distingue les essais que le poste inévitable ne peut pas.

## 54

**Combiner les listes d’un nombre infini de personnes**

Commencez par une méthode mathématique générale. Ajoutez une personne à la fois et laissez combiner n’importe quelle chaîne de listes imbriquées.

Chain.le\_self Chain.lean 26

Tout le monde sur une liste appartient à cette liste.

Chain.antisym Chain.lean 28

Si chacune des deux listes contient l’autre, elles listent les mêmes personnes.

Chain.trans Chain.lean 31

Tout le monde sur la liste A est sur la liste B. Tout le monde sur la Liste B est sur la liste C. Donc, tout le monde sur la Liste A est sur la Liste C.

Chain.member Chain.lean 34

Combinez les personnes de plusieurs listes et chaque liste originale est contenue dans la liste combinée.

Chain.extend Chain.lean 50

L’ajout d’une personne choisie maintient tout le monde déjà sur la liste.

Chain.compareWith Chain.lean 52

Comparez n’importe quelle étape avec une étape qui répond à la règle d’ajout d’une personne à la fois. L’autre étape s’intègre à l’intérieur ou contient déjà son étape suivante.

Chain.tight Chain.lean 72

Chaque étape que nous construisons répond à la règle d’ajouter une personne à la fois.

Chain.tower Chain.lean 102

Les listes cultivées de la manière spécifiée peuvent être comparées. L’un doit contenir l’autre.

Chain.top Chain.lean 108

Choisissez quelqu’un de nouveau chaque fois que quelqu’un est manquant et permettez aux listes imbriquées d’être combinées. On peut inclure tout le monde.

Chain.induction Chain.lean 120

Supposons qu’une propriété tient pour la liste vide, survit à l’ajout de toute personne et survit à la combinaison de listes imbriquées. Alors ça vaut pour la liste de tout le monde.

## 55

**Combien impliquent trois règles de vote ensemble ?**

Plus de votes oui ne peuvent pas faire de mal. Inverser chaque vote inverse le résultat. Compter les lignes d’abord et les colonnes d’abord donne la même réponse sur chaque table carrée.

Selection.endpoints Selection.lean 31

Si plus de "oui" ne peut pas faire de mal et inverser tous les votes inverse le résultat, le rejet unanime perd et l’approbation unanime gagne.

Selection.exclusive Selection.lean 36

En vertu de ces deux règles, deux équipes n’ayant pas de membres communs ne peuvent pas soumettre chacune la proposition par elles-mêmes.

Selection.no\_split Selection.lean 40

Lorsque les trois règles de vote s’appliquent, deux équipes qui perdent séparément perdent également ensemble.

Selection.chain\_limit Selection.lean 68

Prenez une chaîne d’équipes perdantes imbriquées de n’importe quelle longueur. Les trois règles garantissent que même l’équipe combinée perd.

Selection.single Selection.lean 86

Même avec un nombre infini d’électeurs, les trois règles garantissent que quelqu’un peut porter la proposition avec un seul vote.

Selection.individual Selection.lean 95

Supposons qu’un plus grand nombre de "oui" ne puisse pas faire de mal et que le renversement de chaque vote renverse le résultat. Si une personne peut gagner seule, la proposition doit perdre sans cette personne.

Selection.identity Selection.lean 106

Si le résultat de chaque vote correspond toujours à la fois au vote de A et au vote de B, A et B doivent être la même personne.

Selection.exactly\_one Selection.lean 109

Ensemble, les trois règles donnent un électeur décisif unique. Le résultat est toujours en accord avec la réponse de cette personne.

Selection.point\_laws Selection.lean 114

Choisir un électeur décisif à l’avance et prendre la réponse de cette personne comme résultat satisfait vraiment aux trois règles.

Selection.as\_point Selection.lean 117

Si une règle s’accorde avec le vote d’une personne dans chaque bulletin de vote, c’est la même fonction que de lire ce vote directement.

Selection.characterization Selection.lean 122

Les trois conditions de vote réunies équivalent à avoir exactement un électeur dont le vote détermine toujours le résultat.

Selection.no\_anonymous Selection.lean 132

Avec deux personnes distinctes, nous ne pouvons pas respecter les trois conditions et aussi insister sur le fait que l’échange de deux votes ne change jamais le résultat.

## 56

**Qu’est-ce qui peut changer si nous abandonnons une règle ?**

Vérifiez les trois conditions sur de petits exemples. Ensuite, demandez- lui séparément s’il est possible d’aider tout le monde ensemble et chaque personne individuellement.

Choices.more\_mono Choices.lean 19

Quand une majorité de trois approuve déjà, un nouveau oui ne peut pas causer une perte.

Choices.more\_dual Choices.lean 25

Inverser les trois votes et le résultat de la majorité inverse aussi.

Choices.table\_result Choices.lean 33

Sur la même table carrée à trois personnes, celui qui prend la majorité des rangées d’abord gagne et celui qui prend la majorités des colonnes d’abord perd.

Choices.without\_exchange Choices.lean 36

Le vote à la majorité entre trois répond aux deux premières règles. Sans la règle de la ligne et de la colonne, une personne n’a pas besoin de décider du résultat.

Choices.without\_dual Choices.lean 46

Qu’un seul oui suffise. Plus de "oui" ne peut pas faire de mal et les lignes et les colonnes sont d’accord, mais inverser tous les votes peut garder le résultat inchangé. Aucun électeur n’a à le décider.

Choices.without\_mono Choices.lean 62

Prenez toujours le contraire d’un vote particulier. Cela respecte le renversement et l’ordre du décompte, mais plus de votes oui peuvent faire mal. La règle est de ne pas copier le vote de qui que ce soit.

Choices.common Choices.lean 82

Supposons que le succès pour tout le monde suit les trois règles et qu’aucun bénéficiaire individuel n’a deux équipes de réussite disjointes. Une seule et même personne décide alors du succès de chaque bénéficiaire.

Choices. joint\_can\_hide\_backups Choices.lean 99

Même lorsque la réussite de tous ensemble dépend d’une seule personne, un bénéficiaire particulier peut avoir d’autres aides. Cochez « tout le monde ensemble » et « chaque personne » séparément.

## 57

**Qui rencontrons-nous sur chaque chemin ?**

Une équipe réussit quand chaque itinéraire complet rencontre au moins un membre de l’équipe.

Cuts.increasing Cuts.lean 23

Une fois qu’une équipe couvre toutes les voies de transmission, en ajoutant des personnes, toutes les voies sont couvertes.

Cuts.presence Cuts.lean 28

Étant donné un destinataire et une source accessible, quelqu’un peut couvrir chaque itinéraire seul exactement quand cette personne est sur chaque itinéraire.

Cuts.all\_or\_none Cuts.lean 40

Si une équipe échoue, les autres doivent réussir. Cette condition équivaut à exiger que chaque paire de routes partage une personne.

Cuts.sole Cuts.lean 61

Tout le monde sauf une personne donnée échoue même ensemble exactement quand il y a un itinéraire qui ne rencontre aucun autre messager.

Cuts.exact\_person Cuts.lean 76

Le succès d’une équipe ne dépend que du fait qu’une personne se joigne exactement au moment où chaque itinéraire rencontre cette personne et au moins un itinéraire ne rencontre que cette personne.

Cuts.dual\_point Cuts.lean 89

Dans un réseau avec une racine où la trace arrière finit toujours, exactement un côté de chaque division réussit si et seulement si quelqu’un est sur chaque route et est la seule personne sur au moins une route.

Cuts.coincide Cuts.lean 103

Pour ces règles sur la couverture des routes, si exactement un côté réussit dans chaque division, les trois conditions de vote sont déjà valables.

Cuts.no\_second Cuts.lean 111

Si exactement un côté réussit dans chaque division, deux personnes distinctes ne peuvent pas couvrir toutes les routes seules.

## 58

**Être capable et désireux d’aider**

Il y a deux façons d’utiliser un bon. Spécifiez d’abord ce qui peut être fait et le coût. Ensuite, comparez les choix effectués selon différentes méthodes de notation.

Gift.singles Gift.lean 23

Si les noms ne font aucune différence pour le score, deux résultats qui ne profitent qu’à une seule personne devraient avoir des scores égaux.

Gift.strict\_iff Gift.lean 31

Supposons que tous les bénéficiaires seuls comptent également et qu’aider une personne de plus améliore toujours le résultat. Une alternative est plus efficace que d’aider une seule personne quand elle en aide au moins deux.

Gift.capacity Gift.lean 57

Selon les règles de vote, si chaque personne n’a pas d’équipe de secours indépendante, exactement un participant peut apporter le succès à tout le monde seul et est nécessaire pour chaque équipe réussie.

Gift.outcome Gift.lean 74

Si le participant clé peut bénéficier tout le monde seul et choisit d’abandonner leur propre part, exactement les autres personnes bénéficient.

Gift.offered Gift.lean 78

Sous ces hypothèses sur la capacité et la notation, il y a une personne clé unique qui peut transférer leur bénéfice à d’autres. Le résultat s’améliore strictement quand au moins deux autres en bénéficient.

Gift.still\_more Gift.lean 90

Donner des points supplémentaires à une personne en particulier peut toujours préserver la règle selon laquelle garder tous les bénéficiaires actuels et en ajouter un de plus améliore le résultat.

Gift.reversal Gift.lean 101

Pour les deux mêmes utilisations du bon, donner un poids supplémentaire uniquement à soi-même peut inverser la préférence tout en valorisant chaque bénéficiaire supplémentaire.

Roster.sample Roster.lean 10

Avec suffisamment d’objets distincts sur une liste, nous pouvons faire correspondre chacun d’un nombre donné d’étiquettes à un objet différent.

Roster.expand Roster.lean 25

Si nous pouvons faire correspondre chaque personne dans A avec une personne différente dans B, alors B a de la place pour au moins autant de personnes que A.

Roster.capacity\_of Roster.lean 29

Si tout le monde s’inscrit dans un nombre limité de sièges séparés, il y a un nombre exact. Nous pouvons énumérer autant de personnes et pas plus.

Roster.finite\_score Roster.lean 41

Pour toute population finie, il existe une façon de marquer qui ignore les noms et les récompenses d’aider une personne de plus tout en gardant tous les bénéficiaires précédents.

Roster.test\_case Roster.lean 81

Donnez à trois personnes les mêmes options pour échanger un bon. Deux façons d’évaluer un bénéficiaire supplémentaire peuvent encore être en désaccord sur l’abandon du bon.

## 59

**Le timing d’un message et la durée de vie de son expéditeur**

Deux essais ont des données antérieures identiques et des réponses ultérieures différentes. Au poste d’inévitabilité, la personne doit parler en personne tant qu’elle est en vie.

History.view\_iff History.lean 54

Deux enregistrements s’accordent jusqu’à un moment où ils correspondent à chaque instant à ou avant ce moment.

History.causal History.lean 62

Si les entrées jusqu’à chaque fois déterminent les résultats jusqu’à ce moment-là, l’historique de l’ensemble des entrées détermine l’ensemble des résultats.

History.lost\_signal History.lean 68

Dans un poste réservé à une personne vivante qui parle en personne, aucun message ne sort au moment où cette personne est morte.

History.silent History.lean 74

Supposons que les enregistrements antérieurs soient d’accord, que la personne reste morte pendant l’intervalle ultérieur et que personne ne puisse envoyer un message à sa place. Les dossiers du poste sont toujours d’accord dans les deux procès.

History.living\_window History.lean 85

Si les réponses antérieures sont concordantes mais que les nouvelles réponses diffèrent, et que la différence doit passer par un poste où seule une personne vivante peut parler en personne, cette personne était vivante pendant au moins un moment entre les deux.

History.actual\_again History.lean 94

Lier une mort confirmée à un moment ultérieur où la même personne est en vie. Cela donne la séquence de la vie après la mort.

History.same\_bearer History.lean 101

Dans les conditions du réseau complet, supposons que la même personne inévitable soit vraiment morte. Une nouvelle réponse qui remplit les conditions d’un discours personnel implique que la personne était de nouveau vivante dans l’intervalle donné.

History.next\_slot History.lean 110

Si l’intervalle de temps se réduit à l’intervalle suivant, l’activité en question a lieu dans cet intervalle.

History.fresh\_origin History.lean 117

Dans un réseau où les points en aval ne peuvent pas changer sans cause ou voir l’avenir, une différence dans les nouvelles réponses doit refléter une nouvelle différence à la source.

## 60

**Test des réponses préenregistrées et en direct**

Un terminal se connecte à un seul relais. Changer le câblage peut laisser la sortie inchangée, donc les enregistrements seuls peuvent nous amener à identifier la mauvaise personne comme inévitable.

Relay.src Relay.lean 34

Avec le câblage dans l’expérience de relais, chaque point mène à la même source qui ne dépend d’aucun autre point.

Relay.graph Relay.lean 43

Ce câblage répond aux trois conditions. En traçant les extrémités en arrière, les branches peuvent se rejoindre et tout le diagramme est connecté.

Relay.gate Relay.lean 52

Le messager connecté au terminal se trouve sur chaque route complète.

Relay.short Relay.lean 63

Pour chaque terminal, nous pouvons donner un itinéraire complet avec seulement trois points, le terminal, la personne connectée à celui-ci et la source.

Relay.unique\_gate Relay.lean 69

Suivez le chemin le plus court. Aucun messager autre que celui connecté au terminal ne peut être sur chaque route.

Relay.first Relay.lean 77

Ce messager est le messager le plus proche de la source.

Relay.signal Relay.lean 91

Envoyer un signal à l’heure choisie et l’enregistrement du signal distingue les deux valeurs d’entrée.

Relay.echo Relay.lean 96

Si la réception ne peut pas précéder l’envoi et que deux journaux d’envoi sont d’accord jusqu’à une heure donnée, la livraison retardée ne peut pas créer une différence plus précoce.

Relay.causalPast Relay.lean 106

Lorsqu’un message est envoyé à ou avant la réception, cette expérience de relais n’utilise aucune entrée avant qu’elle n’existe.

Relay.laws Relay.lean 117

Si l’envoi précède la réception ou s’ils se produisent simultanément, l’expérience de relais répond à toutes les conditions de réseau énumérées ici.

## 61

**Comment le décalage horaire affecte- t- il notre jugement ?**

Utilisez l’intervalle 0 pour la vie avant la mort et l’intervalle 1 pour la mort. Comparer les explications d’un message reçu uniquement dans l’intervalle 2.

Relay.original Relay.lean 128

La source dans l’expérience est présente dans chaque cas et son enregistrement distingue tous les cas.

Relay.channel Relay.lean 131

Le poste inévitable occupe un point différent de la source et transmet suffisamment d’informations pour distinguer chaque cas.

Relay.chosen\_iff Relay.lean 135

Une personne est le premier intermédiaire inévitable que nous recherchons si et seulement si la connexion passe réellement par cette personne.

Relay.timing Relay.lean 141

Dans cette expérience, une nouvelle réponse doit être envoyée après la date limite initiale et reçue avant la nouvelle date limite. Ces conditions suffisent également.

Relay.involved Relay.lean 170

Chaque poste humain donne sa sortie en même temps. Exiger que seuls les vivants parlent équivaut donc à exiger que tous ces gens soient vivants lorsqu’ils envoient.

Cases.died Cases.lean 26

Dans les deux calendriers, la personne que nous avons choisie était vivante plus tôt et morte le premier jour.

Cases.recovered Cases.lean 30

Sur ces calendriers, le changement pour un retour à la vie plus tard détermine exactement si la personne choisie vit à nouveau.

Cases.still Cases.lean 39

Sur le calendrier sans retour à la vie, cette personne reste morte depuis le premier jour.

Cases.old Cases.lean 57

Un enregistrement fait à l’avance permet à la personne de revivre plus tard ou de rester morte pour toujours. Les deux cas correspondent à l’expérience.

Cases.newTrial Cases.lean 62

L’alternative dans laquelle la personne vit à nouveau et donne une nouvelle réponse à l’époque répond également à toutes les conditions.

Cases.late\_but\_old Cases.lean 67

L’absence de retard dans la remise de l’enregistrement antérieur en fait une nouvelle réponse au sens d’enregistrements antérieurs identiques suivis de réponses différentes.

## 62

**Comment fonctionne un script choisi à l’avance ?**

Envoyez un numéro au début. Un système automatique l’utilise pour sélectionner une réponse. Cette construction permet n’importe quelle table de recherche et laisse sa faisabilité dans le monde réel ouverte.

Archive.coding Archive.lean 38

Mettez un marqueur de format commun sur chaque dossier public et nous pouvons toujours dire quel contenu original était le même.

Archive.key\_read Archive.lean 42

Donnez à chaque essai un numéro propre. Le lire une fois distingue les épreuves.

Archive.read Archive.lean 47

Si les documents publics étaient distincts au départ, l’application du même format de publication les maintient distincts.

Archive.key\_iff Archive.lean 51

Dans cette construction, deux essais différents peuvent avoir des antécédents identiques à la source ou au poste clé seulement avant l’envoi du numéro.

Archive.causal\_iff Archive.lean 67

Nous pouvons publier tous les dossiers à temps sans utiliser d’informations futures à l’avance, exactement quand différents essais ont des résultats identiques avant l’arrivée du nombre.

Archive.laws Archive.lean 89

Lorsque les essais ont des enregistrements distincts et qu’aucun ne diffère avant l’arrivée du nombre, notre système répond à toutes les exigences du réseau.

Archive.role Archive.lean 99

Le système préarrangé a toujours une source commune valable et un poste incontournable qui transmet toutes les informations distinctives.

Archive.active Archive.lean 105

Tant que tout le monde est en vie au moment de la remise du numéro, la publication automatique ultérieure respecte la règle selon laquelle les personnes ne parlent en personne que lorsqu’elles sont en vie.

Archive.fresh\_iff Archive.lean 112

Avec l’ordre chronologique correct, une nouvelle différence apparaît exactement au moment où le numéro sort après la date limite d’origine et les dossiers publics diffèrent par la nouvelle date limite.

## 63

**De combien de temps avons-nous besoin d’un registre public ?**

Sans une limite indépendante sur le moment où le script a été choisi, nous pouvons garder chaque message public exactement le même et toujours donner des résultats opposés pour la vie.

Archive.recordable Archive.lean 147

Supposons que chaque procès ait un dossier public distinct. Si nous attribuons des numéros au début, nous pouvons livrer ces dossiers exacts si ou non la personne revient plus tard à la vie.

Archive.no\_public\_test Archive.lean 155

Laissez le scénario être choisi à l’avance et même un dossier public de n’importe quelle longueur peut s’adapter à deux calendriers de vie opposés. Les deux passent les contrôles du réseau.

Archive.compatible\_live Archive.lean 163

Certains enregistrements qui ne divergent que plus tard peuvent aussi provenir d’une personne revenue à la vie et répondre sur place. Ceux-ci remplissent les conditions d’une réponse véritablement nouvelle.

Archive.remove\_duplicates Archive.lean 171

Traiter les enregistrements publics identiques comme une seule sortie. Chaque procès original peut toujours récupérer son dossier complet.

Archive.nobody Archive.lean 184

Dans une histoire de deux personnes, l’une meurt et reste morte tandis que l’autre reste en vie. Personne ne revit après la mort.

Archive.stronger\_target Archive.lean 194

Si l’on en croit les dispositions prises à l’avance, même un enregistrement suivant un itinéraire personnel précis ne peut garantir aucune affirmation plus forte qui exige que quelqu’un vive de nouveau après la mort.

Archive.existence\_only Archive.lean 202

Si une revendication exige qu’au moins une personne vive à nouveau après la mort, la simple existence de quelque chose ne peut pas l’établir dans tous les domaines non vides et tous les calendriers de la vie.

Archive.both\_signs Archive.lean 209

Dans le même domaine non vide, nous pouvons faire en sorte que quelqu’un vive à nouveau après la mort ou que personne ne le fasse.

Archive.all\_logs Archive.lean 217

Si nous permettons le choix préalable d’un script et des tables de recherche illimitées, chaque ensemble de dossiers publics permet des résultats opposés pour la vie. Cela inclut les enregistrements répétés.

## 64

**Que peut exclure le même message ?**

La fixation du dossier public diffère de la fixation des dossiers complets à chaque point. Même ce dernier peut laisser la vie ultérieure instable.

Cases.fresh Cases.lean 70

L’exemple d’une réponse sur place répond à l’exigence d’enregistrements antérieurs identiques et de nouvelles réponses différentes le deuxième jour.

Cases.same\_visible\_history Cases.lean 73

Un enregistrement antérieur et une réponse sur place peuvent utiliser le même câblage et donner des enregistrements identiques à chaque terminal public à tout moment.

Cases.output\_is\_sensitive Cases.lean 79

Même les réponses qui reflètent exactement deux entrées différentes peuvent avoir été enregistrées à l’avance.

Cases.both Cases.lean 86

Fixez les noms, les itinéraires et tous les messages dans le réseau. Nous avons encore un calendrier où la personne vit à nouveau et un autre où la personne ne le fait jamais.

Cases.even\_identified Cases.lean 94

Même si la même personne remplit les rôles de source et de messager, l’enregistrement précédent permet toujours les deux résultats pour la vie.

Cases.strong\_independence Cases.lean 100

Toutes ces conditions structurelles ainsi qu’une mort confirmée ne garantissent ni un retour ultérieur à la vie ni une absence continue de vie.

Cases.stronger Cases.lean 108

Si une affirmation plus forte exige que la personne choisie vive à nouveau après la mort, les conditions partagées par ces expériences ne peuvent pas non plus garantir cette affirmation plus forte.

Cases.from\_existence Cases.lean 113

Dans ce modèle, le simple fait d’un domaine non vide ne peut certainement pas établir des affirmations que même les conditions expérimentales les plus fortes ne parviennent pas à établir.

Cases.next\_life Cases.lean 120

Supposons que seule cette personne puisse parler en personne à la poste, que la personne soit morte le premier jour et qu’une véritable nouvelle réponse apparaisse le deuxième jour. La personne est vivante le deuxième jour.

## 65

**Quel jour la personne est-elle la première à revivre ?**

Tester une réponse automatisée, une personne remplissant deux rôles et les mêmes enregistrements sous différents câbles séparément. La date a encore besoin de preuves pour les deux limites.

Cases.realized Cases.lean 128

Nous pouvons écrire un exemple mathématique concret de l’argument conditionnel ci-dessus. Ses prémisses s’emboîtent.

Cases.machine Cases.lean 131

Laisser une machine répondre après la mort de la personne et même une réponse vraiment nouvelle plus tard ne donne aucune garantie que la personne était de nouveau vivante.

Cases.no\_identification Cases.lean 139

Gardez l’expérience complète, la mort et la nouvelle réponse ultérieure. Une personne peut remplir à la fois la source et le poste, ou deux personnes peuvent les remplir séparément.

Cases. same\_records\_different\_gate Cases.lean 148

Gardez les messages à chaque point et ne changez que le câblage. Une personne différente peut devenir celle à travers laquelle chaque route doit passer.

Calendar.unique\_time Calendar.lean 19

Après une mort, deux dates différentes ne peuvent pas être le premier jour de la résurrection.

Calendar.interval Calendar.lean 22

Pour établir un premier retour à un jour donné, écarter la vie dans la période intermédiaire et confirmer la vie à ce jour. Ensemble, ceux-ci suffisent également.

Calendar.third\_iff Calendar.lean 34

Comptez le jour de la mort comme premier jour. Un premier retour le troisième jour signifie exactement que la personne est toujours morte le deuxième jour et vivante le troisième jour.

Calendar.date Calendar.lean 48

Si la personne est morte chaque jour précédent dans l’intervalle et qu’une nouvelle réponse exigeant la vérification de cette personne à la date limite, nous pouvons identifier le premier jour de retour à la vie.

Calendar.inclusive Calendar.lean 56

Combinez la mort, l’absence continue de vie le deuxième jour, une nouvelle réponse le troisième jour et la règle exigeant une réponse personnelle dans un seul réseau. On obtient un premier retour le troisième jour et un temps de vie après la mort.

## 66

**Comment précisément une réponse fraîche épingle-t-elle le jour ?**

Gardez les réponses fixes et ne changez que le calendrier de la vie. Trouvez les entrées qui doivent indiquer "vivant" et celles qui peuvent rester vierges.

Calendar.dies Calendar.lean 73

Quelle que soit la date de retour après le premier jour que nous choisissons pour ce calendrier, le premier jour correspond à la définition d’être mort.

Calendar.when Calendar.lean 76

Sur un calendrier où la vie reprend et continue à partir d’un jour donné, c’est vraiment le premier jour de retour à la vie.

Calendar.test\_at Calendar.lean 84

Si la personne retourne au moment de l’envoi et envoie au moment de la réception, la mort, le discours personnel et la transmission peuvent tous remplir les conditions de ce type d’expérience.

Calendar.any\_time Calendar.lean 91

Gardez la nouvelle réponse et toutes les données d’envoi fixes. Le premier retour à la vie peut se produire n’importe quel jour après le premier jour jusqu’au jour de la réponse.

Calendar.fixed\_data Calendar.lean 98

La même réponse le troisième jour correspond à la fois à une déclaration le deuxième jour et à une première déclaration le troisième jour.

Calendar.actual\_third Calendar.lean 106

Un exemple concret est la mort le premier jour, l’absence de vie le deuxième jour, une nouvelle réponse le troisième jour et un premier retour ce jour-là. Ces conditions peuvent tenir ensemble.

Coverage.sound Coverage.lean 26

"Une personne ne peut parler que lorsqu’elle est vivante" exige précisément que chaque moment de parole personnelle soit compté parmi les moments de la vie.

Coverage.range Coverage.lean 31

Étant donné les temps connus pour être en vie et l’étendue de la vie possible, les calendriers autorisés se situent exactement entre ces limites et incluent chaque jour de la parole personnelle.

Coverage.extremes Coverage.lean 38

Chaque fois que les conditions ont une solution, le plus petit et le plus grand ensemble possible de jours vivants donnent des calendriers valides.

Coverage.complete Coverage.lean 47

Quel que soit le nombre de dates que nous nommons, pour vérifier si les états requis respectent tous les calendriers autorisés, il suffit de vérifier les deux calendriers extrêmes.

## 67

**Jusqu’où peut-on étendre le registre de l’activité ?**

Comparez demander chaque intervalle à demander beaucoup de fois ou même infiniment de fois.

Coverage.forced Coverage.lean 57

En l’absence d’autres lois sur la vie, un jour est garanti d’être un jour de vie exactement lorsque le dossier existant ou la parole personnelle confirmée l’exige.

Coverage.excluded Coverage.lean 61

Quand les contraintes s’accordent, la personne doit être morte un jour donné exactement quand la durée de vie autorisée l’exclut.

Coverage.after\_iff Coverage.lean 65

Pour garantir la vie au moins une fois après un jour donné, un enregistrement ou un discours personnel doit forcer au moins un jour ultérieur à être un jour de vie.

Coverage.finite\_limit Coverage.lean 74

Si les garanties indépendantes et les messages personnels s’arrêtent à une date finie, on peut toujours ajouter un jour ultérieur sans vie. La vie continue pour toujours reste non prouvée.

Sequence.earlier Sequence.lean 15

Lorsque les dossiers antérieurs de deux procès s’accordent dans leur intégralité, nous pouvons déplacer la limite plus tôt et la différence ultérieure dans les réponses reste.

Sequence.forever Sequence.lean 21

La mort, l’absence continue de vie le lendemain, un rôle personnel requis et des réponses véritablement nouvelles chaque jour à partir du troisième jour suffisent à établir la continuité de la vie jour après jour à partir du troisième.

Sequence.past Sequence.lean 46

Un système qui n’envoie qu’un seul signal à un moment donné dans chaque essai peut fonctionner entièrement sur des informations déjà disponibles à chaque moment.

Sequence.laws Sequence.lean 53

Si tous les essais ont des temps de signal distincts, cette disposition de signal unique répond aux conditions du réseau.

Sequence.base Sequence.lean 67

Même avec un signal par essai, nous pouvons avoir une source commune et un poste inévitable qui transmet toutes les informations.

## 68

**Un flot continu de réponses et une vie continue**

Le fait de tester chaque jour à partir du troisième jour donne la garantie la plus solide quant au temps. Pour identifier la personne, il nous faut encore deux dossiers de permission qui se chevauchent.

Sequence.voice Sequence.lean 74

Ces essais répondent à la règle du discours personnel si et seulement si chaque orateur est vivant à chaque moment où cette personne pourrait parler.

Sequence.ask Sequence.lean 84

Comparer un essai avec un signal antérieur à un autre avec un signal ultérieur. Nous pouvons détecter une nouvelle différence quand le signal précédent s’éteint.

Sequence.repeated Sequence.lean 100

Organisez les essais de manière à ce qu’un signal soit possible chaque jour à partir du troisième jour. Nous pouvons alors tester de nouvelles réponses jour après jour.

Sequence.achieved Sequence.lean 106

Nous donnons un exemple concret qui répond à toutes les conditions du réseau avec la mort le premier jour, aucune vie le deuxième jour et un test de nouvelles réponses chaque jour à partir du troisième jour.

Sequence.intermittence Sequence.lean 120

Même une infinité de nouvelles réponses valables le troisième, le cinquième, le septième et ainsi de suite laissent la place à une journée sans vie entre les deux.

Identification.utterance Identification.lean 20

Lorsque les essais diffèrent d’un seul intervalle et que des enregistrements antérieurs identiques cèdent la place à de nouvelles réponses différentes, le courrier inévitable envoie en fait quelque chose dans cet intervalle dans au moins un essai.

Identification. earlier\_source Identification.lean 38

Dans ce réseau déterministe, vérifier que les enregistrements antérieurs s’accordent sur l’ensemble du réseau équivaut à vérifier uniquement les enregistrements précédents à la source commune.

Identification.listed Identification.lean 46

Si seules les personnes inscrites sur la liste peuvent envoyer des messages, la personne au poste incontournable dans l’intervalle de la nouvelle réponse doit figurer sur la liste.

Identification.identify Identification.lean 54

Deux intervalles donnent de nouvelles réponses. Si la même personne occupe le même poste tout le temps et qu’un seul candidat figure sur les deux listes de personnes éligibles, nous pouvons identifier cette personne.

## 69

**Comment deux tests peuvent identifier B ?**

Après l’argument général pour l’identification d’une personne, vérifier trois candidats fixes un par un. Une liste nous indique qui est éligible. Nous devons encore déterminer qui a agi.

Identification.named\_date Identification.lean 63

Utilisez le réseau et les deux réponses pour identifier le poste commun et la personne qui le tient. Ajoutez la mort confirmée, aucune vie le deuxième jour et la règle de la parole personnelle pour établir un premier retour le troisième jour.

Identification. named\_series Identification.lean 81

Exiger également un test de nouvelles réponses à chaque intervalle à partir du troisième jour. Puis la vie continue pour la même personne identifiée par les deux listes.

Lists.overlap Lists.lean 38

Seul B peut figurer sur les listes des personnes éligibles dans les deux intervalles.

Lists.not\_single Lists.lean 41

Chaque liste comporte deux personnes éligibles. Aucune des deux listes ne permet d’identifier un candidat unique.

Lists.past Lists.lean 46

L’expérience de trois personnes n’utilise jamais d’informations qui arrivent seulement plus tard.

Lists.laws Lists.lean 56

Ce schéma de câblage pour trois personnes répond à toutes les conditions de transmission.

Lists.pin Lists.lean 69

Dans ce dispositif, chaque fois qu’un poste humain envoie un signal, le câblage identifie le poste B et l’heure assignée à cet essai.

Lists.access Lists.lean 79

Chaque sortie personnelle de l’appareil satisfait aux exigences d’éligibilité au moment où elle se produit.

Lists.personal Lists.lean 84

Avec B en charge, chaque sortie humaine de l’appareil se produit pendant que la personne responsable est en vie.

Lists.before Lists.lean 89

Dans l’exemple B était vivant plus tôt, mort le premier jour et toujours mort le deuxième jour.

## 70

**Prendre des tours comme un contre-exemple à la définition antérieure du temps**

Vérifiez d’abord l’exemple des trois personnes, puis comparez le calendrier de la vie avec le livre précédent. La comparaison implique les interprétations précédentes séparément.

Lists.repeated Lists.lean 92

Dans chaque intervalle depuis le troisième jour, nous pouvons trouver deux procès avec des histoires identiques jusqu’à ce point et des réponses différentes par la suite.

Lists.realized Lists.lean 110

Dans l’exemple que nous avons construit, nous trouvons un premier poste unique inévitable et identifions B comme son détenteur. Nous établissons que B revient à la vie le troisième jour et reste en vie le quatrième jour.

Lists.continued Lists.lean 116

La même expérience à trois personnes remplit également les conditions requises pour poursuivre l’essai chaque jour. Cela établit la continuité de la vie à partir du troisième jour.

Lists.relay Lists.lean 124

Que A et C se relaient. Une personne vivante et autorisée envoie toujours chaque message, tandis que B peut rester mort tout au long.

Comparison.exact17 Comparison.lean 28

Selon la lecture adoptée dans le livre précédent, le point 17 équivaut à un premier retour à la vie selon la nature humaine le troisième jour.

Comparison.transport17 Comparison.lean 36

Une fois que nous avons fait correspondre la personne et le jour du décès explicitement, le point 17 dans le livre précédent et le premier retour le troisième jour dans le nouveau calendrier s’impliquent mutuellement.

Comparison.pattern17 Comparison.lean 41

Le livre précédent exige déjà la vie pour continuer. Une fois que l’article 17 tient, cela règle l’état de chaque jour après la mort.

Comparison.projection Comparison.lean 56

Il suffit de comparer le calendrier de la vie au jour de la mort. Tout calendrier qui correspond au point 17 peut également correspondre à un exemple du livre précédent où tous les 31 points sont retenus. Ce résultat ne concerne que cette colonne.

Comparison.instantiates Comparison.lean 68

L’exemple avec la vie continue à partir du troisième jour correspond à la colonne de temps d’un modèle dans le livre précédent qui répond à tous les 31 éléments.

## 71

**Comparaison avec le poste 17 du volume précédent**

Vérifiez seulement le calendrier de la vie à partir du jour de la mort. Nous devons encore fournir les autres conditions du livre précédent séparément.

Comparison.never Comparison.lean 73

Le calendrier sans retour à la vie ne peut pas correspondre à l’article 17 du livre précédent.

Comparison.old\_independent Comparison.lean 77

Le même message enregistré et la même personne peuvent entrer dans deux calendriers. L’une correspond à la colonne de temps de l’exemple complet précédent. L’autre échoue même au point 17.

Comparison. fresh\_independent Comparison.lean 87

Même lorsqu’une nouvelle réponse et un véritable retour à la vie après la mort sont établies, la première date peut varier. Un calendrier remplit les conditions de temps antérieures et un autre les manque.

Comparison.alternative Comparison.lean 102

Une fois la personne et l’heure identifiées, confirmez l’absence de vie le jour 2 et une nouvelle réponse personnelle le jour 3. Le point 17 est le suivant dans la lecture précédente.

Comparison.nonvacuous Comparison.lean 111

Un ensemble de données valides répond vraiment à ces exigences supplémentaires ensemble. La conclusion est valable sans aucune contradiction entre les conditions.

Comparison.complete\_time Comparison.lean 121

Avec de nouvelles réponses chaque jour et les autres exigences en place, le calendrier peut s’adapter à un modèle antérieur complet. L’exemple précédent fournit toujours les autres colonnes.

Comparison.gaps\_matter Comparison.lean 132

Même avec un premier retour au troisième jour, le calendrier avec des lacunes entre les jours de réponses alternes ne répond pas à l’exigence antérieure de continuité. Il ne peut pas correspondre à la lecture complète du point 17.

Comparison.read\_day Comparison.lean 143

Choisissez n’importe quelle date de début et personne. Avec une véritable correspondance entre les calendriers, nous pouvons vérifier la revendication sur le premier retour à travers eux.

## 72

**Retour à l’hypothèse que quelque chose existe**

Dans n’importe quel domaine non vide, nous pouvons remplir deux calendriers opposés de la vie si les autres conditions mathématiques laissent le calendrier libre.

Comparison.named\_route Comparison.lean 150

Nous laissons ouvert quel rôle est décisif. Du réseau, des deux listes de qualifications et de la nouvelle réponse, nous déduisons qui prend en charge la tâche et que la première récupération se produit le troisième jour. Identifier cette personne avec la personne du tome précédent prend un argument à part.

Comparison.three\_people Comparison.lean 161

L’exemple avec trois personnes donne un calendrier conforme à l’article 17 du volume précédent. Les dates s’alignent. Nous devons encore établir que la personne dans l’expérience est le Jésus historique.

Comparison.no\_name\_rescues Comparison.lean 171

Dans un exemple où personne ne vit de nouveau après la mort, même en choisissant librement des noms et des dates par la suite ne peut pas nous donner une correspondance pour le point 17.

Comparison.necessary\_part Comparison.lean 186

Si le calendrier de la mort et de la vie d’une personne correspond à un modèle complet du volume précédent, il correspond également à l’élément 17 de ce modèle.

Comparison.arbitrary\_name Comparison.lean 197

Choisissez n’importe quel candidat. On peut faire coïncider deux calendriers jusqu’au deuxième jour. Après cela, l’une correspond à la colonne de temps de l’exemple précédent complet et l’autre échoue au point 17 pour tout le monde.

Comparison.free\_background Comparison.lean 216

Tout arrière-plan supplémentaire avec un exemple non vide qui laisse le calendrier de la vie libre permet toujours ces deux compléments opposés.

Comparison. from\_bare\_existence Comparison.lean 224

Un domaine non vide à lui seul ne garantit pas que quelqu’un meurt et revient comme l’exige le point 17 ni n’exclut un calendrier qui correspond à l’exemple précédent complet.

Pages · [1–40](book-2-1.md#1) · [41–72](book-2-2.md#41)

[La structure interne de l’existence](book-3-1.md#1)

[Guide de lecture](README.md) · [Lire ensemble (5)](lessons.md) · [Les passages de la Bible (66)](scripture.md) · [Questions bibliques (265)](questions.md) · [Prémisses (144)](premises.md) · [Conclusions (49)](claims.md)
