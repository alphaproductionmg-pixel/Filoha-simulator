# Changelog
Les versions décrivent les changements ; les validations sont suivies séparément.

## 0.1.0 — Prototype initial (déclaré)
- Scène 3D, caméra orthographique, trésorerie et population initiale.
- Revenu passif, construction de quatre fermes maximum, sauvegarde locale.
- Interface verticale française.
- Tests Godot et export Android non attestés ; socle à auditer.

## Documentation de suivi — 22/12/2026
- Initialisation de l'état, feuille de route, tests, défauts, décisions, tâches et matrice de conformité.
- Aucun changement de code du jeu dans cette opération.

## Documentation 1.0.1 — périmètre international
- Jeu destiné aux pays du monde, et non uniquement à Madagascar.
- Français initial ; autres langues après les étapes finales. Préparation de la localisation dès la conception.
- Mise à jour des documents de référence et de suivi ; aucun changement de code du jeu.

## Validation CI headless — 23/12/2026
- Ajout de `.github/workflows/validate.yml` : téléchargement de Godot 4.3 sur le runner GitHub,
  import du projet, auto-tests M01 et run de fumée de la scène principale. Aucun Godot requis localement.
- Ajout de `tests/m01_self_test.gd` (16 contrôles : valeurs initiales, HUD, revenus, coûts,
  plafond de 4 fermes, sauvegarde/restauration) — tous verts en CI (run 51257481620).
- Ajout de `.gitignore` ; mise à jour de TEST_REPORT, TASKS et ETAT_PROJET avec la preuve d'exécution.
- Corrections M01.5 (feedback de refus, sauvegarde versionnée, bornage au chargement) : pas encore implémentées.

## Spécifications gameplay — 22/12/2026
- Ajout de GAMEPLAY.md : boucle de jeu, ressources, bâtiments, production, population, gouvernement, événements, commerce, progression et profils internationaux.
- Ajout de ECONOMIE_ET_EQUILIBRAGE.md : comptabilité, flux, règles de production/consommation, commerce et tests d'équilibrage.
- Mise à jour README, cahier des charges, feuille de route, état, tâches et matrice de conformité.
- Documentation de conception uniquement : aucun code du jeu modifié, aucune fonctionnalité implémentée ni test moteur/Android déclaré.
