# Projet M2 — Tests de non-régression CTL pour IMITATOR 3.4.1

**2026-2027**

## 1. Contexte et objectif

Vous allez écrire **à la main 50 tests de non-régression** pour le model checker [IMITATOR](https://www.imitator.fr/) (version 3.4.1), portant sur **au moins 20 automates différents**. Un test est un couple (automate, formule CTL) accompagné du **verdict attendu** (`True` ou `False`), que vous aurez établi vous-mêmes, à la main.

IMITATOR est un outil de recherche, développé principalement pour des modèles temporisés et paramétrés. Ses algorithmes CTL (AF, AU, EG, EU, etc.) sont récents (version 3.4.1, 2026) et **ont été peu testés sur des automates « classiques »**, sans horloges ni paramètres. Votre travail sert donc réellement à le débuguer : il est tout à fait possible que vous trouviez un vrai bug.

Projet en **binôme**, à la maison. Vous n'avez besoin que de ce que vous connaissez déjà : automates finis, produit synchronisé, et CTL.

## 2. Le sous-ensemble d'IMITATOR à utiliser

Vous travaillez uniquement avec des **automates finis étendus par des variables entières et booléennes**, et des formules **CTL non imbriquées**. Un état du système est un couple (location de chaque automate, valeur de chaque variable). Un modèle vérifie φ si son état initial vérifie φ, avec la sémantique CTL du cours (chemins infinis).

### 2.1 Règles obligatoires sur les modèles

1. **Aucune horloge, aucun paramètre.** La section `var` ne déclare que des variables `int` et `bool` (éventuellement aucune).
2. **Toutes les locations sont déclarées `urgent loc`**, avec `invariant True`. Sans le mot-clé `urgent`, IMITATOR considère qu'on peut rester indéfiniment dans une location : par exemple `AF p` serait alors faux dès que `p` est faux dans l'état initial. Avec `urgent`, on retrouve exactement la sémantique des automates du cours.
3. **Pas de blocage (deadlock).** Depuis tout état accessible, au moins une transition doit être franchissable (gardes comprises). Astuce : ajoutez une boucle sur les locations « finales ».
4. **Espace d'états fini.** Bornez vos compteurs (par des gardes ou des remises à zéro), sinon l'analyse peut ne pas terminer.

### 2.2 Le fragment CTL accepté par IMITATOR

IMITATOR n'accepte qu'un **petit sous-ensemble de CTL : un seul opérateur temporel, en tête de formule, jamais imbriqué.** `AG (EF p)`, `EF (AG p)` ou `not EF p` sont donc **interdits**. En revanche, les arguments de l'opérateur sont des **combinaisons booléennes arbitraires de propositions atomiques**, imbrications comprises : `AG ((p & not q) => (r | s))` est autorisé. **`EX` et `AX` n'existent pas** dans IMITATOR.

| Formule CTL | Syntaxe IMITATOR |
| --- | --- |
| EF p | `EF (p)` |
| AG p | `AG (p)` |
| AG ¬p | `AG (not p)` ou `AGnot (p)` |
| AF p | `AF (p)` |
| EG p | `EG (p)` |
| E \[p U q\] | `E (p) U (q)` |
| A \[p U q\] | `A (p) U (q)` |

Propositions atomiques et connecteurs utilisables dans `p`, `q` :

- location : `loc[mon_automate] = l1`, `loc[mon_automate] <> l2` ;
- variables entières : `i = 2`, `i <> 0`, `i <= 3`, `i > j + 1`, `i in [1, 3]` ;
- variables booléennes : `b`, `not(b)` ; constantes `True`, `False` ;
- connecteurs : `not`, `&` (ou `&&`, `and`), `|` (ou `||`, `or`), `=>`, parenthèses.

## 3. Syntaxe des modèles et des propriétés

Un test tient en deux fichiers : un modèle `.imi` et une propriété `.imiprop`. Les commentaires s'écrivent `(* ... *)`.

### 3.1 Squelette d'un modèle (deux automates synchronisés)

```
var
  n : int;

automaton P
actions: go;

urgent loc idle: invariant True
  when True sync go goto busy;

urgent loc busy: invariant True
  when n < 2 do {n <- n + 1} goto busy;
  when n = 2 do {n <- 0} goto idle;
end

automaton Q
actions: go;

urgent loc waiting: invariant True
  when True sync go goto waiting;
end

init <- {
  discrete =
    loc[P] <- idle,
    loc[Q] <- waiting,
    n <- 0
  ;
  continuous = True;
}

end
```

- Une transition s'écrit `when <garde> [sync <action>] [do {<affectations>}] goto <location>;`. La garde est une expression booléenne sur les variables (`True` si aucune).
- **Produit synchronisé :** une transition `sync a` est franchie simultanément par tous les automates qui déclarent `a` dans leur ligne `actions:`. Une transition sans `sync` est locale (entrelacement).
- Les variables sont globales. Toutes les variables et la location de chaque automate doivent être initialisées dans `init`. Dans un modèle sans horloge, on écrit `continuous = True;`.
- Les affectations d'un `do {...}` sont **exécutées séquentiellement**, dans l'ordre : `do {i <- i + 1, j <- i}` donne à `j` la *nouvelle* valeur de `i`.
- **Noms réservés.** Certains mots ne peuvent pas servir de nom d'automate, de location ou de variable. Dans les modèles : `wait`, `init`, `loc`, `step`, `begin`, `end`, `done`, `stop`, `if`, `then`, `else`, `for`, `to`, `from`, `return`… Dans les propriétés : `A`, `E`, `U`, `R`, `W`, `AF`, `AG`, `EF`, `EG`, `always`, `before`, `next`, `once`, `step`, `within`… En cas d'erreur de syntaxe inexpliquée, renommez.

### 3.2 Fichier de propriété

Un fichier `.imiprop` contient **une seule** ligne :

```
property <- #synth AF (loc[P] = busy & n = 2);
```

Toujours `#synth`. Le modèle n'ayant pas de paramètre, IMITATOR répond simplement `True` (la formule est vraie dans l'état initial) ou `False`.

