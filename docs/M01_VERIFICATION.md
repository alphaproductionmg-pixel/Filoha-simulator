# M01 — Vérification 0.1.1-dev

## Corrections du socle
- Pause et reprise du revenu passif.
- Bouton de construction désactivé si trésor insuffisant ou limite atteinte.
- Retour de sauvegarde et sauvegarde automatique toutes les 10 secondes de simulation.
- Version de sauvegarde et contrôle des valeurs au chargement.

## Vérifications à exécuter dans Godot 4.3+
1. Ouvrir project.godot et lancer F5 ; vérifier absence d'erreur et visibilité des commandes.
2. Vérifier trésor initial 1000, revenu 2/s ; construire une ferme coûte 100 et ajoute 3/s.
3. Construire quatre fermes ; vérifier revenu 14/s et bouton désactivé.
4. Mettre en pause ; vérifier arrêt du revenu, puis reprise.
5. Sauvegarder, fermer et relancer ; vérifier trésor, population et fermes.
6. Vérifier sauvegarde absente, invalide et incompatible ; vérifier les avertissements.
7. Tester export Android, commandes tactiles et fonctionnement hors ligne.

## Limites
Lecture statique uniquement : aucun test Godot ou Android exécuté. Une sauvegarde invalide est signalée dans les journaux ; le prototype revient à l'état initial. Une protection contre l'écrasement d'une sauvegarde invalide reste à prévoir. Les systèmes de gouvernement et de ressources ne sont pas encore implémentés. M01 non validée.
