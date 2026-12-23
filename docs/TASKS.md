# Tâches de développement
Mission active : M01 — audit du socle 0.1.0. Non validée.

## M01 — Socle
- [x] M01.1 Inspecter les fichiers Godot et relever les écarts au CDC. (Analyse du 23/12/2026, `docs/ANALYSE_PROJET.md`)
- [x] M01.2 Vérifier scène, caméra et interface. (Headless uniquement : import + run de fumée OK, run CI `51257481620`. Vérification visuelle/tactile sur appareil : non faite.)
- [x] M01.3 Vérifier revenus, coûts et limite des fermes. (16 contrôles M01 en CI : OK)
- [x] M01.4 Vérifier sauvegarde et restauration. (Contrôle aller-retour en CI : OK)
- [x] M01.5 Corriger les défauts et tester les régressions. (Feedback de refus, sauvegarde versionnée + autosave à la fermeture, bornage au chargement — 24 contrôles verts, run CI `51258783253`)
- [x] M01.6 Documenter les tests réellement exécutés et les limites. (Campagnes CI consignées dans TEST_REPORT)
- [ ] M01.7 Mettre à jour version, rapport et état ; demander validation.

## Préparation gameplay — documentation
- [x] Spécifier la boucle de jeu et les systèmes principaux dans GAMEPLAY.md.
- [x] Définir les catégories de ressources et les dépendances économiques.
- [x] Définir les règles de comptabilité, de production et de consommation dans ECONOMIE_ET_EQUILIBRAGE.md.
- [ ] Définir et tester les valeurs d'équilibrage ; ne pas utiliser les exemples de conversation comme valeurs finales.
- [ ] Définir le premier scénario jouable et ses critères de réussite.
- [ ] Produire une maquette complète de l'écran principal et la présenter avant intégration graphique.
- [ ] Définir le schéma des profils de pays et préparer un premier jeu de données représentatif.

M02 carte et construction : en attente de validation M01. Les spécifications gameplay ne débloquent pas M02 à elles seules. Cocher les tâches d'implémentation uniquement avec preuve et commit ; une tâche cochée ne vaut pas validation utilisateur.
