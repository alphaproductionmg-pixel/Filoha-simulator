# FILOHA Simulator — Structure de travail
Version documentaire 1.0.0 — Référence complémentaire au cahier des charges (CDC).
Ce document définit la méthode, sans modifier le périmètre du CDC. Les décisions ouvertes du CDC restent à valider.

## 1. Ordre de développement
| Étape | Module | Version indicative |
|---|---|---|
| 1 | Socle technique Godot | 0.1 |
| 2 | Carte 3D et caméra | 0.2 |
| 3 | Construction et bâtiments | 0.2 |
| 4 | Économie et ressources | 0.3 |
| 5 | Population et emplois | 0.3 |
| 6 | Services publics | 0.4 |
| 7 | Gouvernement et politiques | 0.4 |
| 8 | Diplomatie | 0.5 |
| 9 | Événements et contexte historique | 0.5 |
| 10 | Progression et tutoriel | 0.6 |
| 11 | Interface graphique finale | 0.7 |
| 12 | Optimisation Android | 0.9 |
| 13 | Validation et livraison | 1.0 |

L'interface fonctionnelle, les sauvegardes et les tests sont présents dès les premiers modules, et non reportés à la fin. Le module 11 concerne la finition graphique. Les gains hors ligne et paramètres prévus au CDC sont traités au jalon 0.6. Les numéros ne valent pas validation.

## 2. Cycle obligatoire par module
1. Lire le CDC et inspecter le dépôt et les dépendances existantes.
2. Définir les fonctionnalités, règles, données, interactions, erreurs et critères d'acceptation du module. Signaler les décisions ouvertes avant toute implémentation qui en dépend.
3. Pour l'interface et les visuels, présenter une maquette ou un aperçu à valider avant la refonte.
4. Implémenter le module complet, sans modifier les modules hors périmètre sauf dépendance documentée.
5. Exécuter les tests disponibles et vérifier les régressions ; préciser environnement, commandes et résultats. Si Godot ou Android indisponible, indiquer non testé, jamais réussi.
6. Corriger les défauts puis refaire les tests concernés.
7. Mettre à jour version, changelog, rapport et état du projet.
8. Présenter le rapport final ; attendre la validation explicite de l'utilisateur avant le module suivant.

## 3. Règles de réalisation
- Aucun bouton factice, aucune donnée décorative présentée comme simulation réelle, aucun système annoncé terminé sans preuve.
- Simulation, rendu, interface, données et sauvegarde séparés. Identifiants stables et données centralisées.
- Préserver le dépôt Filoha original ; travailler uniquement dans Filoha-simulator.
- Ne pas écraser les sauvegardes ou les modifications existantes silencieusement.
- Pas de secret dans Git. Fonctionnement hors ligne obligatoire.
- Pas de changement de périmètre ou de direction artistique sans décision explicite ; consigner date, motif, impact et version.
- Une seule mission complète par module, pas de progression automatique au suivant.

## 4. Rapport obligatoire
Pour chaque livraison : version, module, commit et branche ; fonctionnalités réalisées ; fichiers modifiés ; tests exécutés et résultats ; tests non exécutés et raisons ; défauts connus ; décisions en attente ; statut (en cours / prêt à valider / validé). La validation utilisateur doit être consignée séparément des tests techniques.

## 5. Critères de passage
Fonctionnalités conformes au CDC, erreurs gérées, tests pertinents réussis ou limites clairement signalées, absence de régression connue bloquante, documentation à jour, aperçu validé si nécessaire, puis accord explicite de l'utilisateur. Un test indispensable non exécuté bloque la validation correspondante.

## 6. Organisation documentaire
- docs/CAHIER_DES_CHARGES.md : périmètre de référence.
- docs/STRUCTURE_DE_TRAVAIL.md : méthode et ordre.
- CHANGELOG.md : historique des versions.
- docs/ETAT_PROJET.md : état des modules et décisions (à créer lors de la prochaine mission).
- docs/TEST_REPORT.md : preuves et limites des tests (à créer lors de la prochaine mission).

## 7. Première mission
Auditer le socle 0.1 existant, vérifier la scène, la boucle, les fermes et la sauvegarde ; identifier les écarts au CDC ; corriger dans le périmètre du socle et tester dans Godot si disponible. Ne pas commencer la carte interactive 0.2 avant validation du socle. Le prototype existant n'est pas considéré comme validé par sa seule présence.

## Complément CDC 1.0.1 — portée internationale
Prévoir dès les premiers modules des données pays indépendantes des règles communes et des textes localisables. Le jeu vise les pays du monde, pas seulement Madagascar. Valider d'abord le jeu en français ; ajouter les autres langues après les étapes finales, avant diffusion multilingue. La liste des pays et langues et leur ordre restent à définir. Tester ensuite traductions, mise en page et compatibilité des sauvegardes.
