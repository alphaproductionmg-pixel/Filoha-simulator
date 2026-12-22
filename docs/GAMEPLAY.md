# FILOHA Simulator — Spécification du gameplay
Version documentaire : 0.1.0-proposition | Statut : proposition intégrée, équilibrage et validation utilisateur en attente
Ce document décrit le jeu visé ; il ne prouve pas que ces systèmes sont déjà implémentés.

## 1. Promesse de jeu
Le joueur dirige et développe un pays dans une simulation de gestion accessible sur Android. La carte et les activités visibles sont au centre de l'expérience. Le joueur observe les besoins, choisit ses priorités, construit, organise la production, arbitre le budget et répond aux événements. Le jeu doit rester un jeu de gestion jouable, pas un cours d'histoire ni un tableau de statistiques.
- Portée mondiale : Madagascar est un pays possible parmi les pays du monde, jamais le seul cadre.
- Socle de règles commun à tous les pays ; paramètres, géographie, ressources, architecture et contexte local fournis par des données de pays.
- Français pour le développement et la validation initiaux. Les autres langues sont ajoutées après les étapes finales ; l'architecture doit être localisable dès le début.
- Gameplay prioritaire ; contexte historique facultatif, séparé et désactivable.
- Expérience solo et hors ligne dans le périmètre initial.

## 2. Boucle de jeu
1. Lire la situation nationale et les alertes.
2. Identifier un besoin ou une opportunité.
3. Choisir une action : construire, améliorer, régler une politique, affecter des travailleurs, importer ou exporter.
4. Vérifier coût, prérequis, entretien et conséquences avant confirmation.
5. Laisser la simulation avancer ; observer les productions, consommations et changements.
6. Répondre aux événements et corriger les déséquilibres.
7. Réinvestir, atteindre des objectifs et débloquer des systèmes.
Chaque changement important doit indiquer sa cause principale. Le joueur ne doit pas être puni par une mécanique cachée ou une perte irréversible non annoncée.

## 3. Ressources de simulation
### Stocks physiques
- Nourriture : alimentation des habitants et intrant de certaines activités ; produite par agriculture et élevage.
- Matériaux : construction et entretien ; issus de l'extraction, du bois et de la transformation.
- Énergie : fonctionnement des bâtiments et de l'industrie ; produite par différentes filières.
- Eau : besoins des habitants, irrigation et industrie ; captée, stockée et traitée.
- Biens manufacturés : produits transformés, consommation et commerce ; nécessitent des intrants et des capacités industrielles.
Les stocks ont une quantité, une capacité éventuelle, des entrées et des sorties par période. Aucun stock ne descend sous zéro. Une pénurie réduit ou arrête les activités concernées selon une règle visible.

### Trésorerie et budget
La trésorerie est un solde monétaire, pas un stock de matière. Afficher recettes, dépenses, solde net, entretien, impôts, importations, exportations et journal des transactions. Toute dépense est contrôlée avant validation. La dette n'existe que si une règle de crédit est spécifiée et validée ; elle n'est pas supposée par défaut.

### Population, travailleurs et emplois
- Population : habitants du pays ; évolue selon capacité de logement, besoins essentiels, santé, emploi et qualité de vie.
- Main-d'œuvre disponible : fraction de la population en âge et en capacité de travailler, selon paramètres de simulation.
- Emplois : postes proposés par les bâtiments ; les travailleurs disponibles sont affectés aux secteurs.
Population et travailleurs sont liés, mais ne sont pas interchangeables. Une usine ne produit pas à plein régime si ses postes ne sont pas pourvus.

### Indicateurs nationaux
Satisfaction, santé, éducation, stabilité, économie, environnement, logement, emploi et diplomatie sont des indicateurs calculés, pas des monnaies à dépenser. Chaque indicateur doit avoir une définition, une plage, des facteurs et une explication consultable. Ne pas afficher tous les indicateurs en permanence sur la carte.

## 4. Bâtiments et interactions
Chaque définition de bâtiment doit déclarer un identifiant stable, catégorie, coût, prérequis, entretien, emplois, capacité, intrants, production, durée de construction éventuelle, niveaux et effets. Les valeurs sont centralisées dans les données d'équilibrage.
Familles initiales :
- Production primaire : ferme, élevage, exploitation forestière, carrière, captage d'eau.
- Services et habitat : logement, marché, école, centre de santé.
- Infrastructures : route, réserve d'eau, réseau énergétique, port/logistique selon la carte.
- Industrie : transformation alimentaire, matériaux et biens manufacturés.
- Administration : siège gouvernemental et bâtiments de gestion.
Interactions communes : placer avec prévisualisation, inspecter, améliorer, mettre en pause si autorisé, démolir avec confirmation et remboursement explicite. Chaque action donne un retour visuel et une explication du coût et de l'effet.

## 5. Chaînes de production
Exemples de dépendances à équilibrer, non de valeurs finales :
- Ferme : travailleurs + eau + éventuels intrants → nourriture.
- Extraction : travailleurs + équipement/énergie éventuels → matériaux bruts.
- Centrale : travailleurs + combustible ou ressource naturelle → énergie.
- Traitement d'eau : eau brute + énergie + travailleurs → eau utilisable.
- Usine : matières premières + énergie + travailleurs → biens manufacturés.
- Commerce : surplus disponibles → exportations et recettes ; pénuries → importations et dépenses.
Une chaîne est limitée par son intrant le plus contraignant, sa capacité et ses effectifs. Les rendements et unités seront définis dans ECONOMIE_ET_EQUILIBRAGE.md. Les recettes de vente ne doivent pas apparaître sans stock réellement vendu.

