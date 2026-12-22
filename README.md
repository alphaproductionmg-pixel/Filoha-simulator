# FILOHA Simulator

Jeu de gestion nationale des pays du monde pour Android, développé avec Godot 4 et GDScript. Univers 3D isométrique stylisé original, généré par code. Madagascar n'est pas le seul pays prévu. Le développement se fait d'abord en français ; les autres langues seront ajoutées après les étapes finales. Priorité : gameplay vivant et interactif, contexte historique facultatif. Fonctionnement hors ligne prévu. La sélection et les données des pays restent à développer et à valider.

## État actuel — 0.1.0 (prototype déclaré)

**Mission active : M01 — audit et correction du socle. Non validée.**

Fonctionnalités déclarées : scène 3D et caméra orthographique, trésor et population initiale, revenu passif, construction de quatre fermes maximum, sauvegarde locale et restauration, interface verticale en français.

Ces éléments restent à auditer et à tester. Aucun test Godot ni export Android n'est attesté à ce stade. Le jeu complet n'est pas encore disponible. Les systèmes décrits dans les spécifications de gameplay sont des objectifs de conception, pas des fonctionnalités déjà livrées.

## Documentation de référence

- [Cahier des charges](docs/CAHIER_DES_CHARGES.md) — périmètre et exigences.
- [Gameplay](docs/GAMEPLAY.md) — boucle de jeu, bâtiments, ressources, population, gouvernement, événements, commerce et progression.
- [Économie et équilibrage](docs/ECONOMIE_ET_EQUILIBRAGE.md) — flux, production, consommation, budget et tests économiques.
- [Structure de travail](docs/STRUCTURE_DE_TRAVAIL.md) — ordre des modules et règles de validation.
- [État du projet](docs/ETAT_PROJET.md) — avancement déclaré.
- [Feuille de route](docs/ROADMAP.md) — jalons indicatifs.
- [Tâches](docs/TASKS.md) — mission active et suivi.
- [Matrice de conformité](docs/MATRICE_CONFORMITE.md) — exigences et validation.
- [Rapport de tests](docs/TEST_REPORT.md) — résultats et limites.
- [Registre des défauts](docs/BUG_TRACKER.md) — anomalies et points à vérifier.
- [Journal des décisions](docs/DECISIONS.md) — décisions et questions ouvertes.
- [Changelog](CHANGELOG.md) — historique des versions.

## Lancer le prototype

Ouvrir `project.godot` dans Godot 4.3 ou ultérieur, puis lancer le projet (F5). Pour Android, installer les modèles d'export Godot et configurer le SDK Android dans l'éditeur. L'export et le fonctionnement sur appareil restent à vérifier.

## Organisation et principes

Le projet cible Godot 4, GDScript et le rendu Compatibility. La simulation, le rendu, l'interface, les données et la sauvegarde doivent rester séparés ; l'architecture existante doit encore être auditée.

- Développer et valider un module complet à la fois.
- Aucun bouton factice ni fonctionnalité annoncée terminée sans preuve.
- Présenter les aperçus visuels avant une refonte.
- Documenter les tests réellement exécutés, les défauts et les limites.
- Mettre à jour version, changelog et suivi à chaque mission.
- Attendre la validation explicite de M01 avant de commencer M02 (carte et construction).
- Préserver le dépôt Filoha original : travailler dans ce dépôt autonome uniquement.

## Feuille de route indicative

0.1 : socle ; 0.2 : carte et construction ; 0.3 : économie et population ; 0.4 : services et gouvernement ; 0.5 : diplomatie et événements ; 0.6 : progression et paramètres ; 0.7 : finition graphique ; 0.9 : optimisation Android ; 1.0 : validation et livraison.

Les numéros sont indicatifs. Aucun jalon futur n'est considéré livré par sa seule présence dans cette liste. Les décisions ouvertes (dont licence, publication et monétisation) restent à valider ; voir le journal des décisions.