### 3.3 Lancer IMITATOR

Installation : voir le [dépôt GitHub](https://github.com/imitator-model-checker/imitator) (binaire Linux, image Docker `imitator/imitator`, ou compilation). Puis :

```
imitator modele.imi propriete.imiprop -no-var-autoremove
```

Le verdict est écrit dans le fichier `modele.res`, entre les lignes `BEGIN CONSTRAINT` et `END CONSTRAINT`. L'option `-output-prefix chemin/nom` change le nom de ce fichier (`chemin/nom.res`).

#### Visualiser le modèle graphiquement

```
imitator modele.imi -imi2PDF
```

Crée le fichier `modele-exemple-pta.pdf` (nécessite l'utilitaire `dot`).


## 4. Deux exemples de tests

Un test **positif** a pour verdict attendu `True`, un test **négatif** a pour verdict attendu `False`.

### 4.1 Test positif (avec une variable entière et une booléenne)

Un compteur `i` va de 0 à 2 en inversant `b` à chaque incrément, puis repasse par `l1` et recommence. Modèle `exemple1.imi` :

```
var
  i : int;
  b : bool;

automaton compteur
actions: ;

urgent loc l0: invariant True
  when i < 2 do {i <- i + 1, b <- not(b)} goto l0;
  when i = 2 goto l1;

urgent loc l1: invariant True
  when True do {i <- 0} goto l0;
end

init <- {
  discrete =
    loc[compteur] <- l0,
    i <- 0,
    b <- False
  ;
  continuous = True;
}

end
```

Propriété `exemple1.imiprop` : « `b` n'est vrai que dans l0 avec i = 1 ».

```
property <- #synth AG (b => (loc[compteur] = l0 & i = 1));
```

**Verdict attendu : `True`.** Justification : les états accessibles sont exactement (l0, 0, F) → (l0, 1, T) → (l0, 2, F) → (l1, 2, F) → (l0, 0, F), un cycle sans blocage. Le seul état où `b` est vrai est (l0, 1, T).

### 4.2 Test négatif

Depuis `s0`, on peut aller en `s1` (qui ramène en `s0`) ou en `s2` (qui boucle). Modèle `exemple2.imi` :

```
var

automaton A1
actions: ;

urgent loc s0: invariant True
  when True goto s1;
  when True goto s2;

urgent loc s1: invariant True
  when True goto s0;

urgent loc s2: invariant True
  when True goto s2;
end

init <- {
  discrete =
    loc[A1] <- s0
  ;
  continuous = True;
}

end
```

Propriété `exemple2.imiprop` : « on atteint forcément `s2` ».

```
property <- #synth AF (loc[A1] = s2);
```

**Verdict attendu : `False`.** Contre-exemple : le chemin infini s0 s1 s0 s1 … n'atteint jamais `s2`. (En revanche `EF (loc[A1] = s2)` est vrai : c'est un bon test positif « jumeau ».)

## 5. Travail demandé

Vous fournissez **50 tests** (couples modèle + propriété) sur **au moins 20 modèles différents**, chacun avec son verdict attendu et une courte justification si possible. Les modèles peuvent être petits (3 ou 4 locations suffisent) et être de petites variations les uns des autres (une transition, une garde ou une valeur initiale qui change).

### 5.1 Couverture minimale

- Chacun des opérateurs **EF, AG, AF, EG, EU, AU** apparaît dans au moins 5 tests (`AGnot` compte comme AG).
- Au moins **15 tests positifs** (`True`) et au moins **15 tests négatifs** (`False`).
- Au moins 5 modèles avec une variable `int`, au moins 5 avec une variable `bool`.
- Au moins 3 modèles composés de **2 automates ou plus synchronisés** par une action.
- Au moins 10 tests dont les arguments sont des combinaisons booléennes imbriquées (avec `not`, `=>`, parenthèses…).

### 5.2 Règles sur le verdict attendu

- Le verdict attendu est **la bonne réponse mathématique**, selon la sémantique CTL du cours, **pas ce que répond IMITATOR**. Vous l'établissez à la main, avant de lancer l'outil.
- La justification tient en 1 à 3 lignes : un chemin témoin, un contre-exemple, ou un argument sur l'ensemble des états accessibles.
- Si IMITATOR n'est pas d'accord avec vous, revérifiez votre raisonnement. Si vous avez raison, **gardez le test avec le bon verdict** : c'est un bug candidat (section 7).
- Chaque modèle respecte les règles de la section 2.1, et chaque test doit être analysé sans erreur de syntaxe en moins de 10 secondes.

Privilégiez des tests **qui discriminent** : des paires de formules proches avec des verdicts opposés (EF/AF, EG/AG, EU/AU), ou un même couple de formules sur deux variantes d'un modèle.

### 5.3 Contact

Il vous est possible de contacter l'enseignant au cours du projet, notamment  pour vérification de l'existence d'un bug supposé.

## 6. Rendu

Une archive `NOM1_NOM2.zip` qui contient un dossier `NOM1_NOM2/` organisé exactement ainsi :

```
NOM1_NOM2/
├── README.md        noms du binôme, temps passé, commentaires libres
├── tests.csv        la liste des 50 tests
├── modeles/         M01.imi, M02.imi, … (au moins 20)
├── proprietes/      T01.imiprop, T02.imiprop, … (une propriété par fichier)
└── BUGS.md          seulement si vous pensez avoir trouvé un bug (section 7)
```

**`README.md`** contient : les noms et prénoms des deux membres du binôme, le temps passé (approximatif), le choix de vos tests (ce que vous avez essayé de vérifier, sans détailler test par test non plus), et des commentaires libres (difficultés, remarques sur l'outil, sur le sujet…).

**`tests.csv`** : une ligne d'en-tête puis une ligne par test (50 lignes de test), séparateur `;` (donc pas de `;` dans la justification). Les lignes qui commencent par `#` sont des commentaires, ignorées par le script. Le modèle et la propriété sont donnés sans extension. Les deux exemples de la section 4 donneraient :

```
modele;propriete;attendu;justification
M01;T01;True;seul etat avec b vrai : (l0, i=1)
M02;T02;False;contre-exemple s0 s1 s0 s1 ...
```

La ligne `M03;T07;…` utilise donc `modeles/M03.imi` et `proprietes/T07.imiprop`. Un même modèle sert en général à plusieurs tests. Inversement, rien ne vous empêche d'utiliser la même propriété sur plusieurs variantes d'un même modèle : il peut donc y avoir moins de 50 fichiers de propriétés, ce sont les 50 lignes de `tests.csv` qui comptent.

**Vérification avant de rendre.** Le script `run_tests.sh` (fourni) lance tous vos tests et compare chaque résultat d'IMITATOR au verdict attendu :

```
./run_tests.sh NOM1_NOM2
# ou, si imitator n'est pas dans le PATH :
IMITATOR=/chemin/vers/imitator ./run_tests.sh NOM1_NOM2
```

Il affiche `OK`, `DIFF` (désaccord avec IMITATOR), `ERREUR` (pas de verdict : syntaxe, timeout, fichier manquant) ou `REGLE` (horloge, paramètre ou location non urgente), puis un bilan. **Aucune ligne `ERREUR` ni `REGLE` ne doit rester.** Une ligne `DIFF` est acceptée si elle est documentée dans `BUGS.md`.

## 7. Trouver un bug, évaluation

**Trouver un vrai bug dans IMITATOR est possible, et cela fera monter significativement la note.** Un bug, c'est un test (modèle respectant la section 2.1 + propriété) pour lequel IMITATOR répond un verdict faux, une erreur inattendue, ou ne termine pas sur un modèle fini minuscule à variables bornées.

Pour chaque bug candidat, `BUGS.md` contient :

1. le modèle et la propriété, **réduits au plus petit exemple** qui montre encore le problème ;
2. le verdict attendu et sa justification rigoureuse (chemin témoin ou contre-exemple, liste des états accessibles) ;
3. ce que répond IMITATOR, la commande exacte et la sortie de `imitator -version`.

Quelques pistes :

- les **dualités** : AG p et EF (not p) doivent avoir des verdicts opposés, de même EG p et AF (not p) ;
- les cas limites : formule vraie dès l'état initial, `True` ou `False` en argument, `A (p) U (q)` avec `q` vrai initialement, cycles, états atteints par plusieurs chemins ;
- les produits de 3 automates, les affectations séquentielles, les gardes sur plusieurs variables.

**Évaluation.** Correction des verdicts et des justifications, respect des contraintes, intérêt et variété des tests, propreté du rendu (le script doit passer sans `ERREUR` ni `REGLE`), et bonus pour tout bug réel documenté.

> **NB (hors programme, par curiosité).** IMITATOR est conçu pour les *automates temporisés paramétrés* : horloges, paramètres, et logique temporisée TCTL (par exemple `AF_[2, 5] (p)`). Tout cela est hors sujet, et un test qui l'utilise ne compte pas. IMITATOR accepte aussi les opérateurs W (weak until : `E (p) W (q)`, `A (p) W (q)`) et R (release : `E (p) R (q)`, `A (p) R (q)`), avec p W q ≡ (p U q) ∨ G p et p R q ≡ q W (p ∧ q). Vous pouvez en ajouter parmi vos tests. Enfin, la sémantique des états bloquants (deadlocks) suit les chemins finis maximaux, différente de celle du cours : c'est pourquoi la règle 3 les interdit.