## 6. Population et services
La population consomme nourriture et eau, occupe des logements et utilise les services. Les bâtiments de santé et d'éducation améliorent progressivement les indicateurs concernés. La croissance n'est pas automatique : elle dépend de facteurs visibles et bornés. Le chômage représente l'écart entre main-d'œuvre disponible et emplois pourvus. Une pénurie prolongée peut dégrader la satisfaction et la santé ; les effets doivent être progressifs et expliqués.

## 7. Décisions gouvernementales
Le joueur peut répartir un budget par secteur et activer des politiques. Une politique déclare son coût, son délai, ses prérequis, sa durée, ses effets attendus et ses effets secondaires. Les changements de taux d'imposition modifient les recettes et peuvent aussi influencer l'activité et la satisfaction. Les effets sont calculés par la simulation, pas seulement racontés dans une fenêtre. Les paramètres doivent être bornés pour éviter les stratégies triviales.

## 8. Événements et décisions
Les événements sont déclenchés par conditions de simulation, calendrier ou hasard contrôlé avec graine. Exemples : sécheresse, inondation, hausse des prix, demande d'exportation, découverte de ressource, tension d'approvisionnement, innovation. Chaque événement précise déclencheur, durée, choix disponibles, coût, effets immédiats et différés, et entrée dans l'historique. Les événements naturels doivent être cohérents avec les caractéristiques du pays. Pas de combat ni de système militaire dans le périmètre initial.

## 9. Commerce et diplomatie
Le commerce permet importation, exportation et accords avec des pays partenaires simulés localement. Les prix, volumes, capacités logistiques, frais et relations doivent être définis. Les offres ne peuvent pas vendre plus que le stock disponible. La diplomatie influence les conditions d'accord et certains événements, sans exiger de connexion réseau. Le multijoueur n'est pas inclus dans le périmètre initial.

## 10. Progression et objectifs
Progression par objectifs économiques, sociaux, infrastructurels et environnementaux, sans victoire unique obligatoire. Les déblocages sont conditionnés par des réalisations compréhensibles, pas uniquement par une attente arbitraire. Tutoriel interactif et mode libre prévus. Les niveaux de développement (village, petite communauté, ville, industrialisation, modernisation, économie avancée) sont des paliers de contenu, pas une échelle universelle imposée à tous les pays.

## 11. Temps et rythme
Simulation à pas fixe, pause et vitesses réglables. Les calculs ne doivent pas dépendre du nombre d'images affichées. Les gains hors ligne restent une décision à finaliser : si retenus, ils sont plafonnés, calculés une seule fois et présentés dans un bilan au retour. Le joueur peut comprendre la durée simulée et mettre en pause.

## 12. Interface et retour joueur
- Carte isométrique 3D dominante, barre de ressources compacte et menus tactiles.
- Accès directs : Construire, Économie, Population/Services, Gouvernement, Commerce, Diplomatie, Recherche, Missions et Paramètres.
- Les ressources rares ou en danger sont signalées sans surcharger l'écran.
- Les panneaux indiquent valeur actuelle, variation par période, cause et action possible.
- Les bâtiments ont silhouettes, animations et niveaux visuels distincts ; les personnages et véhicules renforcent la vie du monde sans remplacer les systèmes de jeu.
- Icônes 3D originales cohérentes, couleurs distinctes et contraste adapté aux petits écrans.
- Les visuels définitifs et maquettes doivent être présentés avant intégration d'une refonte.

## 13. Données internationales
Un profil de pays fournit identifiant, nom localisé, région, carte/terrain, climat, ressources disponibles, population et paramètres de départ, infrastructures, économie initiale, bâtiments/architectures et événements contextuels. Les règles de simulation restent communes. Les données de pays ne doivent pas être codées en dur dans les scripts de gameplay. La sélection et la liste initiale des pays restent à concevoir. Les profils doivent pouvoir être ajoutés sans réécrire les règles.

## 14. Critères de qualité du gameplay
- Toute production consomme ses intrants et respecte capacité et travailleurs.
- Toute consommation est comptabilisée et les stocks ne deviennent pas négatifs.
- Les revenus et dépenses sont traçables.
- Une action invalide explique pourquoi elle est refusée.
- Les indicateurs affichent leurs principaux facteurs.
- Les événements ont des conséquences de simulation testables.
- Les sauvegardes conservent l'état de la simulation et ne dépendent pas de la langue de l'interface.
- Les tests couvrent pénuries, surplus, plafonds, pause, accélération et sauvegarde/reprise.

## 15. Hors périmètre initial
Multijoueur en ligne, guerre, simulation individuelle de chaque citoyen, économie réelle en temps réel, prévision politique, achats obligatoires et connexion permanente. Toute inclusion exige une décision explicite et une analyse d'impact.

## 16. Questions encore ouvertes
Liste et ordre des pays jouables ; carte mondiale ou sélection par scénarios ; époque et paramètres de départ ; unités monétaires et conversion ; granularité des ressources ; politique de gains hors ligne ; durée des sessions ; liste des bâtiments de la première version ; maquette finale et direction artistique détaillée ; licence et distribution. Ces questions ne bloquent pas l'intégration de la structure des systèmes, mais doivent être tranchées avant leur implémentation respective.
