# FILOHA SIMULATOR — Cahier des charges
Version documentaire : 1.0.1 | Statut : proposition de référence à valider | Plateforme : Android

## 1. Vision et périmètre
Créer un jeu original de gestion nationale, accessible sur téléphone, d'abord en français, jouable hors connexion. Le joueur dirige un pays du monde, et non uniquement Madagascar dans une simulation fictive inspirée du réel. Priorité indicative : 90 % gameplay, 10 % contexte historique facultatif. Ce n'est ni une reproduction d'un jeu existant ni un outil de prévision politique réelle.
- Moteur : Godot 4, GDScript, rendu Compatibility pour appareils modestes.
- Graphismes : 3D isométrique stylisée, modèles et matériaux originaux générés par code ; lisibilité sur petit écran.
- Orientation : portrait par défaut (à confirmer). Commandes tactiles, pas de dépendance à un clavier.
- Dépôt autonome : ne pas modifier Filoha original. Aucun compte ni serveur requis pour jouer.
- Monétisation, publication, licence et exigences Android minimales : à décider avant diffusion. Le jeu est conçu pour les pays du monde ; la liste des pays et leur ordre d'intégration restent à définir. Développement et validation d'abord en français ; ajout des autres langues après les étapes finales du jeu, avant diffusion multilingue. Prévoir dès maintenant des textes externalisés et des identifiants de traduction stables.

## 2. Boucle de jeu
Observer les indicateurs → choisir une priorité → construire ou appliquer une politique → attendre la production et gérer les événements → réinvestir → débloquer de nouvelles possibilités. Le joueur doit pouvoir comprendre les causes d'un changement et annuler une décision quand c'est possible.
Début : petit territoire, trésorerie et population initiales configurables. Tutoriel interactif et mode libre. Pas de victoire unique imposée ; objectifs économiques, sociaux et environnementaux, avec progression non bloquante.

## 3. Carte et construction
- Carte 3D stylisée avec terrain, routes, eau, végétation, bâtiments et zones sélectionnables.
- Panoramique tactile, zoom pincé, recentrage, limites de caméra ; sélection par toucher.
- Catalogue par catégories ; aperçu du bâtiment, coût, entretien, production et prérequis avant validation.
- Placement sur grille : fantôme de prévisualisation, emplacement valide/invalide, rotation, confirmation et annulation.
- Refuser chevauchements, terrain interdit, ressources insuffisantes et prérequis absents ; expliquer le refus.
- Construction immédiate au départ ; durée de construction éventuelle à définir. Inspection, amélioration, démolition avec confirmation et remboursement explicite.
- Première liste : siège du gouvernement, ferme, habitation, route, marché, école, centre de santé, centrale, réserve d'eau, industrie. Les coûts et effets seront centralisés et équilibrables.
- Carte extensible par régions ; déblocage progressif, ressources locales et liaisons à spécifier avant implémentation.

## 4. Économie et ressources
- Trésorerie, recettes, dépenses, budget et solde net par période ; journal des transactions.
- Ressources initiales : nourriture, matériaux, énergie, eau et main-d'œuvre ; stocks, capacité, production et consommation.
- Bâtiments : coût de construction, entretien, capacité, production, besoins et niveau.
- Chaînes simples : ferme → nourriture ; extraction → matériaux ; industrie → biens. Production limitée par intrants, énergie et travailleurs.
- Taxes et budget sectoriel : recettes et conséquences sur satisfaction, activité et services. Bornes et effets visibles.
- Pas de valeurs magiques dispersées : définitions de données centralisées, unités explicites, calcul déterministe et tests.
- Éviter les soldes impossibles : dépenses refusées ou dette selon règles explicites ; aucun stock négatif.

## 5. Population et services
Population, capacité d'accueil, emplois, satisfaction, santé, éducation et besoins essentiels. Croissance et migrations influencées par logement, nourriture, emploi et services. Décrire les formules, plafonds et délais dans une fiche d'équilibrage. Afficher les facteurs principaux et l'évolution, sans prétendre simuler chaque individu.

## 6. Gouvernement
- Tableau de bord national : budget, population, stabilité, services, ressources.
- Ministères et allocation budgétaire ; lois et politiques avec coûts, prérequis, durée et effets.
- Décisions réversibles ou non clairement signalées ; délai de réapplication si nécessaire.
- Les effets doivent être calculés dans la simulation et non seulement affichés.
- Aucun contenu partisan réel requis ; institutions et personnages fictifs par défaut.

