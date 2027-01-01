# Credo · 3 · La structure interne de l’existence · 41–80

[Guide de lecture](README.md) · [Lire ensemble (5)](lessons.md) · [Les passages de la Bible (66)](scripture.md) · [Questions bibliques (265)](questions.md) · [Prémisses (144)](premises.md) · [Conclusions (49)](claims.md)

Français · [English](../en/book-3-2.md) · [简体中文](../zh-Hans/book-3-2.md) · [Indice des langues](../../LANGUAGES.md)

> Cette traduction est en partie automatique et peut contenir des erreurs. Avant d’enseigner ou de partager ce texte, comparez-le à l’original. La mention EN signale les passages en anglais.

Cette édition conserve la pagination d’origine. Consultez l’original pour les schémas, les formules et les expériences.

Pages · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[41](#41) · [42](#42) · [43](#43) · [44](#44) · [45](#45) · [46](#46) · [47](#47) · [48](#48) · [49](#49) · [50](#50) · [51](#51) · [52](#52) · [53](#53) · [54](#54) · [55](#55) · [56](#56) · [57](#57) · [58](#58) · [59](#59) · [60](#60) · [61](#61) · [62](#62) · [63](#63) · [64](#64) · [65](#65) · [66](#66) · [67](#67) · [68](#68) · [69](#69) · [70](#70) · [71](#71) · [72](#72) · [73](#73) · [74](#74) · [75](#75) · [76](#76) · [77](#77) · [78](#78) · [79](#79) · [80](#80)

## 41

**Combien peut être petite une seule machine ?**

Maintenant, la question est plus stricte que dans l’exemple du cadran. Les deux futures doivent utiliser une machine avec les mêmes étapes, la même lumière et la même table d’états. Seul le point de départ peut différer.

Appelez le chemin avec une lumière permanente après k créneaux sombres A. Après la même interruption, B reste également allumé pendant m créneaux, mais s’assombrit plus tard. Les deux k et m sont positifs. Compte les états distincts que les deux chemins visitent ensemble.

Ici, nous avons deux réponses non suivies de deux réponses oui. A a besoin d’au moins quatre états. B a besoin de quatre emplacements supplémentaires qu’il ne peut pas partager avec A. Les couleurs correspondantes montrent seulement que les lectures du jour sont d’accord.

**Pourquoi peuvent-ils partager si peu de créneaux ?**

A a k plus 2 états différents de l’emplacement zéro au premier retour de lumière. B a besoin de k plus m de plus à partir de la fente zéro en passant par la fente avant la dernière lumière observée. Même l’état de départ ne peut pas répéter tôt. Sinon la fente sombre après le départ tomberait à l’intérieur du tronçon éclairé.

Les deux ensembles ne peuvent pas non plus se chevaucher. Les différentes fentes sombres sont à des distances différentes de la première lumière. La lumière d’ouverture est suivie par l’obscurité alors que la lumière permanente ne l’est jamais. Si les deux chemins se rencontraient en même temps, leur avenir s’accorderait pour toujours et B ne pourrait plus jamais sombrer.

Ajoutez les deux jeux de fentes que nous ne pouvons pas réutiliser. Cela donne le nombre minimum d’états pour qu’une machine puisse accueillir les deux chemins.

<code dir="ltr">Limite inférieure = (k + 2) + (k + m) = 2k + m + 2</code>

Avec k et m tous les deux 2, on obtient 8. Le résultat précédent de 4 était pour un seul chemin. Ici, nous comptons les deux chemins dans un système avec deux points de départ possibles.

## 42

**Essayez une ligne droite de huit cellules**

Huit états suffisent ? Mettez-les en ligne de gauche à droite. Déplacez-vous une place à droite chaque fois que possible et restez à l’extrémité quand vous l’atteignez.

A commence à 4 et B à 0. La lecture sous chaque fente est fixe. A arrive le premier à la fin. B traversera une autre étendue d’obscurité.

| Journée | Zéro | Un. | Deux | Trois | Quatre | Cinq |
| --- | --- | --- | --- | --- | --- | --- |
| Position de A | 4 | 5 | 6 | 7 | 7 | 7 |
| Position du B | 0 | 1 | 2 | 3 | 4 | 5 |
| Lumière pour A | Allumée | Éteinte | Éteinte | Allumée | Allumée | Allumée |
| Lumière pour B | Allumée | Éteinte | Éteinte | Allumée | Allumée | Éteinte |

**Où les deux pointeurs diffèrent**

A reste à la fin du troisième jour. Le quatrième jour, B atteint le point de départ d’A, toujours allumé. Une étape plus tard, B atteint la première fente sombre d’A. B finira par s’arrêter à une fente éclairée aussi, mais ce jour sombre dément déjà ne plus jamais sombre à partir du troisième jour.

Après deux réponses non et deux réponses oui, la réponse peut-elle rester oui pour toujours ? Pour permettre à deux points de départ d’une machine de ne pas être d’accord, sept états sont insuffisants et huit sont suffisants.

<code dir="ltr">Limitez les deux chemins à 7 états et le désaccord est impossible. Permettez 8 et nous pouvons écrire un tableau complet.</code>

## 43

**Le cas limite que nous avons mal compris**

Et si nous définissons le nombre de jours de lumière observés à zéro ? Nous devons faire plus que changer la formule. C’est exactement là que notre première ligne droite échoue.

Dans le dernier dessin, B atteint le point de départ d’A le dernier jour de lumière observé. Mais si nos observations s’arrêtent au deuxième jour, nous n’avons vu aucune lumière après l’interruption. Prendre B au point de départ éclairé de A ce jour-là donnerait une mauvaise lecture pour le dernier trou noir.

**Ajouter deux états**

Un alambic passe par quatre états, une lumière, deux fentes sombres et une lumière permanente. Donnez à B un démarrage éclairé séparé et un espace d’attente sombre. B y entre le premier jour et peut y rester le deuxième jour. Laissez B là pour toujours et la lumière ne reviendra jamais. Dans une autre version, B entre dans la première fente sombre d’A le deuxième jour et se rétablit un jour plus tard que A.

| Dernière observation | Les lectures d’éclairage observées après récupération | Total minimum permettant deux continuations |
| --- | --- | --- |
| Deuxième jour | 0 | 6 États |
| Troisième jour | 1 | 7 États |
| Quatrième jour | 2 | 8 États |

Jusqu’à ce que la reprise soit observée, B ne peut pas partager ses deux premières positions avec l’ensemble minimum dont A a besoin. Deux positions supplémentaires suffisent.

<code dir="ltr">Lorsque m = 0, la limite inférieure est k + 4. Utiliser 2k + m + 2 uniquement lorsque m est supérieur à 0.</code>

Avec k égal à 2, même la mauvaise formule donne 6. Essayez une interruption de trois jours et l’ancienne formule donne 8 alors que la nouvelle construction n’en a besoin que de 7. Une réponse correcte à un exemple nécessite encore une preuve.

## 44

**Que pouvons-nous reconstruire à partir d’un journal complet ?**

Imaginez que nous ayons vraiment le dossier du premier jour, s’étendant à l’infini dans le futur. Pouvons- nous maintenant identifier l’état complet derrière chaque jour ?

Pour chaque jour, coupez ce jour-là et tout l’enregistrement qui suit. Si deux de ces étirements correspondent du début à la fin, aucun test basé sur des lectures futures de cette lumière ne peut distinguer ces deux moments. Comptez-les comme un état observable.

Lire le même calendrier de différentes positions. Les quatre premières continuations distinctes diffèrent les unes des autres. Ensuite, nous ne voyons que la même lumière ininterrompue.

**Construire une machine à partir du journal intime**

Traitez chaque continuation distincte comme un état. Lisez la lumière de la première entrée et faites un pas en laissant tomber cette entrée. Commencez par tout le journal. La machine nous donne les lectures originales jour par jour. Chaque état est atteignable et deux états distincts donnent éventuellement des lectures différentes.

Supprimez les états inaccessibles des deux machines et combinez des états que nous ne pourrons jamais distinguer. Le même enregistrement complet donne alors une correspondance unique de tous leurs états.

<code dir="ltr">Calendriers complets identiques ⇔ Les deux machines réduites ne diffèrent que par un changement de nom</code>

Des différences internes cachées peuvent subsister. La plus petite machine avec la lumière allumée depuis le troisième jour a exactement quatre états. L’horloge entière donne le même calendrier avec un nombre infini d’états.

## 45

**Identifier la deuxième personne à partir d’un enregistrement fini**

Rassemblez les deux arguments. Nous avons trois candidats. Des informations indépendantes ont déjà identifié le premier. Est-ce qu’un tronçon de disques peut laisser seulement une façon de correspondre aux deux autres ?

**Essayez un exemple de travail**

Supposons que chaque personne visite au plus quatre états complets. Le second rôle nécessite une lumière à l’emplacement zéro, deux emplacements sombres d’affilée et une lumière permanente par la suite. Nous n’avons que les lectures inférieures.

| Candidat | Zéro | Un. | Deux | Trois | Quatre | Cinq |
| --- | --- | --- | --- | --- | --- | --- |
| B | Allumée | Éteinte | Éteinte | Allumée | Allumée | Allumée |
| C | Allumée | Allumée | Allumée | Allumée | Allumée | Allumée |

B commence à zéro sur un compteur à quatre positions. C commence à l’extrême droite. Le dossier de B est conforme au seuil de la page 37. Les échantillons et la limite supérieure indiquent déjà que B restera allumée, nous n’avons donc pas besoin de le supposer à l’avance. C échoue le premier jour. B est donc le seul candidat pour le second poste.

Supposons que la limite d’état sur chaque chemin soit inférieure à la somme des jours sombres et des jours éclairés que nous avons vus depuis. Exactement une personne qui passe le test fini est alors équivalente à une correspondance complète unique de rôles et de calendriers.

<code dir="ltr">La première personne est connue et la seconde uniquement identifiée ⇒ La troisième est également déterminée</code>

**Gardez une question distincte en vue**

Si nous savons déjà exactement qu’une personne correspond à l’ensemble du calendrier, nous pouvons utiliser la limite sur deux chemins ensemble pour demander si un enregistrement fini identifie cette personne. Nous ne pouvons donc pas utiliser cet argument pour établir que n’importe qui convient. L’exemple ci-dessus fonctionne sans supposer que quelqu’un correspond.

Cette étape permet d’identifier un candidat répondant aux conditions spécifiées. Nous avons encore besoin de raisons pour lesquelles ce calendrier décrit le Christ et de preuves d’un lien avec des états de l’histoire réelle.

## 46

**Comparaison avec le point 8 du volume précédent**

Seulement maintenant nous ouvrons le code antérieur. Les chiffres proviennent des revendications d’étude distinguées dans ce projet. Ici, nous comparons juste la structure de trois personnes au point 8. Le credo complet exigerait beaucoup plus.

Le volume précédent commence par un point, une réflexion qui vous ramène à votre point de départ lorsqu’elle est appliquée deux fois, et une opération sur les paires. Chaque membre doit être joignable depuis le point de départ par ces opérations. Ici, nous avons dérivé une table indépendamment en exigeant que l’ordre ne fasse aucune différence et que le renommage fonctionne de manière cohérente.

**Dans quelle mesure pouvons-nous faire correspondre les deux points de départ ?**

Les règles pour générer la structure dans le volume précédent impliquent que son fonctionnement d’appariement répond à nos exigences ici. À l’inverse, compte tenu du tableau de ce volume, choisissez deux membres distincts comme point de départ et son reflet. Nous pouvons alors compléter cette partie de la structure précédente. Nous avons encore le choix du point de départ.

| Quel est le contenu du point 8 ? | Ce que la nouvelle preuve peut faire |
| --- | --- |
| Le Père, Jésus et le Saint-Esprit sont distincts et ensemble ils épuisent les trois | Acceptez l’article précédent et nous pouvons prendre ces trois en groupe. Une fois que nous avons nommé deux personnes dans la table, le reste est fixé. |
| Trois personnes partagent une essence | Un enregistrement partagé des apparences ne peut à lui seul expliquer « l’essence ». Nous devons encore dériver cette étape. |
| La nécessité et la perfection de cette essence | Ceux-ci utilisent également les lectures antérieures de la nécessité et de la perfection. La nouvelle opération seule les laisse ouvertes. |

Même si on fait correspondre A avec le père, B et C peuvent échanger de place tout en préservant la table entière. Interpréter le résultat d’un appariement comme l’origine d’une personne ajoute un sens absent du tableau.

## 47

**Quelle colonne comparer pour l’article 17 ?**

"Le Seigneur est ressuscité le troisième jour" est une confession avec un sujet, un événement et un temps. Pour une comparaison précise, prenez juste une colonne de l’ancien modèle, l’enregistrement de si cette même personne était vivante selon sa nature humaine.

**Qu’exigeait déjà le modèle précédent ?**

Dans le récit précédent, la personne est morte le jour de sa mort. Si la personne est vivante un jour plus tard, elle est aussi vivante le lendemain. Appliquez cette règle à plusieurs reprises pour atteindre chaque jour suivant. Cette règle de continuité était déjà présente dans le modèle précédent.

Dans cette lecture, le point 17 place le premier retour deux fois après le jour du décès. Le livre II a vérifié que les lectures du jour du décès sont: "Non, non, oui, oui"...

| Temps dans le nouveau projet | Position correspondante dans le projet antérieur | Lire pour comparer |
| --- | --- | --- |
| Fente zéro | Dossier initial avant le jour du décès | Le nouveau projet requiert aussi un " oui " initial. |
| Slots un et deux | Le jour du décès et le lendemain | Non, non |
| À partir de l’emplacement 3 | Deux jours après le jour du décès et par la suite | Toujours oui |

Fournir un oui à la fente zéro. Faire correspondre un calendrier qui répond à l’article 17 précédent est alors équivalent au modèle complet de ce livre de deux jours de non suivi de oui pour toujours.

<code dir="ltr">Le modèle de calendrier de ce livre ⇔ Un &quot; oui &quot; initial et une correspondance jour par jour avec un calendrier satisfaisant au point précédent</code>

Le modèle antérieur a également un exemple dans lequel tous les 31 éléments tiennent. Sa colonne correspondante correspond à la fente par fente aussi. La comparaison ne couvre qu’une seule colonne et ne nous donne aucune dérivation des trente autres éléments de cette colonne.

## 48

**Fixer ensemble le nombre de personnes, leurs identités et le calendrier**

Et si on mettait le plus possible de la structure précédente ensemble ? Cela forcerait-il finalement une conclusion ? Donnez à cette approche une chance équitable en lui accordant de nombreuses conditions favorables.

Prenez n’importe quel groupe répondant aux exigences d’appariement. Spécifiez deux membres distincts A et B. Nous avons maintenant trois personnes. Faites correspondre A à la première personne de l’ancien modèle. Tout le monde suit la même règle réversible pour le temps et le même test pour la vie. Réglez les lectures de tout le monde jusqu’au deuxième jour.

**Laissez juste une différence cachée**

Ne modifiez que le commutateur initial B entre les deux cas. La différence de ce commutateur apparaît pour la première fois dans l’enregistrement le troisième jour.

Dans le cas où les lectures ultérieures de B peuvent être vraies, il existe un modèle qui répond à tous les 31 éléments antérieurs avec une correspondance unique sur la première identité et la colonne du calendrier. Changez l’état de départ et personne ne reviendra jamais à la vie. Cependant nous renommons les gens, aucun calendrier correspondant ne répond à l’article 17.

Même avec la même opération de trois personnes, une identité partagée, une règle et un test fixes, et les mêmes observations jusqu’à présent, plus d’un résultat est possible le troisième jour.

<code dir="ltr">Un côté correspond à un modèle antérieur. De l’autre côté, aucun choix de noms ne peut compléter la correspondance.</code>

Ces exemples ne contestent que l’affirmation selon laquelle les prémisses énumérées forcent la conclusion. Si des preuves indépendantes identifient la différence initiale ou excluent une continuation, nous devons raisonner à nouveau avec ces preuves incluses.

## 49

**Est-ce que cela exclut le Christ ?**

Si un argument ne peut pas prouver que quelque chose est arrivé, ce même argument ne peut pas nous dire qu’il ne s’est jamais produit.

**Retour au point de départ le plus faible**

Tout ce que nous accordons au début est que quelque chose existe. Un monde avec un seul point se qualifie. Même si on ajoute une étape quotidienne, le seul état complet possible est le même chaque jour. Avec un test fixe, ce monde ne peut même pas nous donner "vivant d’abord et mort plus tard".

Admettons des mondes avec beaucoup d’objets et de temps et nous avons les deux continuations à la page 48 à nouveau. Les deux ont des objets et répondent aussi à des conditions beaucoup plus fortes. Ces contre-exemples montrent que l’existence de quelque chose à elle seule ne peut régler cette colonne du calendrier historique.

**Quelles inférences avons-nous exclues ?**

| Étape qui a échoué | Pourquoi il a échoué |
| --- | --- |
| Quelque chose existe, donc il y a un Seigneur particulier | Il nous manque une raison distincte pour identifier une personne particulière à partir d’un objet. |
| Ils partagent les mêmes propriétés nécessaires, donc il n’y a qu’un | N’importe quel nombre de personnes peut partager le même disque. |
| Il y en a trois, donc nous avons identifié le Père, le Fils et le Saint-Esprit | Nous n’avons ni interprété l’opération comme essentielle ni exclu un échange d’identités. |
| Vivant depuis plusieurs jours, donc vivant pour toujours à partir de maintenant | Il nous manque une raison indépendante pour exclure une autre interruption plus tard. |

Les mathématiques peuvent prendre en compte d’autres preuves. Lorsque la preuve concerne ce que quelqu’un a dit, qui ils ont vu ou si les dossiers sont indépendants, nous devons dire comment nous l’avons obtenu et vérifié. Nous laissons ces questions ouvertes jusqu’alors.

## 50

**Jusqu’où les trois livres nous ont-ils emmenés ?**

Le changement le plus utile ici a été de faire trois questions distinctes que nous pouvons tester. Quelque chose est-il possible ? Doit-il tenir dans tous les cas ? Avons-nous identifié une personne en particulier ?

| Étape | Ce que nous avons vérifié | Comment lire le décompte |
| --- | --- | --- |
| Le premier livre | Partager de l’eau, des témoignages, des arguments tirés des Écritures et une lecture commune. Les 31 conclusions retenues peuvent s’accorder dans un modèle antérieur. | 1 421 résultats nommés, incluant déjà les 265 arguments tirés des Écritures. |
| Le livre II | Commencez à nouveau avec un domaine non vide. Que pouvons-nous établir sans noms ? Comment ajouter séparément le temps et l’identité ? | 317 résultats dans le projet indépendant et 20 comparaisons entre livres. |
| Le livre III | Récupérer les objets de toutes les opérations mathématiques. Étudiez qui peut avoir toutes les propriétés, ce qui nécessite trois personnes, des observations finies et comment faire correspondre les identités. | 314 résultats dans le projet indépendant et 26 comparaisons entre livres. |

**Pourquoi s’opposer à l’addition de tous les chiffres comme mesure de la réussite ?**

Certaines preuves vérifient des directions opposées de la même déclaration. Certains donnent des contre-exemples. D’autres vérifient simplement un calcul de dates. La réutilisation d’un théorème antérieur dans une nouvelle comparaison ne nous donne pas une seconde preuve historique indépendante.

Si nous demandons une doctrine complète dérivée simplement de l’existence d’au moins une chose sans supposer aucune doctrine chrétienne, le nouveau nombre et le nombre cumulé restent tous deux nuls.

<code dir="ltr">Le volume III explique individuellement 340 résultats. Les doctrines complètes dérivées de l’existence de quelque chose seul · 0.</code>

Pour vérifier un changement particulier, ouvrez le fichier d’avancement de la recherche dans le dossier racine. Les numéros de la page 6 et suivants suivent cet enregistrement. Les rubriques 18 et 19 donnent un exemple concret d’une défaillance et de sa réparation.

## 51

**Qu’est-ce que Lean 4 a vérifié exactement ?**

Pour empêcher les anciens fichiers de soutenir un nouvel argument, nous avons d’abord compilé le volume trois seul dans un répertoire vide. C’est seulement après cela que nous avons construit un environnement séparé pour les deux premiers volumes et compilé le fichier qui les compare.

**Trois vérifications avec des travaux différents**

- Rejouer les preuves. Le noyau Lean 4.14.0 a relu 616 déclarations de sécurité dans le projet autonome et 32 dans la comparaison entre les livres. Aucune des deux parties n’a ajouté un axiome logique. Les déclarations comprennent des définitions et des résultats à l’appui, donc il y en a plus que des théorèmes manuscrits.

- Vérifiez si des erreurs sont détectées. Nous avons fourni 18 jugements délibérément erronés, y compris une date déplacée d’un créneau. Tous ont été rejetés. Leurs versions corrigées ont toutes été adoptées.

- Calculer les exemples de façon indépendante. Un autre programme énumérait les petites tables une par une. Il a suivi les états jusqu’à la première répétition avant de décider des lectures ultérieures et a également vérifié 900 constructions de différentes longueurs.

| Ce que nous avons énuméré | Gamme couverte | Compteur |
| --- | --- | --- |
| Ensemble non vide de situations possibles | Un à quatre objets, avec quelqu’un dans chaque scène | 32,902 |
| Tableaux où l’échange des entrées préserve le résultat | Un à quatre objets, répertoriés d’abord puis testés pour le renommage | 1,049,314 |
| Combinaison d’étapes, de points de départ et de lectures | Un à cinq états, avec 3 413 règles pour faire un pas | 517,066 |

Nous n’avons pas ajouté d’axiomes logiques et nous nous appuyons toujours sur les fondements logiques de Lean. La liste de contrôle montre les dépendances standard telles que l’extensionalité propositionnelle, le choix classique et les types de quotient. Nous devons décider nous-mêmes quel calendrier correspond à la vraie histoire.

En version imprimée, chaque page répertorie des théorèmes connexes au pied. Dans le livre électronique, sélectionnez un nom pour son explication. Le lecteur hors ligne donne également les conditions, la preuve et la ligne d’origine dans le fichier source.

## 52

**Quelle question devrions-nous poursuivre ensuite ?**

Si cela s’est réellement produit, quelle observation serait différente de celle que nous verrions si cela ne s’était jamais produit ? Cette question nous rapproche de la dernière étape plutôt que d’ajouter plus de propriétés idéales à nos hypothèses.

**Transformer trois lacunes en questions que nous pourrions régler avec des preuves**

Qui est cette personne ? Une fois que nous connaissons le premier, les deux autres peuvent encore échanger des places. Quelle information deviendrait fausse si elles le faisaient ? Tout ce qui reste le même ne peut pas identifier la deuxième personne. La prochaine fois, on pourrait commencer par un tableau d’indices indépendants vérifiables pour l’identité.

Qu’est-ce qui fait de quelqu’un la même personne ? Deux réponses identiques peuvent émaner d’une même personne ou de quelqu’un qui répond à leur place. Le corps, la mémoire, l’identité et le témoignage séparés pour voir quel genre de continuité nous avons montré. Le livre précédent a donné un contre-exemple impliquant un substitut.

Pourquoi la vie ne serait plus jamais interrompue ? Ce livre donne une limite suffisamment forte du nombre d’États. Si nous n’avons aucune raison de penser que la réalité le satisfait, cherchons une autre loi qui exclut une nouvelle interruption. Ensuite, vérifiez si cette loi se répète simplement: "Ne jamais mourir à nouveau".

**Gardez la même norme la prochaine fois**

Chaque fois que nous essayons une nouvelle condition, écrivez d’où elle vient. Alors construisez deux cas aussi semblables que possible. Si elles respectent la condition et donnent des conclusions opposées, conservez le contre-exemple. Si nous l’excluons, vérifiez qu’au moins un cas reste possible.

Prendre la foi au sérieux commence par bien faire cette étape. Qu’est-ce qui découle de nos prémisses ? Où avons-nous besoin de faire confiance à un témoin ? Qu’est-ce qui reste inconnu ?

<code dir="ltr">Cette ronde se termine avec des conditions sur la structure et les preuves. L’identification de la personne réelle nécessite encore des motifs indépendants.</code>

Un index en langage clair commence à la page suivante. Si vous êtes venu pour la dispute, vous pouvez fermer le livre ici.

## 53

**Que nous dit chaque preuve ?**

Chaque théorème a une explication d’une phrase en chinois. Pour en vérifier un, regardez ici sous son sujet. En sélectionnant le nom anglais en bas de page, vous accédez directement à son explication.

- [Laissant tout inchangé et tout réinitialiser · 54](book-3-2.md#54)

- [Comment lire une table des opérations · 55](book-3-2.md#55)

- [Reconstruire le monde avec chaque action · 56](book-3-2.md#56)

- [Une relation peut-elle pointer dans une seule direction ? · 57](book-3-2.md#57)

- [Renommage seul et transformations arbitraires · 58](book-3-2.md#58)

- [Avoir chaque propriété qui ne peut être évitée · 59](book-3-2.md#59)

- [Une liste finie et un seuil infini · 60](book-3-2.md#60)

- [Voir la même couleur et reconnaître la même personne · 61](book-3-2.md#61)

- [La condition pour ne jamais être absent · 62](book-3-2.md#62)

- [Le coût du test d’une dépendance commune · 63](book-3-2.md#63)

- [Pourquoi deux entrées impliquent une troisième personne ? · 64](book-3-2.md#64)

- [Travailler en arrière de trois personnes à une opération · 65](book-3-2.md#65)

- [Et si on retournait une liste ? · 66](book-3-2.md#66)

- [Pouvons-nous donner les noms des trois personnes ? · 67](book-3-2.md#67)

- [Prendre soin de nous et de tout le monde · 68](book-3-2.md#68)

- [N’importe quel nombre de personnes émettant des invitations · 69](book-3-2.md#69)

- [Combiner les réponses de chacun · 70](book-3-2.md#70)

- [Cherchant une personne dans les réponses · 71](book-3-2.md#71)

- [Transcription et numérotation interne · 72](book-3-2.md#72)

- [Enregistrement de chaque action · 73](book-3-2.md#73)

- [N’importe quel nombre de jours à un rythme fixe · 74](book-3-2.md#74)

- [Avancer le temps un pas à la fois · 75](book-3-2.md#75)

- [Apparaissant à nouveau et disparaissant à nouveau · 76](book-3-2.md#76)

- [L’état au dernier jour de l’interruption · 77](book-3-2.md#77)

- [Compter les états complets · 78](book-3-2.md#78)

- [Qu’est-ce qu’un échantillon limité peut nous dire sur l’avenir ? · 79](book-3-2.md#79)

- [Un cadran tournant et un compteur qui s’arrête · 80](book-3-2.md#80)

- [Écarter les échantillons impossibles · 81](book-3-3.md#81)

- [Une horloge entière que nous pouvons faire fonctionner en arrière · 82](book-3-3.md#82)

- [Informations cachées au départ · 83](book-3-3.md#83)

- [Une limite inférieure sur les deux chemins combinés · 84](book-3-3.md#84)

- [Une même machine peut-elle accueillir deux futurs ? · 85](book-3-3.md#85)

- [Aucun rétablissement observé jusqu’ici · 86](book-3-3.md#86)

- [Chaque lecture à partir de maintenant · 87](book-3-3.md#87)

- [Comment pouvons- nous éliminer les différences qui ne sont pas visibles ? · 88](book-3-3.md#88)

- [Quel indice sur l’identité le calendrier peut- il nous donner ? · 89](book-3-3.md#89)

- [L’opération originale dans le volume précédent et l’article 8 · 90](book-3-3.md#90)

- [Les lectures quotidiennes au point 17 · 91](book-3-3.md#91)

- [Comparer ensemble l’identité et le calendrier · 92](book-3-3.md#92)

Chaque entrée de référence résume le point d’une preuve en une phrase. Parfois, il faut lire les conditions en haut de la page. Pour les locaux complets et le code source, ouvrez la section de vérification du lecteur hors ligne. Le numéro à côté d’un nom de fichier est la ligne dans le code source.

## 54

**Laissant tout inchangé et tout réinitialiser**

Laissez chaque fonction mathématique d’un ensemble à lui-même. Les trois premiers résultats expliquent la correspondance bidirectionnelle. Puis nous demandons quelles opérations nous pouvons reconnaître juste par la façon dont ils se combinent dans la séquence.

Iso.injective Change.lean 31

Un renommage que nous pouvons annuler dans les deux directions ne donne jamais aux objets distincts le même nom.

Iso.onto Change.lean 35

Chaque nouveau nom a un ancien nom qui lui correspond. Aucun nom n’est laissé sans propriétaire.

Iso.same Change.lean 39

Si deux correspondances réversibles sont d’accord à chaque point aller en avant, ils doivent être d’accord aller en arrière aussi.

Change.identity\_only Change.lean 61

Exactement une opération laisse le résultat inchangé lorsqu’il est placé avant ou après toute opération.

Change.center Change.lean 65

De toutes les fonctions d’un ensemble à lui-même, seule l’identité peut échanger des places avec chaque opération dans une séquence.

Change.erases Change.lean 73

Envoyer chaque entrée au même endroit efface l’effet de tout ce qui a été fait à l’étape précédente.

Change.represented Change.lean 75

Pour une opération qui efface toute étape précédente, une entrée nous dit chaque sortie.

Change.reset\_inj Change.lean 78

Envoyer tout à une destination et envoyer tout à une destination différente donnent deux opérations différentes.

## 55

**Comment lire une table des opérations**

L’application d’une opération après l’autre est appelée composition. Ici, nous devons distinguer un monde vide d’un monde contenant au moins un objet.

Change.points Change.lean 80

Tant qu’il y a un objet, chaque opération qui efface complètement l’étape précédente correspond à une destination unique.

Change.composition Change.lean 88

Envoyez tout à A, puis effectuez une opération. La destination est l’endroit où cette opération envoie A.

Change.determined Change.lean 90

Si deux opérations s’accordent après chaque réinitialisation, il s’agit de la même opération.

Change.closed Change.lean 99

Dans un monde non vide, les réinitialisations forment un groupe d’opérations non vide. Placer une opération avant ou après une réinitialisation donne toujours une réinitialisation.

Change.least Change.lean 105

Chaque ensemble d’opérations non vide qui reste fermé en ajoutant une opération avant ou après ses membres contient toutes les réinitialisations.

Change.exceptional Change.lean 112

Dans un monde vide, même l’opération d’identité efface toutes les étapes précédentes, mais nous ne pouvons pas trouver de destination.

Change.collision Change.lean 117

Un monde vide et un monde avec un seul objet ont des tables d’opérations correspondantes, mais leurs objets ne peuvent pas être appariés un à un.

## 56

**Reconstruire le monde avec chaque action**

Les deux tableaux doivent correspondre entrée par entrée et préserver la composition. L’unicité concerne cette correspondance donnée particulière entre les tables.

Recover.reverse Recover.lean 15

Si faire correspondre les opérations vers l’avant préserve la composition, les faire correspondre vers l’arrière la préserve aussi.

Recover.carries Recover.lean 22

Une opération qui efface toute étape précédente dans une table maintient cette capacité dans la table correspondante.

Recover.transports Recover.lean 30

Traduire une réinitialisation à l’autre table et essayer n’importe quelle entrée pour lire sa nouvelle destination.

Recover.decoder\_left Recover.lean 34

Traduire la destination d’une réinitialisation à l’autre table et retour. Nous récupérons l’objet original.

Recover.acts Recover.lean 44

La correspondance que nous récupérons des réinitialisations est même d’accord sur ce que chaque opération fait à chaque objet.

Recover.unique Recover.lean 50

Si deux façons de jumeler des objets expliquent la même correspondance entre les tables d’opérations, les deux jumelages doivent coïncider.

Recover.reconstruction Recover.lean 59

Lorsque les deux côtés sont non vides, chaque paire d’opérations qui préserve la composition provient exactement d’une paire d’objets.

Recover.lifting Recover.lean 70

Compte tenu d’un appariement d’objets, traduisez en arrière vers l’ancien nom, effectuez l’opération et traduisez en avant. Cela donne la table d’opérations correspondante.

Recover.forced Recover.lean 78

Une fois que nous avons identifié la façon dont chaque opération agit sur chaque objet, la traduction entre les tables est fixée.

Recover. exact\_correspondence Recover.lean 86

Pour deux mondes non vides, la traduction donnée des opérations préserve la composition exactement lorsqu’elle provient d’un renommage unique des objets.

## 57

**Une relation peut-elle pointer dans une seule direction ?**

Exiger que la relation reste inchangée sous chaque renommée un-à-un. Ici, nous n’avons pas de point de départ fixe qui doit rester en place.

Symmetry.swap Symmetry.lean 8

Choisissez deux objets. On peut juste échanger leurs noms et garder les autres.

Symmetry.pair Symmetry.lean 23

Prenez deux paires ordonnées, chacune contenant des objets distincts. On peut faire correspondre simultanément le premier au premier et le second au second.

Symmetry.equal\_cases Symmetry.lean 40

Une relation inchangée par la renommée donne la même réponse chaque fois que nous comparons un objet avec lui-même.

Symmetry.distinct\_cases Symmetry.lean 45

Sous la même règle, chaque fois que les deux extrémités diffèrent nous obtenons la même réponse quelle que soit la paire que nous choisissons.

Symmetry.classification Symmetry.lean 50

Une relation binaire inchangée par la renommée a exactement quatre formes possibles. Il peut tenir pour aucune paire, pour des paires égales, pour des paires distinctes ou pour toutes les paires.

Symmetry.mirror Symmetry.lean 80

Pour une relation binaire indépendante des noms, inverser l’ordre de deux objets préserve la vérité de la relation.

Symmetry.no\_strict Symmetry.lean 84

Supposons qu’une relation ne puisse jamais tenir à l’envers quand elle tient en avant. Si chaque renommage le préserve, il ne tient nulle part.

Symmetry.no\_favorite Symmetry.lean 88

Un objet reste en place sous chaque renommage exactement quand chaque objet est égal à lui.

## 58

**Renommage seul et transformations arbitraires**

Les quatre premiers résultats concernent le changement de nom au sein d’un même monde. Les quatre suivantes exigent aussi un accord lorsque nous faisons des listes et regroupons les gens dans n’importe quel ordre, même entre des groupes de tailles différentes.

Intrinsic.table\_bound Intrinsic.lean 15

Même si nous pouvons consulter l’ensemble de la table des opérations, il ne reste que quatre types de relation entre les destinations de réinitialisation lorsque les noms sur la table ne sont pas préférés.

Intrinsic.choices Intrinsic.lean 25

Une fonction d’un ensemble à lui-même qui respecte chaque renommage laisse tout en place ou envoie chaque objet à son unique autre.

Intrinsic.two\_only Intrinsic.lean 47

Si chaque objet a exactement une destination différente de lui-même, alors à partir de n’importe quel point, l’ensemble se compose de ce point et de son partenaire.

Intrinsic.flip\_example Intrinsic.lean 54

Inverser true et false commute avec chaque renommage mais n’a pas besoin de commuter avec chaque fonction de l’ensemble vers lui-même.

Pick.impartial Pick.lean 13

Permettez également tout réarrangement des positions d’entrée et les seules listes restantes sont la liste vide, tous les noms ou tous les membres du groupe.

Pick.projection Pick.lean 34

Dans chaque groupe non vide, choisir exactement une personne d’une manière qui respecte chaque fusion équivaut à copier une position fixe particulière.

Pick.no\_slot Pick.lean 60

Si le résultat doit être unique, toutes les positions égales et la règle compatible avec la fusion, il ne peut y avoir qu’une seule position d’entrée.

Pick.unpointed Pick.lean 67

En l’absence de positions d’entrée, aucune manière de choisir une personne ne fonctionne pour tous les groupes non vides.

## 59

**Avoir chaque propriété qui ne peut être évitée**

« Inévitable » signifie seulement que dans chaque scène quelque chose a la propriété. Nous pouvons tester chaque propriété, même celle qui exclut un candidat particulier.

Bearer.excludes Bearer.lean 23

Avec quelqu’un dans chaque scène, "on peut toujours trouver quelqu’un d’autre" échoue exactement quand il y a une scène avec cette personne seule.

Bearer.characterization Bearer.lean 36

Un objet a toutes les propriétés que quelqu’un dans chaque scène a si et seulement s’il y a une scène où il est seul présent.

Bearer.fixed\_iff Bearer.lean 43

Être toujours présent et avoir toutes les propriétés inévitables exige exactement que la personne apparaisse dans chaque scène et apparaisse seule dans au moins une.

Bearer.one Bearer.lean 47

Une fois que quelqu’un est toujours présent et possède toutes les propriétés inévitables, toute autre personne toujours présente doit être cette même personne.

Bearer.unique Bearer.lean 51

Avoir exactement une telle personne équivaut à quelqu’un qui n’est jamais absent et qui peut apparaître seul dans une scène.

Bearer.interchange Bearer.lean 59

Nous pouvons combiner n’importe quelle collection de propriétés inévitables dans chaque scène exactement quand chaque scène contient quelqu’un qui peut apparaître seul.

Bearer.conjunction Bearer.lean 69

Si nous pouvons combiner n’importe quel nombre de propriétés inévitables à la fois, nous pouvons certainement combiner n’importe deux.

Bearer.uniform Bearer.lean 74

Avoir un seul porteur constant équivaut à avoir un objet dont les propriétés sont exactement les propriétés inévitables.

## 60

**Une liste finie et un seuil infini**

Une scène peut avoir de nombreux objets. La question est de savoir si un objet dans chaque scène peut répondre à la liste entière à la fois.

Conjunction.finite\_list Conjunction.lean 10

Si chaque scène n’est pas vide et que nous pouvons combiner deux propriétés inévitables, nous pouvons aussi combiner n’importe quelle liste finie.

Conjunction.finite\_scene Conjunction.lean 29

Dans une scène avec un nombre fini de candidats, être capable de combiner des propriétés par paires nous permet de trouver un candidat qui a toutes les propriétés à la fois.

Conjunction. finite\_equivalence Conjunction.lean 53

Si chaque scène a une distribution finie et non vide, la combinaison de deux propriétés est équivalente à la combinaison d’un nombre quelconque d’entre elles.

Conjunction.filled Conjunction.lean 67

Le contre-exemple ne permet que des scènes contenant des nombres naturels arbitrairement grands. Chaque telle scène est en effet non vide.

Conjunction.eventually Conjunction.lean 72

Dans cet exemple, une propriété appartient à quelqu’un dans chaque scène exactement quand chaque nombre au-delà d’un certain seuil l’a.

Conjunction.jointly Conjunction.lean 89

Nous pouvons franchir deux seuils ensemble, de sorte que n’importe quelles deux de ces propriétés peuvent être rencontrées à la fois.

Conjunction.none\_all Conjunction.lean 95

Pour chaque nombre candidat il y a un seuil il échoue à dégager que quelqu’un dégage toujours.

Conjunction.finite\_only Conjunction.lean 101

La règle pour combiner deux propriétés peut tenir même lorsque la combinaison de toutes les propriétés échoue.

## 61

**Voir la même couleur et reconnaître la même personne**

Si les questions ne dépendent que de la couleur de l’insigne, tous les assistants ne donneront qu’une seule lecture. Plus loin sur cette page nous permettons toutes les listes non vides.

Resolution.image Resolution.lean 14

Avec une seule lecture visible, une question sur cette lecture donne le même résultat que de la poser à l’objet qui a produit la lecture.

Resolution.class\_only Resolution.lean 24

Avoir toutes les propriétés inévitables visibles équivaut à avoir une scène où tout le monde présente donne la même lecture que cet objet.

Resolution.recovers Resolution.lean 39

Si les lectures permettent de distinguer deux individus, les tests basés sur les lectures sont aussi puissants que les tests directs d’individus.

Resolution.blurred Resolution.lean 49

Deux personnes apparaissent toujours ensemble avec des insignes de la même couleur. Les deux se qualifient par la couleur, mais aucun n’a toutes les propriétés inévitables des individus.

Resolution.bare Resolution.lean 64

Permettez chaque liste non vide. Quelqu’un sur chaque liste ayant une propriété signifie alors exactement que tout le monde l’a.

Resolution.everybody Resolution.lean 74

Lorsque toutes les listes non vides sont autorisées, chaque objet a chaque propriété inévitable.

Resolution. unavoidable\_person Resolution.lean 76

Lorsque toutes les listes non vides sont autorisées, quelqu’un n’est jamais absent exactement quand il n’y a personne d’autre.

Resolution.no\_name Resolution.lean 85

Compte tenu d’au moins une scène à vérifier, une propriété inchangée par chaque renommage que quelqu’un a dans chaque scène doit appartenir à tout le monde.

## 62

**La condition pour ne jamais être absent**

Ici, A dépend de B signifie seulement que B est présent chaque fois que A est présent. Lorsque l’ensemble des apparitions augmente strictement, la nouvelle personne apparaît dans au moins une scène supplémentaire.

Support.chain Support.lean 19

Si A ne peut pas être présent sans B, et que B ne peut pas être présent sans C, alors A ne peut pas être présent sans C.

Support.profiles Support.lean 22

Deux personnes dépendent l’une de l’autre pour leurs apparitions exactement quand leurs dossiers s’accordent scène par scène.

Support.ground Support.lean 29

Avec quelqu’un dans chaque scène, les gens dont tout le monde dépend sont précisément ceux présents dans chaque scène.

Support.prevailing Support.lean 36

Si chaque paire a une dépendance partagée, les personnes dont les ensembles d’apparences ne peuvent être élargis sont exactement celles dont tout le monde dépend.

Support.climb\_from Support.lean 44

Si l’ensemble des apparences de chaque objet peut être strictement agrandi, nous pouvons commencer par n’importe quel objet et construire une chaîne ascendante sans fin.

Support.either Support.lean 50

Compte tenu d’une dépendance partagée pour chaque paire, soit quelqu’un ne rate jamais une scène, soit nous pouvons commencer avec l’objet choisi et agrandir l’ensemble des apparences pour toujours.

Support.criterion Support.lean 62

Étant donné un candidat, pas de scènes vides et pas d’élargissement sans fin, quelqu’un est toujours présent exactement quand chaque couple a une dépendance partagée.

Support.one\_profile Support.lean 73

Une fois que quelqu’un est toujours présent, il n’y a qu’un seul modèle d’apparence partagé par toutes ces personnes.

Support.individuals Support.lean 80

Étant donné que quelqu’un est toujours présent, l’unicité exige également que deux membres de ce groupe soient identiques.

Support.collapse Support.lean 89

Supposons que quelqu’un ne rate jamais une scène. Leur présence garantit la présence de tout le monde exactement au moment où tout le monde est toujours présent.

## 63

**Le coût du test d’une dépendance commune**

Les deux premiers résultats demandent quelles listes préservent toutes les dépendances. Ensuite, nous donnons des contre-exemples et construisons un modèle où un nombre quelconque de personnes partagent un enregistrement d’apparitions.

Scenes.generated Scenes.lean 13

Les nouvelles listes qui préservent chaque règle de la forme "si A est présent, B est présent" sont exactement celles qui sont faites en prenant les membres communs des ensembles de scènes et en combinant ensuite les groupes résultants.

Scenes.robust Scenes.lean 25

Avec quelqu’un dans chaque scène, toute personne toujours présente apparaît également sur chaque nouvelle liste non vide qui préserve les dépendances d’origine.

Scenes.unbounded Scenes.lean 34

Dans chaque scène, laissez apparaître des nombres au-dessus de son seuil. Chaque couple a une dépendance partagée, mais les ensembles d’apparences peuvent se développer éternellement et personne n’est toujours présent.

Scenes.separated Scenes.lean 49

Laissez deux personnes apparaître seules. La croissance sans fin est impossible, mais il n’y a pas de dépendance partagée.

Scenes.common Scenes.lean 63

Choisissez n’importe quel groupe de personnes et gardez-les présents. Ajoutez un visiteur occasionnel. Les deux conditions supplémentaires demeurent en vigueur.

Scenes.exact\_copies Scenes.lean 83

Dans ces exemples, les personnes toujours présentes correspondent au groupe choisi un à un, quel que soit ce groupe.

## 64

**Pourquoi deux entrées impliquent une troisième personne ?**

Retourner une personne du même groupe à chaque fois. L’échange d’entrées préserve la réponse et renomme chacun un à un renomme la réponse en conséquence. L’opération ne choisit personne à l’avance.

Pairing.neither Pairing.lean 22

Si l’ordre et les noms ne donnent aucun avantage en vertu de la règle, l’échange de deux entrées distinctes montre qu’aucune des entrées ne peut être la réponse.

Pairing.no\_fourth Pairing.lean 34

Si la réponse est en dehors des deux entrées, chaque candidat en dehors d’eux doit être égal à cette réponse.

Pairing.trio Pairing.lean 41

Deux entrées distinctes ainsi que la sortie énumèrent déjà l’ensemble du groupe qui respecte les règles.

Pairing.size Pairing.lean 50

Étant donné deux objets distincts et une opération qui respecte l’échange et la renommée de cette manière, il y a exactement trois objets.

Pairing.diagonal Pairing.lean 54

Entrez le même objet deux fois et le seul résultat possible est l’objet lui-même.

Pairing.value Pairing.lean 61

Pour des entrées égales retourner l’entrée. Pour les entrées distinctes renvoient l’une personne laissée de côté.

Pairing.determined Pairing.lean 66

Sur le même groupe, une seule opération à valeur unique peut au plus répondre aux deux exigences.

Pairing.recovers Pairing.lean 74

Jumelez une entrée avec la première réponse et nous récupérons l’autre entrée originale.

Pairing.nonassoc Pairing.lean 81

Avec plus d’une personne, changer les parenthèses dans une séquence d’opérations peut changer la réponse en changeant la paire que nous utilisons en premier.

Pairing.no\_anchor Pairing.lean 89

Même si un changement de nom doit préserver la table d’opérations complète, nous pouvons toujours déplacer toute personne que nous nommons à l’avance.

## 65

**Travailler en arrière de trois personnes à une opération**

Maintenant, travaillez à rebours. Avec plus d’une personne, exiger que cette opération existe est logiquement équivalent à exiger trois personnes.

Cardinal.transport Cardinal.lean 9

Si trois personnes distinctes composent le groupe entier, elles le font toujours après tout changement de nom individuel.

Cardinal.any\_pair Cardinal.lean 19

Donné un groupe de exactement trois, choisissez deux personnes distinctes. On peut toujours fournir le troisième.

Cardinal.answer Cardinal.lean 25

Avec trois personnes, la règle "retourner l’entrée si les deux sont d’accord, sinon retourner la personne restante" a toujours une réponse unique.

Cardinal.construct Cardinal.lean 38

Un groupe d’exactement trois admet toujours une opération unique qui ignore l’ordre et ne donne aucune préférence aux noms.

Cardinal.exact\_three Cardinal.lean 59

Une fois qu’il y a plus d’une personne, l’existence d’une telle opération équivaut à l’existence de exactement trois personnes.

Cardinal.unrestricted Cardinal.lean 62

Incluez même le groupe vide. Une opération unique de ce type existe exactement quand il y a au plus un membre ou exactement trois.

Cardinal.few\_names Cardinal.lean 74

Utilisez blank, no et yes pour construire un exemple avec exactement trois possibilités.

Cardinal.not\_two Cardinal.lean 78

Aucune opération à valeur unique sur un groupe de deux n’est conforme aux deux exigences.

Cardinal.independent Cardinal.lean 85

Avec deux personnes, nous pouvons satisfaire l’une ou l’autre exigence séparément, mais aucune opération ne satisfait les deux.

Cardinal.actual\_model Cardinal.lean 89

Un modèle concret a des dépendances partagées, pas de croissance sans fin, trois personnes toujours présentes et une opération unique de ce genre.

Cardinal.single\_profile Cardinal.lean 100

Si plus d’une personne est toujours présente et que l’opération existe, on obtient un modèle d’apparences avec trois personnes qui le partagent. Le peuple reste distinct.

## 66

**Et si on retournait une liste ?**

Une liste peut comporter plusieurs personnes. Conserver les exigences pour le changement de nom et l’échange arbitraire des deux entrées. À la fin, nous aurons à nouveau besoin d’un seul choix.

Options.inclusive Options.lean 14

Si nous pouvons énumérer les deux entrées comme réponse, nous ne pouvons donner aucune préférence aux noms ou à l’ordre dans un groupe de toute taille.

Options.inputs Options.lean 19

Pour une paire donnée, une liste qui respecte les échanges et les changements de nom doit inclure les deux entrées ou aucune.

Options.outsiders Options.lean 25

Pour la même paire d’entrées, la liste doit également inclure toutes les autres personnes ou aucune d’entre elles.

Options.four Options.lean 31

Chaque paire permet donc seulement quatre formes de liste, personne, les deux entrées, tout le monde ou tout le monde.

Options.single Options.lean 57

Si la liste équitable pour chaque paire d’entrées a exactement une personne, nous pouvons récupérer une opération à valeur unique qui répond aux deux règles.

Options.no\_input\_only Options.lean 66

Avec plus d’une personne, l’opération ne peut pas toujours choisir sa réponse parmi les deux entrées.

Options.no\_enlarging Options.lean 71

Si il y a déjà plusieurs personnes et que cette opération de choix unique est possible, l’ajout d’un nouvel objet rend les mêmes exigences impossibles.

## 67

**Pouvons-nous donner les noms des trois personnes ?**

Savoir qui remplit chacun des deux rôles va plus loin que d’identifier seulement le premier à l’avance. L’opération sur les paires ne peut pas fournir la deuxième identité par elle-même.

Names.labels Names.lean 13

On peut faire correspondre une liste ordonnée de trois personnes un à un avec trois symboles distincts.

Names.match\_three Names.lean 35

Étant donné une liste ordonnée complète de trois de chaque côté, il n’y a qu’une seule façon de les apparier entrée par entrée dans l’ordre.

Names.two\_anchors Names.lean 45

Une fois que deux noms distincts dans chacun des deux groupes de trois sont appariés, le troisième nom et l’ensemble du tableau d’appariement sont fixés.

Names.one\_anchor Names.lean 59

Si nous ne faisons correspondre que le prénom, nous avons deux façons différentes de faire correspondre les autres.

Names.operation\_natural Names.lean 67

Tout jumelage un-à-un entre des groupes satisfaisant aux règles préserve automatiquement l’opération.

Names.order\_matters Names.lean 75

Même lorsque l’opération doit être préservée, la fixation de la première personne laisse deux couples qui ne sont pas d’accord sur la seconde.

## 68

**Prendre soin de nous et de tout le monde**

Notre condition supplémentaire nécessite le même résultat que nous regroupions des personnes avant de faire une liste ou que nous fassions la liste d’abord, puis que nous allions les groupes. S’inscrire sur la liste est une illustration d’une relation.

Scope.renames Scope.lean 20

Si l’établissement de listes s’accorde avec tous les modes de fusion des groupes, un simple changement de nom préserve également la règle.

Scope.test Scope.lean 25

Mettez la personne en question dans un seul groupe et tous les autres dans un autre. Cette méthode consiste à tester l’appartenance à la liste en utilisant seulement deux groupes.

Scope.other Scope.lean 38

Lorsque la personne considérée diffère de celle qui établit la liste, chaque groupe donne le même jugement qu’un test à deux personnes.

Scope.two\_to\_one Scope.lean 43

Si une autre personne peut être sélectionnée, la fusion de cette personne avec celle qui fait la liste doit mettre son propre groupe sur la liste.

Scope.self Scope.lean 54

L’exemple de deux personnes nous dit si quelqu’un va s’inclure lui-même. Même un groupe d’une personne suit le même jugement.

Scope.universal Scope.lean 70

Si les listes sont toujours d’accord après la fusion, choisir quelqu’un d’autre même une fois oblige la règle à choisir tout le monde dans chaque groupe.

Scope.classification Scope.lean 78

Il y a exactement trois types de règles qui s’appliquent à chaque fusion. Ne choisissez personne, choisissez seulement vous-même ou choisissez tout le monde.

Scope.selfish Scope.lean 100

La liste de soi-même passe tous les tests de regroupement et laisse toujours quelqu’un dans un groupe de deux.

Scope.others\_fail Scope.lean 104

La liste d’autres personnes ne donne aucune préférence aux noms, mais la fusion des noms peut modifier les groupes sélectionnés.

## 69

**N’importe quel nombre de personnes émettant des invitations**

Il peut y avoir une infinité de positions d’entrée ou aucune. Une personne peut en occuper plusieurs. Même lorsque le nombre de personnes change, les listes doivent correspondre avant et après le regroupement.

Lists.unnamed Lists.lean 20

Prenez deux objets qui n’ont pas de noms d’entrée. Si l’un est choisi, l’autre l’est aussi.

Lists.extra\_copies Lists.lean 29

Dans l’essai avec une étiquette séparée à chaque position, si un objet supplémentaire est sélectionné, un nombre quelconque d’objets supplémentaires seront tous sélectionnés.

Lists.generic Lists.lean 40

Pour vérifier quelle position d’entrée est copiée, une personne anonyme pour la comparaison fonctionne aussi bien que n’importe quel nombre.

Lists.formula Lists.lean 58

On peut reconstituer la liste à partir de deux faits. Incluons-nous une personne anonyme ? Quelles positions d’entrée copier ?

Lists.classification Lists.lean 78

Une façon de lister les personnes qui fonctionne avec chaque regroupement sélectionne toujours tout le monde ou ne copie qu’un ensemble fixe de positions.

Lists.no\_accidental\_extra Lists.lean 96

La règle sélectionne quelqu’un qui n’a jamais été nommé dans au moins un cas exactement quand elle sélectionne toujours tout le monde.

Lists.unique\_positions Lists.lean 107

Si la règle copie toujours un ensemble fixe de positions d’entrée, nous pouvons identifier cet ensemble de manière unique.

## 70

**Combiner les réponses de chacun**

La répétition d’un rapport du même type laisse la décision inchangée. Un vote "oui" ou "non" doit également respecter l’accord unanime dans un groupe non vide.

Judgment.range\_test Judgment.lean 13

Un jugement ignore les rapports répétés exactement lorsqu’il dépend uniquement des rapports distincts qui se produisent.

Judgment.mixed Judgment.lean 40

Chaque fois que certains votent oui et d’autres non, la fusion répète réduit le cas à un oui et un non.

Judgment.signs Judgment.lean 54

Le vote à l’unanimité et le rejet de l’opposition unanime ont déjà mis le seuil entre un oui et tous les autres.

Judgment.classification Judgment.lean 68

Si un oui et un non passent, un oui suffit. S’ils perdent, seulement un oui unanime passe.

Judgment.alternatives Judgment.lean 85

Dans tous les groupes non vides, les deux conditions ne laissent que ces deux façons de décider.

Judgment.some\_rule Judgment.lean 92

Passer chaque fois que quelqu’un dit oui respecte à la fois l’unanimité et la fusion des répétitions. Un vote dans chaque sens passe.

Judgment.all\_rule Judgment.lean 103

Exiger que tout le monde dise oui répond également aux deux exigences. Une voix de chaque côté perd.

Judgment. reversal\_impossible Judgment.lean 114

Nous ne pouvons pas exiger que la réponse globale soit inversée lorsque toutes les réponses individuelles sont inversées et que, dans le même temps, des rapports répétés sont librement fusionnés.

## 71

**Cherchant une personne dans les réponses**

Ici, nous permettons toute question vraie ou fausse sur un objet. Dans "Does at least one hold ?" la liste des alternatives peut avoir n’importe quelle longueur.

Answer.order Answer.lean 18

Des réponses cohérentes à chaque "au moins une" question exigent l’acceptation de tout ce qui découle d’une revendication que nous acceptons.

Answer.pinpoint Answer.lean 33

Accepter "c’est A" et respecter la négation et l’implication. Chaque réponse est alors d’accord avec la question directement sur les propriétés de As.

Answer.identifiable Answer.lean 43

Si un ensemble complet de réponses représente à la fois A et B, ils doivent être le même objet.

Answer.exact\_point Answer.lean 46

En vertu des règles de négation et d’implication, un oui à une question nommant une seule personne équivaut à identifier de manière unique l’individu représenté.

Answer.coverage Answer.lean 54

La cohérence avec la négation et les questions arbitraires "au moins une" oblige un oui à au moins une question sur un seul individu.

Answer.representation Answer.lean 64

Répondre à ces deux exigences sur les réponses équivaut à avoir exactement un objet dont les propriétés sont en accord avec chaque réponse.

Answer.no\_privilege Answer.lean 75

Si nous avons également besoin de chaque renommage pour préserver ces réponses, il doit y avoir exactement un objet. La réciproque est vraie aussi.

Answer.diagonal Answer.lean 89

Attribuez à chaque objet une seule question de oui ou de non. Posez chaque question à son propre objet et inversez la réponse. Cela donne une question manquante dans la liste.

## 72

**Transcription et numérotation interne**

Les quatre premiers résultats étendent les réponses oui ou non à des lectures arbitraires. Les sept suivants vérifient le nombre de questions que nous pouvons mettre dans un tableau qui donne à chaque objet un numéro de question.

Readout.recode\_iff Readout.lean 13

Une façon de relayer les lectures respecte toutes les conversions ultérieures exactement quand chaque point de réception prend toujours sa valeur d’une source fixe.

Readout.reports Readout.lean 26

Une façon de transmettre des réponses oui ou non respecte la négation et chaque question "au moins une" exactement quand elle provient d’un tableau unique de sources.

Readout.extend Readout.lean 39

Une telle règle pour les réponses oui ou non s’étend uniquement à une règle pour tous les types de lectures qui respecte la conversion.

Readout.reverse\_comp Readout.lean 63

Un rapport va de A à B, puis à C. Pour retracer la lecture jusqu’à sa source, commencez par C, revenez à B et terminez par A.

Inside.fixed Inside.lean 13

Posez chaque question à son propre objet et modifiez les réponses selon la même règle. Si la question résultante figure également dans le tableau, la règle doit laisser au moins une réponse inchangée.

Inside.smaller Inside.lean 18

Si une règle modifie chaque réponse, la question que nous construisons à partir des propres entrées de la table en utilisant cette règle doit être manquante.

Inside.two\_answers Inside.lean 24

Avec deux réponses possibles distinctes, un numéro de question par objet ne peut pas couvrir chaque question.

Inside.capacity Inside.lean 35

Compte tenu des objets que nous pouvons numéroter, un tableau interne de ce type peut lister toutes les questions exactement lorsque toutes les réponses possibles sont identiques.

Inside.cannot\_close Inside.lean 44

Supposons qu’un tableau interne liste toutes les questions d’une classe fermée sous négation. La question posée en demandant à chaque entrée son propre numéro ne peut pas non plus appartenir à cette classe.

Inside.self\_allowed Inside.lean 53

Tout le monde peut demander "Est-ce moi ?" La difficulté vient d’essayer d’intégrer toutes les questions possibles dans la table.

Inside.outside Inside.lean 56

Permettez aux questions elles-mêmes de servir d’étiquettes externes et chaque question a une étiquette.

## 73

**Enregistrement de chaque action**

La règle doit s’appliquer à tout système ayant un point de départ et des actions. Une traduction préservant les actions doit préserver le résultat. Dans le code, la dernière action est en tête de liste.

Word.commutes Word.lean 25

Si une traduction préserve ce que chaque action fait, traduire après n’importe quelle séquence d’actions donne également un résultat correspondant.

Word.universal Word.lean 31

Envoyez l’enregistrement vide au point de départ et respectez chaque action. Cela détermine de manière unique comment traduire chaque séquence dans un état.

Word.remembers Word.lean 39

Sur la machine qui n’enregistre que des actions, suivre une séquence à partir d’un enregistrement vide laisse cette séquence dans le fichier.

Word.read Word.lean 44

Si une méthode courante exécute simplement une séquence d’actions, essayer une fois sur l’enregistreur révèle la séquence.

Word.action Word.lean 47

Une règle qui respecte toutes les actions de préservation de la traduction équivaut à effectuer une séquence unique d’actions.

Word.every\_word Word.lean 58

Chaque séquence finie fixée à l’avance fonctionne vraiment de manière cohérente sur toutes les machines.

Word.rename Word.lean 64

Renommer les actions sur l’enregistreur et la séquence résultante suit la renommée entrée par entrée.

Word.only\_silence Word.lean 69

Avec au moins deux types d’action, une règle commune qui respecte les traductions et favorise également aucun nom d’action ne peut exécuter que la séquence vide.

Word.no\_labels Word.lean 82

Quand il n’y a aucun type d’action, la méthode cohérente nous laisse simplement au point de départ.

## 74

**N’importe quel nombre de jours à un rythme fixe**

Les cinq premiers résultats posent la question de savoir si une façon de choisir l’heure peut fonctionner partout. Les cinq suivants fixent une machine et un point de départ. Les lectures ne dépendent que des états complets, mais nous pouvons varier le test.

Policy.clock Policy.lean 13

Essayez une horloge qui compte les nombres naturels. Il révèle le nombre d’étapes fixe unique pour toute règle qui respecte toutes les traductions préservant les étapes.

Policy.all\_numbers Policy.lean 23

Chaque nombre entier non négatif fixe d’étapes répond à cette exigence de cohérence.

Policy.not\_forced Policy.lean 27

Nommez n’importe quel nombre d’étapes. Une autre règle cohérente peut prendre un nombre différent d’étapes.

Policy.double Policy.lean 36

Passez de l’ajout d’un à l’ajout de deux. Commencer à zéro et faire le même nombre de pas donne maintenant le double du résultat.

Policy.neutral\_pace Policy.lean 43

Si même la combinaison de deux étapes en une seule doit préserver le résultat de cette même règle, elle ne peut que renvoyer le point de départ.

Trace.test Trace.lean 20

Un test fixe peut produire un enregistrement complet si et seulement si chaque visite à un état complet donné donne la même réponse.

Trace.unrestricted Trace.lean 30

Un chemin peut supporter n’importe quel enregistrement de lectures exactement quand il visite un état complet différent chaque jour.

Trace.single Trace.lean 43

Compte tenu de la règle et de la trajectoire, les observations antérieures établissent une lecture exactement lorsque nous avons déjà observé l’état pour ce jour-là.

Trace.future Trace.lean 63

Après avoir observé à travers l’emplacement k, nous connaissons toutes les lectures exactement quand l’emplacement suivant revient à un état complet que nous avons vu auparavant.

Trace.reachable\_known Trace.lean 79

Deux tests produisent le même enregistrement complet exactement quand ils s’accordent sur chaque état effectivement visité.

## 75

**Avancer le temps un pas à la fois**

Nous pouvons appliquer la même règle à plusieurs reprises. Une répétition signifie qu’un état complet se produit à nouveau. Un retour au début signifie que l’état est celui de l’emplacement zéro.

Step.add Step.lean 17

Prenez un tronçon de marches puis un autre. On atteint le même point que de prendre leur nombre combiné de pas tout droit depuis le début.

Step.move Step.lean 22

À partir de deux états complets identiques, le même nombre d’étapes supplémentaires donne toujours des résultats identiques.

Step.push Step.lean 26

Une traduction qui conserve une étape conserve également le résultat d’un nombre quelconque d’étapes successives depuis le début.

Step.count Step.lean 32

Commencez à zéro et ajoutez un à chaque fois. La lecture est égale au nombre de pas effectués.

Step.injective Step.lean 37

Si une étape ne fusionne jamais des états distincts, aucun nombre fini d’étapes ne les fusionne non plus.

Step.forward Step.lean 42

Si un état complet se répète, chaque état atteint plus tard le long de ce chemin se répète aussi.

Step.no\_early\_repeat Step.lean 50

Si l’état à l’emplacement k ne revient jamais, ni cet emplacement ni aucun emplacement antérieur ne peut avoir son état récurrent plus tard.

Step.cycle Step.lean 58

Lorsqu’une étape ne fusionne jamais d’états, une répétition n’importe où sur le chemin est équivalente au retour de l’état de départ.

Step.far Step.lean 68

Si l’état de départ revient une fois, il reviendra à nouveau au-delà de n’importe quelle échéance que nous nommons.

Step.rare Step.lean 77

Quand une étape ne fusionne jamais d’états, l’état à un moment choisi ne jamais revenir signifie exactement que l’ensemble du chemin est exempt de répétitions.

## 76

**Apparaissant à nouveau et disparaissant à nouveau**

Commencez par oui, puis par non de l’emplacement 1 à l’emplacement k. Chaque fois qu’un résultat exige que l’enregistrement soit possible, laissez cette condition explicite.

Again.earliest Again.lean 24

Avec un oui initial et k pas de réponses dans une rangée, aucun de ces k emplacements ne peut avoir l’état de départ.

Again.minimal Again.lean 31

Tant que l’état de départ reste à l’écart pendant l’interruption, dire oui seulement à l’état de début reproduit l’enregistrement.

Again.admissible Again.lean 33

Un "oui" initial suivi de k "non" est possible exactement lorsque la machine évite l’état de départ pendant cette étirement.

Again.at\_time Again.lean 38

Compte tenu de ce dossier, chaque test autorisé dit oui à un moment particulier exactement quand la machine est de retour à l’état de départ alors.

Again.infinitely Again.lean 47

Si l’état de départ donne un oui et se répète, il y aura un oui plus tard, peu importe combien de temps nous attendons.

Again.weak Again.lean 52

Compte tenu d’un éventuel enregistrement d’interruption, chaque essai autorisé doit dire oui à nouveau exactement lorsque l’état de départ se reproduit.

Again.often\_iff Again.lean 60

Dans la même hypothèse, les conditions garantissant un autre oui garantissent également un oui ultérieur au-delà de toute échéance.

Again.after\_loss Again.lean 65

Chaque test qui commence par oui et ne donne aucune étape plus tard doit dire oui à nouveau exactement lorsque l’état de départ se reproduit.

Again.relapse Again.lean 75

Si l’interruption dure au moins un créneau et que l’état de départ se répète, aucune réponse ne se répète après chaque échéance.

Again.incompatible Again.lean 85

Si un non peut se produire au-delà de chaque échéance, il n’y a pas de temps à partir duquel la réponse reste oui pour toujours.

Again.no\_law Again.lean 90

Une règle et une éventuelle interruption de la longueur positive ne suffisent pas à forcer chaque test fixe à dire oui pour toujours.

Again.split Again.lean 97

Soit tous les tests autorisés disent oui à plusieurs reprises sans rester oui ou certains tests autorisés ne disent jamais oui à nouveau.

## 77

**L’état au dernier jour de l’interruption**

Lisez non à partir de la fente 1 jusqu’à la fente k et oui pour toujours après. Pour k positif l’état au dernier no détermine si cette lecture est possible.

Restoration.unpack Restoration.lean 14

Un calendrier qui commence par "oui", s’interrompt sur plusieurs créneaux et reste "oui" a à la fois une interruption et une continuité éventuelle.

Restoration.forbid Restoration.lean 21

Si un oui permanent suit finalement l’interruption, l’état complet de son emplacement final ne peut jamais revenir.

Restoration.optimistic Restoration.lean 32

Si ce dernier état ne revient jamais, excluez tous les états visités pendant l’interruption. Ensuite chaque slot à partir du suivant donne oui.

Restoration.pessimistic Restoration.lean 44

Sous la même condition, laissant seulement l’état de départ compter comme oui donne un calendrier avec un seul oui à l’emplacement zéro.

Restoration.criterion Restoration.lean 54

Après au moins un "non" consécutif, un rétablissement permanent est possible le jour précis où l’état final de l’interruption ne se reproduit jamais.

Restoration.eventual Restoration.lean 60

Si une lecture se rétablit définitivement après l’interruption, il y a une lecture qui se rétablit de façon permanente dès que l’interruption se termine.

Restoration.alternatives Restoration.lean 67

Chaque fois qu’une récupération permanente est possible, la même règle permet également une autre lecture qui ne dit plus jamais oui après l’interruption.

Restoration. never\_compelled Restoration.lean 76

Compte tenu d’une interruption possible, la règle à elle seule ne peut pas faire en sorte que chaque lecture soit récupérée de manière permanente immédiatement après.

Restoration.all\_lengths Restoration.lean 81

Si une étape ne fusionne jamais d’états et qu’un enregistrement de récupération permanente après une interruption positive est possible, alors chaque enregistrement est possible.

Restoration.shorter Restoration.lean 85

Si une récupération permanente est possible après une interruption plus longue, une lecture différente peut également produire une interruption plus courte.

Restoration.boundary Restoration.lean 89

Avec une interruption de longueur zéro, un seul point stationnaire peut donner un oui permanent. Nous n’avons plus besoin du dernier État pour rester à l’écart.

## 78

**Compter les états complets**

Ne compter que les états distincts réellement accessibles à partir du point de départ choisi. Des lectures identiques peuvent provenir d’états différents et de jours différents.

Size.count\_bound Size.lean 14

Une liste contenant une séquence d’états distincts doit être au moins aussi longue que cette séquence.

Size.segment Size.lean 28

Si les états d’un tronçon d’un chemin sont tous distincts, toute limite supérieure du compte pour l’ensemble du chemin doit être au moins égale à la longueur de ce tronçon.

Size.grow Size.lean 35

Une limite supérieure valide sur le nombre d’états reste valide si nous l’augmentons.

Size.collision Size.lean 39

Si au plus n états sont atteignables, au moins deux emplacements de zéro à n partagent déjà un état.

Size.forced\_cycle Size.lean 47

Avec un nombre fini d’états atteignables et aucune fusion en une seule étape, l’état de départ doit se reproduire.

Size.two\_signs Size.lean 51

Dans un tel système fini, une fois qu’un oui cède la place à un non, les deux lectures se répètent au-delà de toute date future.

Size.minimum Size.lean 57

La récupération permanente après une interruption de k slots consécutifs nécessite au moins k plus 2 états complets.

Size.merging Size.lean 61

Si un nombre fini d’états atteignables produit une récupération permanente, la fonction d’étape ne peut pas être un à un sur tout l’espace d’état.

Size.autonomous\_cover Size.lean 68

Si l’emplacement j répète un état antérieur, aucun nouvel état n’apparaîtra par la suite. Nous voyons au plus j états en tout.

Size.exact\_cap Size.lean 81

Une limite de n couvre tous les états accessibles si et seulement si un état se répète déjà dans les premiers n plus 1 emplacements.

## 79

**Qu’est-ce qu’un échantillon limité peut nous dire sur l’avenir ?**

Laissons k compter les réponses non consécutives et m les réponses oui consécutives que nous avons vues par la suite. À moins de dire le contraire, nous avons déjà vu au moins un oui après l’interruption.

Window.from\_forever Window.lean 15

Si la réponse initiale est oui et que tous les créneaux après l’interruption donnent oui, le calendrier entier répond au modèle cible.

Window.across Window.lean 27

Une fois que nous avons vu une récupération, l’état complet à n’importe quelle fente de l’interruption diffère de chaque état ultérieur de l’échantillon.

Window.loop Window.lean 42

Si un état complet se répète pendant la série de réponses "oui" après la récupération, la réponse reste "oui" pour toujours.

Window.cost Window.lean 58

Après k réponses non consécutives suivies de m réponses oui consécutives, un non ultérieur nécessite au moins k plus m états complets.

Window.guarantee Window.lean 66

Compte tenu d’une période positive de récupération observée, une limite supérieure strictement inférieure à k plus m garantit une récupération permanente.

Window.universal Window.lean 70

Cette inégalité stricte fonctionne pour chaque machine que nous avons définie. Nous n’avons besoin d’aucun schéma de câblage pour une machine en particulier.

Window.three\_observations Window.lean 73

Avec au plus quatre états, deux jours de non suivis d’un oui du troisième au cinquième jour garantissent un oui pour toujours.

## 80

**Un cadran tournant et un compteur qui s’arrête**

Un exemple redevient sombre juste après la fin de l’échantillon. L’autre reste allumé par la suite. Ils montrent les limites pour combien de temps nous devons regarder et combien d’états nous avons besoin pour produire le disque.

Wheel.position Wheel.lean 14

Le cadran avance une position à la fois. Divisez le nombre total de pas par le nombre de positions et le reste nous dit où nous en sommes.

Wheel.wheel\_size Wheel.lean 21

Un cadran avec un nombre positif de positions les visite tous. Toute bordure qui le recouvre doit être au moins égale au nombre de positions.

Wheel.sample Wheel.lean 32

Un cadran avec seulement k plus m positions peut donner un oui initial, puis k pas de réponses suivies par m oui réponses.

Wheel.fails\_next Wheel.lean 48

Dès le lendemain du dernier "oui" connu, ce cadran revient à "non".

Wheel.sharp Wheel.lean 54

Pour k et m positifs, l’échantillon garantit oui dès lors pour toutes les machines autorisées exactement lorsque la limite supérieure est inférieure à k plus m.

Wheel.stops Wheel.lean 64

Un compteur différent avance d’une position à la fois et s’arrête à jamais à la position k plus 1.

Wheel.lasts Wheel.lean 71

Ce compteur d’arrêt produit l’enregistrement complet d’exactement k emplacements sombres suivis de oui pour toujours.

Wheel.hold\_size Wheel.lean 78

Commencer à zéro et s’arrêter à la fin prend juste k plus 2 états pour l’ensemble du chemin.

Wheel.attainable Wheel.lean 81

Avec au moins une fente sombre, il y a un exemple de récupération permanente exactement quand nous permettons au moins k plus 2 états.

Wheel.twin Wheel.lean 88

Le cadran et le compteur d’arrêt s’accordent à chaque fente jusqu’à la fin des observations. Dans la fente suivante, l’une s’assombrit et l’autre reste allumée.

Wheel.threshold Wheel.lean 104

Avec une limite de quatre états, oui sur les jours trois et quatre tombe court. Voir oui jusqu’au cinquième jour suffit.

Pages · [1–40](book-3-1.md#1) · [41–80](book-3-2.md#41) · [81–92](book-3-3.md#81)

[Suivant · 81](book-3-3.md#81)

[Guide de lecture](README.md) · [Lire ensemble (5)](lessons.md) · [Les passages de la Bible (66)](scripture.md) · [Questions bibliques (265)](questions.md) · [Prémisses (144)](premises.md) · [Conclusions (49)](claims.md)
