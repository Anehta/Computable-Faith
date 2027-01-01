# Credo · 3 · La structure interne de l’existence · 81–92

[Guide de lecture](README.md) · [Lire ensemble (5)](lessons.md) · [Les passages de la Bible (66)](scripture.md) · [Questions bibliques (265)](questions.md) · [Prémisses (144)](premises.md) · [Conclusions (49)](claims.md)

Français · [English](../en/book-3-3.md) · [简体中文](../zh-Hans/book-3-3.md) · [Indice des langues](../../LANGUAGES.md)

> Cette traduction est en partie automatique et peut contenir des erreurs. Avant d’enseigner ou de partager ce texte, comparez-le à l’original. La mention EN signale les passages en anglais.

Cette édition conserve la pagination d’origine. Consultez l’original pour les schémas, les formules et les expériences.

Pages · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[81](#81) · [82](#82) · [83](#83) · [84](#84) · [85](#85) · [86](#86) · [87](#87) · [88](#88) · [89](#89) · [90](#90) · [91](#91) · [92](#92)

## 81

**Écarter les échantillons impossibles**

Des prémisses suffisamment solides peuvent être impossibles à atteindre. Nous vérifions également qu’au moins une machine peut produire ces lectures.

Evidence.sample\_of\_pattern Evidence.lean 11

Prenez n’importe quel calendrier complet qui reste oui pour toujours après la récupération. Chaque partie finie dès le départ répond aux exigences d’observation correspondantes.

Evidence.possible Evidence.lean 14

Pour k et m positifs, la plus petite limite permettant l’échantillonnage est k plus la plus petite de m et 2.

Evidence.useful Evidence.lean 28

Pour que l’échantillon soit possible et pour garantir une récupération permanente, la limite doit être d’au moins k plus 2 et strictement inférieure à k plus m.

Evidence.least\_days Evidence.lean 33

Supposons que la limite supérieure connue n est au moins k plus 2. La plus courte série de réponses affirmatives qui donne une garantie est exactement n moins k plus 1 jours.

Evidence.every\_cut Evidence.lean 48

Quel que soit le nombre de réponses affirmatives consécutives que nous voyons, tant que k plus m états sont autorisés, nous avons toujours un contre-exemple à la garantie.

Evidence.four Evidence.lean 53

Avec quatre états, les séries de oui de deux et de trois jours sont possibles. Seule la plus longue garantit la permanence.

## 82

**Une horloge entière que nous pouvons faire fonctionner en arrière**

L’horloge en ajoute une à chaque pas. Fixez le zéro et préservez à la fois l’étape et le point de départ. Seule la fonction d’identité reste. On peut encore changer le test pour lire l’horloge.

Shift.reversible Shift.lean 16

Ajouter un à chaque étape sur la droite entière ne fusionne jamais les états et chaque position a un prédécesseur.

Shift.forwards Shift.lean 19

Commencez à zéro sur la droite des nombres entiers et ajoutez un chaque jour. Le nombre de jours correspond alors à l’entier atteint.

Shift.unbounded Shift.lean 26

L’horloge entière visite un nouvel état pour toujours. Aucune limite finie ne couvre ses états réalisables.

Shift.commutant Shift.lean 32

Chaque fonction de l’horloge entière à elle-même qui conserve son pas déplace la ligne entière d’une distance fixe.

Shift.rigid Shift.lean 55

Si nous gardons aussi zéro fixe, même le déplacement doit être zéro. Chaque point reste où il est.

Shift.without\_origin Shift.lean 60

Sans point de départ désigné, une propriété inchangée sous chaque renommage qui préserve des étapes donne la même réponse à deux points.

Shift.template Shift.lean 70

Une horloge entière et un test fixe peuvent produire une interruption de n’importe quelle longueur suivie d’un oui permanent.

Shift.alternative Shift.lean 77

Un autre test est d’accord tout au long du passé infini jusqu’au dernier jour d’interruption et ne dit plus jamais oui.

Shift.any\_horizon Shift.lean 91

Choisissez un dernier jour d’observation. On peut toujours passer à un test qui s’accorde tout au long de la journée et disparaît immédiatement après.

Shift.unforced Shift.lean 103

Fixez l’horloge entière et le point de départ. Le simple fait de changer le test peut produire n’importe quel calendrier à partir de zéro.

## 83

**Informations cachées au départ**

Utiliser la même étape réversible et le même essai fixe. Cette fois, l’état de départ contient un commutateur que les lectures précédentes n’ont pas encore révélé.

Hidden.orbit Hidden.lean 18

Dans un état qui comprend un commutateur, une étape ne change que l’heure. L’interrupteur reste en place.

Hidden.reversible Hidden.lean 20

Même avec l’interrupteur intégré dans l’état complet, nous pouvons toujours retracer chaque étape.

Hidden.state\_at Hidden.lean 25

Commencez avec l’interrupteur en position unique. Après un nombre quelconque de jours, nous atteignons la date correspondante avec le commutateur inchangé.

Hidden.twin Hidden.lean 33

Les deux réglages d’interrupteur s’accordent dans le passé jusqu’au dernier jour d’interruption. Après cela, l’un donne un oui permanent et l’autre ne donne plus jamais de oui.

Hidden.both\_gaps Hidden.lean 50

Les deux points de départ correspondent vraiment au "oui" initial et à l’interruption suivante. Les prémisses sont cohérentes.

Hidden.two\_outcomes Hidden.lean 54

Sous la même règle et le même test, un point de départ finit par dire oui pour toujours tandis que l’autre ne dit jamais un autre oui.

Hidden.same\_full\_state Hidden.lean 61

Si les états complets à deux reprises correspondent vraiment, les lectures après un nombre égal d’étapes supplémentaires correspondent également.

Hidden.externally\_distinct Hidden.lean 67

Aucune traduction ne peut préserver à la fois l’étape quotidienne et la lecture tout en prenant le premier point de départ pour le second.

## 84

**Une limite inférieure sur les deux chemins combinés**

Un calendrier récupère définitivement à l’heure. Un autre est d’accord à travers la coupure, mais plus tard ne correspond pas. Comptez tous les états différents visités par les deux chemins ensemble.

Diverge.mismatch Diverge.lean 16

Si deux enregistrements sur une machine commencent de la même manière, une fente sombre antérieure ne peut pas partager son état avec une fente observée plus tard sur l’autre chemin. Pour le créneau initial, vérifiez aussi la prochaine lecture.

Diverge.bad\_segment Diverge.lean 34

Sur le chemin qui va échouer plus tard, chaque état de zéro jusqu’à mais à l’exclusion du dernier oui connu doit être distinct.

Diverge.aligned Diverge.lean 41

Si les chemins se rencontrent à des moments correspondants ou si le chemin défaillant rejoint le tronçon permanent de l’autre chemin trop tôt, ils ne peuvent pas diverger comme requis.

Diverge.apart Diverge.lean 53

Aucun des premiers k plus 2 états sur le chemin de la récupération permanente ne peut être partagé avec les premiers k plus m états sur l’autre chemin.

Diverge.cost Diverge.lean 63

Ajoutez les deux ensembles d’états disjoints. Une machine doit avoir de la place pour au moins deux fois k plus m plus 2 états.

## 85

**Une même machine peut-elle accueillir deux futurs ?**

La même ligne avec un point final, deux points de départ et un ensemble de lectures. Avoir vu au moins un signe de récupération compte ici.

Common.offset Common.lean 17

Que deux pointeurs suivent la même ligne droite. Le pointeur principal commence à la fente k plus m et s’arrête à la dernière fente.

Common.persistent Common.lean 27

À partir du point de départ principal, nous obtenons exactement k créneaux sombres suivis d’une lumière permanente.

Common.early Common.lean 36

À partir du point de départ arrière, les lectures peuvent correspondre au premier chemin à travers l’échantillon, à condition que nous ayons déjà observé une certaine récupération.

Common.extinguished Common.lean 45

Un créneau après la dernière observation, le pointeur de traînée donne de nouveau non.

Common.witness Common.lean 53

En vertu de la même règle et de la même interprétation, ces deux points de départ donnent vraiment le désaccord requis.

Common.budget Common.lean 62

Une ligne avec deux fois k plus m plus 2 états a de la place pour les deux chemins.

Common.sharp Common.lean 72

Une fois que nous avons observé la récupération, une machine partagée peut produire ce désaccord exactement quand il a au moins deux fois k plus m plus 2 états.

Common.against\_known Common.lean 78

Supposons que nous sachions qu’un point de départ donne une récupération permanente et que le nombre total d’États tombe en dessous du seuil de désaccord. Un autre point de départ correspondant à l’échantillon doit également correspondre à l’ensemble du calendrier.

Common.seven\_or\_eight Common.lean 85

Après deux jours de non suivis de deux jours observés de oui, sept États partagés ne peuvent pas accueillir les deux futurs. Huit peuvent.

## 86

**Aucun rétablissement observé jusqu’ici**

Traitez m égal à zéro séparément. La construction de la page précédente a besoin d’un m positif.

Before.disjoint Before.lean 9

Avant que nous ayons vu une récupération, les deux premiers emplacements de l’autre chemin ne peuvent pas non plus partager les premiers k plus 2 états nécessaires par le chemin permanent.

Before.cost Before.lean 32

Comptez les deux points de départ ensemble. Cette ambiguïté prend au moins k plus 4 états complets.

Before.on\_time Before.lean 62

Dans l’exemple supplémentaire, partir de zéro nous amène au point final à temps et nous laisse là.

Before.waits Before.lean 72

Le deuxième pointeur commence à l’emplacement k plus 2 et se déplace d’abord vers un emplacement d’attente spécial.

Before.range Before.lean 77

Si jamais libéré, le deuxième pointeur reste dans la fente d’attente à partir de la première étape.

Before.later Before.lean 87

Si libéré, le deuxième pointeur rejoint le chemin d’origine au point final une étape en retard.

Before.different Before.lean 98

Les deux paramètres de libération donnent au deuxième pointeur soit pas plus de réponses oui ou un retour un jour plus tard que prévu.

Before.witness Before.lean 110

Les deux exemples de désaccord, un jour de retard et pas de retour du tout, utilisent juste k plus 4 états.

Before.zero\_boundary Before.lean 139

Avant de voir toute récupération, la limite inférieure exacte pour un modèle avec désaccord est k plus 4.

Before.all\_lengths Before.lean 147

Avant le premier nouveau oui, la limite inférieure est k plus 4. Après que nous voyons un nouveau oui, il devient deux fois k plus m plus 2.

## 87

**Chaque lecture à partir de maintenant**

Une machine a un point de départ, une étape et un test pour la lire. Deux états peuvent être distingués s’ils donnent des valeurs différentes à une date future.

Observer.suffix Observer.lean 27

Commencer à enregistrer à nouveau à l’état atteint après n étapes. Nous lisons la partie de l’enregistrement original à partir de l’emplacement n.

Observer.shift Observer.lean 32

Faites un pas à partir d’un état donné et commencez à lire. Cela supprime exactement la première entrée de l’enregistrement original.

Observer.preserves Observer.lean 38

Une traduction qui préserve les étapes et les lectures préserve également toutes les lectures futures de chaque état.

Observer.agreement Observer.lean 44

Correspondez également aux points de départ et tous les calendriers avant et après la traduction seront d’accord.

Observer.route Observer.lean 48

Une traduction préservant le début et le pas correspond aux états complets que les deux parties visitent chaque jour.

Observer.one\_route Observer.lean 52

Si chaque état est accessible dès le début, au plus une traduction peut préserver le point de départ, l’étape et les lectures.

Observer.into\_reduced Observer.lean 58

Supposons que tous les états des deux côtés sont accessibles et que l’avenir distingue les états du côté récepteur. Des récits identiques donnent une traduction unique couvrant tout ce système.

## 88

**Comment pouvons- nous éliminer les différences qui ne sont pas visibles ?**

Remplacez chaque état par l’intégralité de l’enregistrement futur à partir de là. Les enregistrements distincts donnent le nombre minimum d’états distincts dont nous avons besoin, bien que certains états internes puissent rester cachés.

Minimal.reconstruction Minimal.lean 10

Deux machines dont tous les états redondants ont été supprimés donnent exactement le même enregistrement lorsqu’il y a une correspondance unique de leurs structures entières.

Minimal.path Minimal.lean 34

Prenez les parties restantes d’un calendrier comme des états. Après n étapes, nous avons la partie commençant à l’emplacement n.

Minimal.actual Minimal.lean 44

Une machine construite à partir des pièces restantes lit le calendrier original jour après jour.

Minimal.reduced Minimal.lean 50

Chacune de ces parties est accessible, et deux parties distinctes donnent des lectures différentes à un moment donné.

Minimal.compress Minimal.lean 62

Si chaque état de la machine d’origine est accessible, il existe un moyen unique de le cartographier sur la machine en ne conservant que des continuations distinctives.

Minimal.tails Minimal.lean 67

La machine réduite a au plus n états exactement lorsque deux des premières n plus 1 continuations sont d’accord.

Minimal.lower Minimal.lean 74

Chaque limite supérieure des états atteignables d’une machine produisant le même calendrier doit couvrir le nombre d’états de la machine réduite.

Minimal.exact\_memory Minimal.lean 79

Pouvons-nous produire le calendrier avec au plus n états ? Il nous suffit de vérifier si la machine standard construite à partir des continuations possibles reste dans cette limite.

Minimal.price Minimal.lean 86

Pour une récupération permanente après k créneaux sombres consécutifs avec k positif, la machine réduite a besoin exactement de k plus 2 états.

Minimal.invisible Minimal.lean 95

Le même calendrier peut provenir d’une série finie d’étapes ou d’une horloge entière qui visite de nouvelles positions pour toujours.

## 89

**Quel indice sur l’identité le calendrier peut- il nous donner ?**

La première position a déjà été identifiée de manière indépendante. En cherchant le second, distinguez le fait de tester un échantillon limité de savoir à l’avance que quelqu’un correspond à l’ensemble du calendrier.

Identify.source Identify.lean 14

Si la correspondance connue pour la première personne doit rester fixe, la source d’une deuxième position distincte doit être une personne qualifiée différente.

Identify.one\_match Identify.lean 19

Avec trois de chaque côté et le premier déjà identifié, l’ensemble du match est unique exactement quand un des deux autres se qualifie.

Identify.detect Identify.lean 48

Lorsque chaque chemin utilise moins d’états que le seuil d’observation, un candidat qui passe l’échantillon est équivalent à une correspondance unique correspondant au calendrier complet.

Identify.known\_source Identify.lean 56

Supposons que nous sachions déjà exactement qu’une personne correspond à tout le calendrier et que les deux ensemble ont trop peu d’états pour cacher un désaccord. Alors seule cette personne peut passer l’échantillon.

Identify.zero\_known Identify.lean 63

Si nous n’avons pas encore vu de récupération mais que nous savons toujours exactement qu’une personne correspond, un nombre combiné inférieur à k plus 4 états nous permet également d’identifier cette personne de l’échantillon.

Recognition.fits Recognition.lean 16

Donner aux deux candidats des points de départ dans le même système. Nous pouvons maintenant utiliser la limite combinée pour deux chemins dans l’exemple à trois personnes.

Recognition.distinguishes Recognition.lean 25

Dans une paire de chemins qui divergent, une personne correspond exactement à l’ensemble du calendrier, mais l’échantillon fini ne peut pas identifier cette personne de manière unique.

Recognition.sharp Recognition.lean 39

Si nous savons exactement qu’une personne correspond au dossier complet, l’état précis lié qui garantit l’identification par des observations finies dépend si nous avons déjà vu la première récupération.

Recognition.demo\_small Recognition.lean 58

Dans la démonstration, le chemin à partir du point de départ de n’importe quelle personne visite au plus quatre états complets.

Recognition.demo\_sample Recognition.lean 68

Seule une des deux autres personnes de la manifestation dit non les deux premiers jours et oui du troisième au cinquième jour.

Recognition. demo\_identifies Recognition.lean 75

Dans cet exemple, étant donné la première personne et une deuxième position distincte, l’échantillon fini détermine un tableau unique de correspondances valides.

## 90

**L’opération originale dans le volume précédent et l’article 8**

Les comparaisons ci-dessous importent les deux premiers livres séparément. Ici, nous comparons l’opération à valeur unique dans ce livre avec le système générateur précédent et nous demandons si l’opération seule peut régler trois noms.

Calibration.number Comparison.lean 14

Les deux livres expriment "exactement trois personnes" différemment. La vérification de chaque partie montre que les expressions sont équivalentes.

Calibration.generation Comparison.lean 23

Les conditions de réflexion et de génération dans le livre précédent sont suffisantes pour que son fonctionnement d’appariement réponde aux exigences de ce livre en matière d’échanges et de renommage arbitraire.

Calibration.all\_choices Comparison.lean 37

Prenez l’opération dans ce livre et choisissez deux personnes différentes comme point de départ et son équivalent. Nous pouvons compléter un système qui répond aux conditions de la génération précédente.

Calibration.forget\_origin Comparison.lean 50

Avec plus d’une personne, mettez de côté le point de départ et la réflexion précédents. Les conditions de l’opération restante sont exactement nos deux règles.

Calibration.built\_in Comparison.lean 60

L’interprétation antérieure inclut par définition les conditions de production. L’opération qu’il effectue répond automatiquement aux nouvelles règles.

Calibration.eight Comparison.lean 63

Le point 8 du livre précédent dit que le Père, Jésus et le Saint-Esprit sont distincts et représentent ensemble les trois personnes en question.

Calibration.named\_points Comparison.lean 67

Sous les rôles donnés au point 8, l’application de l’opération originale au Père et à Jésus donne la personne restante.

Calibration.every\_eighth Comparison.lean 76

Une fois que nous avons spécifié quelles deux personnes dans le nouveau modèle correspondent au Père et à Jésus, la troisième correspondance et toute la table sont uniques.

Calibration.no\_second Comparison.lean 82

Identifiez seulement le père et deux correspondances préservent encore l’opération entière. L’un fait correspondre une personne donnée à Jésus, l’autre non.

## 91

**Les lectures quotidiennes au point 17**

Il suffit de comparer la colonne enregistrant la vie humaine à partir du jour de la mort dans le modèle précédent. Son interprétation exige déjà que la vie continue après la guérison.

Calibration.Days.clock Comparison.lean 100

Comptez le jour de la mort comme premier jour. Ajoutez un oui initial à l’ancien enregistrement avec un oui à partir du troisième jour pour obtenir le nouveau modèle.

Calibration. Days.projection Comparison.lean 115

Dans la colonne cohérente à la fois avec l’article 17 du volume précédent et avec le modèle de tous les 31 articles, l’ajout du oui initial donne une série ininterrompue de réponses oui à partir précisément du troisième jour.

Calibration. Days.admissible Comparison.lean 121

Certains tests fixes peuvent faire correspondre une colonne de calendrier du modèle antérieur avec le jour zéro exactement lorsque l’état complet du jour deux ne se répète jamais.

Calibration.Days.same\_law Comparison.lean 128

Si les deux premiers jours de non sont possibles, la règle fixe ne peut pas forcer tous les essais autorisés à s’adapter au calendrier du point 17.

Calibration. Days.reversible\_needs\_infinity Comparison.lean 133

Si une étape ne fusionne jamais d’états et que nous obtenons le calendrier comprenant le jour zéro et l’élément 17, aucune limite supérieure finie ne peut couvrir les états.

Calibration. Days.hidden\_state Comparison.lean 139

Selon la même règle et le même test, deux réglages d’interrupteur donnent des enregistrements antérieurs identiques. L’un correspond au calendrier d’un modèle qui réunit les 31 éléments. L’autre manque même le calendrier du point 17.

Calibration.Days.enough Comparison.lean 148

Avec au plus quatre états, passer l’échantillon à travers le cinquième jour nous donne un modèle de tous les 31 éléments qui correspondent à cette colonne.

Calibration. Days.insufficient Comparison.lean 152

Le cadran à quatre positions avec la lumière allumée les troisième et quatrième jours ne peut pas s’adapter à l’ensemble du calendrier du point 17 précédent.

Calibration. Days.arbitrary\_length Comparison.lean 160

Sans limite sur les états, toute série finie de réponses oui observées permet deux continuations. L’un correspond à la colonne et l’autre ne correspond pas.

## 92

**Comparer ensemble l’identité et le calendrier**

Nous ne comparons toujours qu’une identité et une colonne de calendrier. Le modèle précédent répond à l’ensemble des 31 critères. D’autres données correspondant à ces deux caractéristiques nécessitent encore des motifs indépendants pour l’ensemble des 31.

Calibration.Joint.dated Comparison.lean 182

Pour un modèle antérieur particulier qui répond déjà au point 17, le calendrier de ce livre équivaut à un oui le jour zéro et à un accord jour après jour à partir du décès.

Calibration. Joint.coordinate Comparison.lean 188

Une fois que nous avons fixé les conditions du calendrier précédent, la comparaison à la fois de la première personne et des lectures quotidiennes est équivalente à la condition du nouveau projet pour faire correspondre deux positions.

Calibration. Joint.identification Comparison.lean 195

Si le modèle précédent répond à tous les 31 éléments et que chaque chemin visite au plus quatre états, un candidat unique passant l’échantillon donne exactement un moyen de faire correspondre l’identité en utilisant cette colonne.

Calibration. Joint.actual\_example Comparison.lean 201

Parmi les modèles précédents que nous avons réellement compilés, l’un a une correspondance unique avec notre démonstration sur la première personne et une colonne de calendrier.

Calibration. Joint.same\_record Comparison.lean 210

Changez l’interrupteur caché du candidat choisi. Le record de chacun au deuxième jour reste le même.

Calibration.Joint.detected Comparison.lean 222

Avec une des trois personnes déjà correspondant à la première, allumer l’interrupteur d’une autre personne peut donner une correspondance unique à ces deux informations dans le modèle précédent.

Calibration.Joint.nobody Comparison.lean 236

Avec l’interrupteur éteint, le calendrier de la mort à partir de manquer l’élément 17 du livre précédent pour chaque personne que nous pourrions choisir.

Calibration. Joint.all\_structure Comparison.lean 241

Gardez l’opération à trois personnes, la première personne, la règle, le test et les deux premiers jours fixes. Une différence au troisième jour peut laisser un côté avec une correspondance unique et l’autre avec aucune.

Pages · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Quelques prémisses et la doctrine chrétienne](book-4-1.md#1)

[Guide de lecture](README.md) · [Lire ensemble (5)](lessons.md) · [Les passages de la Bible (66)](scripture.md) · [Questions bibliques (265)](questions.md) · [Prémisses (144)](premises.md) · [Conclusions (49)](claims.md)