## 7. Diplomatie et événements
- Nations partenaires, relations, accords commerciaux et aide ; décisions avec conséquences chiffrées.
- Événements économiques, sociaux et naturels ; conditions de déclenchement, choix, effets et historique.
- Contexte historique du pays sélectionné facultatif, séparé des règles de jeu, avec dates et sources vérifiées. Distinguer faits et fiction ; possibilité de désactiver.
- Pas de combat ni de système militaire dans le périmètre initial ; toute extension nécessite validation.

## 8. Progression et temps
- Simulation à pas fixe, pause et vitesses réglables ; interface réactive même en pause.
- Objectifs, déblocages et tutoriel ; progression sauvegardée.
- Gains hors ligne : option à définir et plafonner, afficher un bilan au retour ; ne pas dépendre d'une connexion.
- Prévenir double attribution des gains et gérer l'horloge modifiée. Pas de pénalité irréversible sans avertissement.

## 9. Interface et direction artistique
- Palette cohérente, formes lisibles, silhouettes distinctes, relief doux et éclairage chaud.
- Icônes originales cohérentes ; personnages stylisés éventuels à définir après validation artistique.
- Écran principal : carte dominante, barre de ressources, accès construction, budget, gouvernement et événements.
- Panneaux compacts, texte français lisible, grandes zones tactiles, contraste suffisant, retour visuel et sonore facultatif.
- Paramètres : son, musique, vibrations, qualité graphique, langue (français initialement, autres langues après les étapes finales) et réinitialisation avec confirmation.
- Maquettes à valider avant refonte visuelle ; aucun faux bouton ou fonctionnalité factice dans une version livrée.

## 10. Sauvegarde et données
- Sauvegarde locale versionnée : état du monde, bâtiments, ressources, population, politiques, temps et progression.
- Sauvegarde automatique aux actions importantes et en arrière-plan ; écriture sûre et copie de secours.
- Chargement d'une sauvegarde valide, migration de version, message explicite en cas d'échec ; ne pas écraser silencieusement.
- Réinitialisation avec confirmation. Aucune donnée personnelle nécessaire.
- Séparer simulation, données, rendu, interface et persistance ; éviter un script monolithique.

## 11. Architecture proposée
- project.godot ; scenes/ (écrans et monde) ; scripts/simulation/ (règles et temps) ; scripts/ui/ ; scripts/world/ ; scripts/save/ ; data/ (catalogues et équilibrage) ; tests/ ; docs/.
- Identifiants stables pour bâtiments et ressources ; données validées au chargement.
- Simulation indépendante du rendu ; événements explicites entre systèmes ; pas de dépendance réseau obligatoire.
- Génération procédurale déterministe avec graine si nécessaire. Les visuels générés restent remplaçables par des assets originaux.

## 12. Performance et compatibilité
- Cible initiale à confirmer : Android 10+, 30 images/s sur téléphone milieu de gamme ; viser 60 si possible.
- Tester sur émulateur et appareil réel ; mesurer temps de chargement, mémoire, fluidité et autonomie.
- Limiter polygones, ombres et appels de rendu ; niveaux de qualité réglables.
- Export Android reproductible avec versions Godot/SDK documentées ; signature de publication gérée séparément, aucun secret dans Git.
- Pas de promesse de compatibilité avant tests sur appareils.

## 13. Qualité et validation
- Tests unitaires des calculs, coûts, production, limites, sauvegarde et migrations.
- Tests d'intégration : nouvelle partie, construction, refus invalide, pause, reprise, sauvegarde et rechargement.
- Tests manuels : tactile, lisibilité, rotation verrouillée, retour Android, mise en arrière-plan, absence de réseau.
- Chaque livraison : version, changelog, fichiers modifiés, tests réellement exécutés, résultats et défauts connus.
- Une fonctionnalité n'est terminée que si elle fonctionne réellement et si ses erreurs sont gérées. Aucun test non exécuté ne doit être déclaré réussi.

