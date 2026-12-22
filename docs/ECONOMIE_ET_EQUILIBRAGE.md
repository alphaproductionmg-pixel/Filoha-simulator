# FILOHA Simulator — Économie et équilibrage
Version documentaire : 0.1.0-proposition | Statut : cadre de conception, valeurs finales non validées
Ce document définit les règles que le code devra respecter. Il ne certifie aucune fonctionnalité actuellement implémentée.

## 1. Principes
- Déterminisme : mêmes données, actions et temps simulé donnent le même résultat.
- Données centralisées : coûts, rendements, consommations, capacités et coefficients sont dans des fichiers de données, pas dispersés dans les scripts.
- Unités explicites : chaque quantité est associée à une unité et à une période (par exemple unités/jour de jeu).
- Conservation : les stocks ne deviennent jamais négatifs ; une production ne peut dépasser intrants, capacité, travailleurs ou stockage.
- Lisibilité : le joueur voit la variation et sa cause principale.
- Équilibrage : les valeurs sont provisoires tant qu'elles ne sont pas mesurées en partie et validées.

## 2. Registre des ressources
| Ressource | Type | Principales entrées | Principales sorties | Rôle |
|---|---|---|---|---|
| Trésorerie | Monétaire | Impôts, ventes, revenus | Construction, entretien, salaires, importations, politiques | Budget |
| Nourriture | Stock physique | Fermes, élevage, importations | Consommation, industrie, exportations | Besoin essentiel |
| Matériaux | Stock physique | Carrières, forêt, transformation, importations | Construction, entretien, industrie | Infrastructure |
| Énergie | Stock/capacité de service à préciser | Centrales, renouvelables, importations | Bâtiments et industrie | Intrant transversal |
| Eau | Stock physique | Captage, pluie selon scénario, traitement, importation éventuelle | Population, irrigation, industrie | Besoin essentiel |
| Biens manufacturés | Stock physique | Usines, importations | Consommation, exportations | Industrie et commerce |
| Main-d'œuvre | Capacité humaine dérivée | Population active, formation, migrations | Affectation aux emplois | Capacité productive |
Population et indicateurs (satisfaction, santé, éducation, stabilité, économie, environnement, logement, emploi, diplomatie) sont des états calculés, pas des stocks dépensables.

## 3. Comptabilité des stocks
Pour chaque ressource physique et chaque pas de simulation :
stock suivant = min(capacité, max(0, stock actuel + production + importations - consommation - intrants industriels - exportations)).
Les excédents au-delà de la capacité sont comptabilisés comme pertes explicites ou refusés selon une règle à choisir ; ils ne disparaissent jamais silencieusement. Les flux et pertes figurent dans le bilan. La trésorerie suit un grand livre séparé : solde initial + recettes - dépenses. Chaque transaction possède identifiant, montant, motif et horodatage simulé.

## 4. Calcul de production
Une production effective est limitée par le minimum des facteurs disponibles :
- capacité de production du bâtiment et son niveau ;
- ratio de travailleurs affectés / travailleurs requis ;
- disponibilité de chaque intrant ;
- énergie et eau disponibles ;
- état de fonctionnement et éventuel effet événementiel.
Les coefficients doivent être documentés et bornés. Une production n'est jamais créditée avant la déduction cohérente de ses intrants. Les bâtiments inactifs ou sous-alimentés expliquent leur état dans leur panneau d'inspection.

## 5. Consommation
La consommation de nourriture et d'eau est calculée à partir de la population et de paramètres de profil/scénario. Les besoins essentiels sont prioritaires sur les usages secondaires selon une règle explicite. En cas de pénurie, le système applique une allocation définie, expose le déficit et déclenche des conséquences progressives ; aucune pénurie ne doit produire une boucle de valeurs négatives.

