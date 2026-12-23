# Analyse du projet — Filoha Simulator

Date d'analyse : 23/12/2026 — branche `arena/2a013378-filoha-simulator`, commit `d112578`.
Version déclarée : 0.1.0 (prototype). Mission active : M01, non validée.
Base : lecture complète du code (132 lignes GDScript, 1 scène) et de la documentation (~600 lignes).

## 1. Vue d'ensemble

Jeu de gestion nationale pour Android, Godot 4 + GDScript, rendu Compatibility, 3D isométrique
stylisée générée par code, hors ligne, français d'abord. Le périmètre visé est **mondial**
(Madagascar est un pays possible parmi d'autres), avec des systèmes complets : carte interactive,
chaînes de production, population, gouvernement, événements, commerce, diplomatie et progression.

**État réel :** un prototype minimal jouable en théorie (scène 3D, revenu passif, 4 fermes maximum,
sauvegarde locale) entouré d'une documentation de conception très développée. Aucun test Godot
ni export Android n'a été attesté. Le dépôt ne contient qu'un seul commit.

## 2. Ce qui existe réellement (audit du code)

### 2.1 `scripts/main.gd` — 132 lignes, monolithique

Tout le jeu est dans un seul script `Node3D` : simulation, rendu 3D, interface et sauvegarde.

| Aspect | Observation |
|---|---|
| État | `treasury` (1000), `population` (100), `farms` (0), `elapsed` — 4 variables globales |
| Boucle | `_process(delta)` accumule le temps réel ; +1 seconde → revenu `2 + farms * 3` |
| Monde | `box_at()` génère des cubes : sol, chemins, maison, marché, arbres (12) — tout procédural |
| Caméra | Orthogonale fixe (position 15, 18, 15, `size = 21`), aucune interaction |
| Interface | Construite en code, positions absolues pour 720×1280 : titre, HUD, bouton ferme, bouton sauvegarde |
| Fermes | `draw_farm()` place 4 positions fixes (2×2) ; limite de 4 respectée |
| Sauvegarde | `ConfigFile` → `user://save.cfg`, 3 clés (`treasury`, `population`, `farms`) |

### 2.2 `project.godot` / `scenes/main.tscn`

Configuration correcte pour le prototype : scène principale `main.tscn`, viewport 720×1280,
orientation portrait (`handheld/orientation=1`), stretch `canvas_items`, rendu
`gl_compatibility`. La scène n'est qu'un `Node3D` avec le script attaché.

### 2.3 Défauts et fragilités relevés par lecture du code (non confirmés par exécution)

1. **Refus silencieux** — `build_farm()` retourne sans rien afficher si trésor < 100 ou 4 fermes
   atteintes. Le CDC et GAMEPLAY exigent d'expliquer le refus.
2. **Sauvegarde non versionnée** — pas de champ `version`, pas de copie de secours, pas de
   sauvegarde automatique à la sortie (`NOTIFICATION_WILL_QUIT`) ni périodique. La sauvegarde n'a
   lieu qu'au clic ou à la construction d'une ferme.
3. **Chargement peu défensif** — `farms` est borné (0–4) mais `treasury` et `population` sont
   restaurés sans contrôle (valeur corrompue ou négative possible).
4. **Pas de pas fixe** — le revenu dépend du temps réel accumulé via `delta`, sans pause ni
   vitesses réglables, contrairement à ECONOMIE §10. Le calcul est néanmoins correct
   (reste fractionnaire conservé).
5. **UI rigide** — aucun `Control` conteneur, aucun anchor, aucune taille adaptative : l'interface
   est calée en pixels sur 720×1280 et ne s'adaptera pas proprement aux autres écrans.
6. **Monolithe** — le CDC §10/11 et STRUCTURE_DE_TRAVAIL exigent la séparation
   simulation / rendu / UI / données / persistance. Le prototype actuel les mélange tous.
7. **Matériaux recréés à chaque appel** — `box_at()` crée une `StandardMaterial3D` par boîte
   (acceptable en prototype, à mutualiser ensuite).
8. **Absences** — pas de `config/version` dans `project.godot`, pas d'icône du projet
   (`icon.svg`), pas de `.gitignore` (risque de versionner `.godot/` et `*.import`),
   pas de dossier `tests/`, pas de CI.

Godot n'étant pas installé dans l'environnement d'analyse, **aucun de ces points n'a été
exécuté ni vérifié en moteur** : il s'agit de lecture de code, pas de tests.

## 3. Documentation — la partie la plus aboutie

Huit documents cohérents entre eux : CDC (1.0.1), GAMEPLAY, ECONOMIE_ET_EQUILIBRAGE,
STRUCTURE_DE_TRAVAIL, ROADMAP, ETAT_PROJET, TASKS, MATRICE_CONFORMITE, plus BUG_TRACKER,
DECISIONS, TEST_REPORT et CHANGELOG.

Forces notables :

- **Honnêteté de statut** : rien n'est déclaré livré sans preuve ; les systèmes spécifiés ne sont
  jamais présentés comme implémentés ; les valeurs chiffrées de la conception sont explicitement
  « illustratives, non définitives ».
- **Cohérence** : la même vision (module à la fois, validation explicite, pas de bouton factice,
  données centralisées, stocks non négatifs, simulation déterministe) se retrouve dans tous les
  documents.
- **Règles économiques solides** : conservation des stocks, production limitée par le facteur
  le plus contraignant, fiscalité bornée, tests d'équilibrage obligatoires.
- **Processus de travail** bien défini (cycle obligatoire par module, critères de passage).

Lacunes documentaires :

- Aucun équilibrage chiffré, aucune maquette de l'écran principal, aucun schéma de données
  bâtiment/pays, aucune liste de pays jouables, aucune décision sur la monnaie, l'époque ou
  les gains hors ligne.
- L'orientation portrait est appliquée dans `project.godot` mais reste « à confirmer » dans le CDC.

## 4. Écart majeur : documentation ≫ code

C'est l'écart central du projet, et il est **assumé** : la documentation décrit un jeu complet
alors que le code n'implémente que ~5 % de la vision (revenu passif + 4 fermes). La doc le
reconnaît partout (ETAT_PROJET, MATRICE_CONFORMITE, TEST_REPORT). Le risque n'est donc pas
l'illusion de progression, mais :

- **Le socle M01 n'a jamais été audité en moteur** : si le prototype ne démarre pas ou si la
  sauvegarde est défaillante, toute la feuille de route repose sur un socle non vérifié.
- **L'architecture cible** (`scripts/simulation/`, `scripts/ui/`, `data/`, `tests/`) n'existe pas
  encore ; le script monolithique actuel devra être refactorisé dès M02.

## 5. Points forts

- Direction claire et modérée : hors ligne, solo, sans combat, sans monétisation décidée —
  périmètre maîtrisable.
- 3D entièrement procédurale : pas de dépendance à des assets externes, démarrage rapide.
- Sauvegarde locale simple et fonctionnelle en principe ; limite des fermes et coût correctement
  codés dans le code lu.
- Traçabilité documentaire exemplaire pour un projet de cette taille (un seul commit, 104 Ko).

## 6. Risques

| Risque | Gravité | Traitement attendu |
|---|---|---|
| Socle jamais testé en moteur | Bloquant | M01 : lancer sous Godot 4.3+, relever les erreurs |
| Sauvegarde non versionnée | Moyen | Ajouter `version` + sauvegarde à la sortie avant M02 |
| Architecture monolithique | Moyen | Refactoriser par modules au fil des jalons 0.2–0.3 |
| Aucun équilibrage | Moyen | Définir et tester les valeurs avant 0.3 |
| Pas de `.gitignore` / icône / version | Faible | Ajouter lors de M01 |

## 7. Recommandations prioritaires (mission M01)

1. **Exécuter** : installer Godot 4.3+, lancer le projet, vérifier V01 (démarrage), V02 (coûts,
   revenus, limite), V03 (fermeture/reprise) et consigner les résultats dans TEST_REPORT.
2. **Corriger dans le périmètre du socle** : feedback visuel en cas de refus de construction,
   sauvegarde versionnée et automatique à la sortie, bornage de `treasury`/`population` au
   chargement.
3. **Hygiène du dépôt** : `.gitignore` (`.godot/`, `*.import`, exports), `icon.svg`,
   `config/version = "0.1.0"`.
4. **Ne pas démarrer M02** (carte et construction) avant validation explicite de M01, conformément
   à STRUCTURE_DE_TRAVAIL §7.

## 8. Synthèse

Projet à l'état **« conception solide, prototype non audité »**. La documentation est le livrable
le plus mature et elle est d'une honnêteté rare. Le code est un squelette cohérent mais non
vérifié, qui ne couvre qu'une petite fraction du jeu visé. La prochaine valeur ajoutée ne vient
ni de nouveaux documents ni de M02, mais de l'audit technique de M01 : faire tourner le socle,
prouver la sauvegarde, corriger les défauts relevés ci-dessus.