## 14. Jalons
1. 0.1 : socle Godot, scène et boucle minimale (prototype actuel, non validé en moteur).
2. 0.2 : carte interactive, placement et catalogue ; sauvegarde fiable.
3. 0.3 : économie, ressources, chaînes et population.
4. 0.4 : budget, services, gouvernement et politiques.
5. 0.5 : diplomatie, événements et contexte historique facultatif.
6. 0.6 : progression, tutoriel, gains hors ligne et paramètres.
7. 0.9 : équilibrage, optimisation, tests Android et corrections.
8. 1.0 : validation des critères, export Android et documentation de distribution.
Les numéros sont indicatifs ; aucun jalon suivant ne vaut validation du précédent.

## 15. Critères d'acceptation du premier jeu jouable
- Démarrage sans erreur, nouvelle partie et reprise fiables.
- Placer, inspecter, améliorer et démolir un bâtiment avec coûts et effets réels.
- Ressources et population évoluent de façon explicable ; budget et politiques influencent la simulation.
- Au moins un événement avec choix et conséquences, objectifs et tutoriel utilisables.
- Interface utilisable au toucher, sauvegarde après fermeture et fonctionnement sans connexion.
- Tests documentés et export Android vérifié sur appareil réel avant déclaration de livraison.

## 16. Décisions ouvertes et contrôle des changements
À valider : taille et géographie de la carte, époque de départ, unités monétaires, chiffres d'équilibrage, style graphique final, orientation, durée des sessions, politique de gains hors ligne, liste et ordre des langues et des pays, licence et distribution.
Toute modification de périmètre doit être inscrite ici avec date, motif, impact et version. Ne pas supprimer une exigence sans décision explicite. Les détails non tranchés ne doivent pas être présentés comme déjà approuvés.

## 17. État actuel
Le prototype 0.1.0 contient une petite scène, un revenu passif, quatre fermes maximum et une sauvegarde locale. Il ne constitue pas encore la simulation complète. Aucun test Godot ni export Android n'a été exécuté à ce stade. Le présent document est une base de travail, pas une preuve d'implémentation.

## 18. Extension internationale — décision 1.0.1
- Périmètre mondial : Madagascar est un pays possible, pas le seul cadre du jeu. Le choix du pays doit être prévu dans les données et l'architecture.
- Le choix du pays, ses paramètres et ses contenus doivent être distingués des règles communes ; les pays effectivement disponibles et leur calendrier restent à définir.
- Le français est la langue de développement et de validation initiale. Les traductions supplémentaires seront ajoutées après les étapes finales du jeu ; langues et ordre à décider.
- Préparer la localisation dès le développement : clés stables, textes séparés du code, mise en page adaptable et sauvegardes indépendantes de la langue.
- Impact : architecture, données pays, interface, histoire facultative, tests et feuille de route. Aucun pays ni traduction supplémentaire n'est déclaré implémenté par cette décision.
- Décision utilisateur du 22/12/2026 ; référence documentaire 1.0.1.


## 19. Spécifications détaillées du gameplay
Les systèmes décrits dans GAMEPLAY.md constituent la spécification fonctionnelle détaillée : boucle principale, ressources, bâtiments, chaînes de production, population, gouvernement, événements, commerce, progression, interface et données internationales. ECONOMIE_ET_EQUILIBRAGE.md fixe les règles de cohérence économique, les flux, les limites de production et les tests attendus. Ces documents complètent le présent cahier des charges sans prétendre que les systèmes sont déjà codés.

Les exemples chiffrés présentés dans les échanges sont illustratifs. Aucun coût, rendement, taux, prix ou rythme n'est définitif avant simulation, tests et validation. Les ressources sont réparties entre trésorerie, stocks physiques, capacité de main-d'œuvre et indicateurs nationaux ; ces catégories ne doivent pas être confondues.

Le gameplay doit être visuel et actif : carte isométrique dominante, bâtiments inspectables et améliorables, chaînes de production réelles, événements avec choix et conséquences, commerce, objectifs et progression. Le joueur doit pouvoir comprendre pourquoi un indicateur ou un stock évolue. La direction artistique générale est acceptée comme orientation ; la maquette complète reste à présenter et valider.

La mission M01 d'audit du socle 0.1.0 reste prioritaire. La préparation documentaire ne constitue ni une validation du prototype ni une autorisation de déclarer M02 commencé.