## 6. Emploi
Population active = population × taux d'activité du profil, avec bornes. Emplois disponibles = somme des postes de bâtiments actifs. Travailleurs affectés ne dépassent ni la population active ni les postes disponibles. Le chômage et les postes vacants sont calculés et affichés. La formation peut modifier les compétences ou l'accès à certains emplois, mais son modèle précis reste à définir.

## 7. Fiscalité et budget
Recettes fiscales = assiette économique × taux applicable, avec règles sectorielles à préciser. Les dépenses incluent entretien, salaires, services, investissements et politiques. Un taux plus élevé ne doit pas être uniquement bénéfique : ses effets sur activité, satisfaction et conformité doivent être définis. Aucun changement de taux sans aperçu de l'effet estimé et confirmation. La dette, les intérêts et le défaut de paiement sont hors périmètre tant qu'un système de crédit n'est pas approuvé.

## 8. Commerce
Exportation autorisée uniquement si stock exportable après besoins intérieurs et réserves définies. Importation limitée par budget, capacité logistique et disponibilité du partenaire simulé. Le prix dépend d'une table d'équilibrage ou d'événements contrôlés ; pas de prix réel en direct. Toute transaction modifie simultanément le stock et la trésorerie, avec frais explicites.

## 9. Événements
Un événement peut modifier temporairement un rendement, un besoin, un prix ou une infrastructure. Chaque effet possède une durée, une amplitude bornée et une règle de fin. Les effets se cumulent selon une règle testée ; aucun événement ne doit laisser un modificateur permanent par erreur. Les profils de pays définissent les événements pertinents sans imposer des stéréotypes.

## 10. Simulation temporelle
Pas fixe de simulation indépendant du rendu. Pause = aucun flux périodique. Vitesse accélérée = plusieurs pas déterministes, pas une multiplication imprécise des gains. Le jeu doit limiter les longues avances et éviter le double calcul à la reprise. Les gains hors ligne sont optionnels et non définis à ce stade.

## 11. Données à fournir pour chaque bâtiment
Chaque définition doit déclarer : identifiant stable, nom/description via clés de texte, catégorie, coût monétaire, coûts en ressources, prérequis, entretien par période, capacité, emplois requis, intrants par période, produits par période, niveau maximal, coefficients par niveau, empreinte/terrain, temps de construction et effets. Les champs non applicables sont explicitement omis ou nuls selon un schéma validé. Les identifiants ne changent pas après publication sans migration de sauvegarde.

## 12. Données à fournir pour chaque pays
Identifiant pays, clés de nom/description, région, profil de terrain/climat, ressources locales et abondance, population et paramètres de départ, stocks initiaux, économie/fiscalité initiales, infrastructures, catalogue de bâtiments disponibles, architecture/variantes visuelles et événements compatibles. Les données de pays ne contiennent pas une copie des règles de calcul. Elles paramètrent le moteur commun.

## 13. Équilibrage et tests obligatoires
- Test de conservation : stock initial + entrées - sorties = stock final + pertes déclarées.
- Test de non-négativité et de plafonds.
- Test d'arrêt d'une production sans eau, énergie, intrant ou travailleurs.
- Test de production partielle lorsque facteur limitant disponible.
- Test de consommation prioritaire et pénurie.
- Test de transactions d'import/export et cohérence trésorerie/stocks.
- Test de pause, vitesse, longue avance et reprise.
- Test d'événement temporaire et retrait du modificateur.
- Simulation de plusieurs périodes pour vérifier absence de croissance exponentielle ou d'effondrement inévitable.
- Comparer plusieurs profils de pays afin qu'aucun pays ne soit injouable par défaut.

## 14. Paramètres à équilibrer en jeu
Aucune valeur numérique de coût, rendement, consommation, fiscalité, croissance, durée, prix ou capacité n'est définitive dans cette version documentaire. Les exemples présentés dans les échanges (par exemple ferme à 30 unités/minute ou coût de 10 000) sont illustratifs et ne doivent pas être copiés comme données de production sans tests. Créer un tableau d'équilibrage avec hypothèse, plage testée, résultats, décision et version.
