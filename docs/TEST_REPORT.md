# Rapport de tests

## Campagne CI headless M01.5 — 23/12/2026

Mêmes conditions que la campagne précédente (GitHub Actions, Godot 4.3, workflow
`.github/workflows/validate.yml`). Commit `da579a9`, run `51258783253` — **succès**.

Corrections M01.5 vérifiées par les auto-tests (passés de 16 à 24 contrôles) :
- Feedback de refus affiché : « Trésor insuffisant » et « Maximum de fermes ».
- Sauvegarde versionnée (`meta/version = 1`, fichier lisible).
- Autosave à la fermeture via le signal `Window.close_requested`.
- Chargement défensif : trésor/population négatifs bornés à 0, fermes > 4 bornées à 4.
- Run de fumée de la scène principale : OK, sans erreur.

Limites inchangées : headless uniquement (pas d'écran, pas de tactile, pas d'Android),
et le feedback n'est vérifié qu'au niveau du texte du label, pas visuellement.

## Campagne CI headless — 23/12/2026

Environnement : GitHub Actions (`ubuntu-latest`), Godot 4.3-stable téléchargé sur le runner,
aucun Godot installé localement. Workflow : `.github/workflows/validate.yml`.
Branche : `arena/2a013378-filoha-simulator`, commit `8f9b8e8`, run `51257481620` — **succès**.

| Étape | Résultat |
|---|---|
| Téléchargement Godot 4.3 | OK |
| Import du projet (`--headless --import`) | OK, sans erreur |
| Auto-tests M01 (`tests/m01_self_test.gd`, 16 contrôles) | **OK** : valeurs initiales, HUD, revenu +2/s, refus si trésor < 100, coût 100, revenu +5/s avec 1 ferme, plafond 4 fermes, sauvegarde/restauration (trésor, population, fermes) |
| Run de fumée de la scène principale (`--quit-after 30`) | OK, aucune `SCRIPT ERROR` / erreur de chargement |

Limites de cette campagne : exécution **headless uniquement** — pas d'affichage, pas de tactile,
pas d'Android, pas de vérification visuelle de la caméra/interface. Les corrections M01.5
(feedback de refus, sauvegarde versionnée, bornage au chargement) ne sont pas encore implémentées ;
les contrôles actuels valident le comportement existant, pas les corrections attendues.

## État initial — 22/12/2026 — 0.1.0

Aucun test Godot ni export Android déclaré exécuté dans le CDC. Aucun résultat de réussite présumé.
Audit technique à effectuer.

| Test | Statut |
|---|---|
| Ouverture et lancement Godot 4.3+ | Non exécuté |
| Scène 3D et caméra | Non exécuté |
| Revenus et coût des fermes | Non exécuté |
| Limite de quatre fermes | Non exécuté |
| Sauvegarde, fermeture, reprise | Non exécuté |
| Export et fonctionnement Android hors ligne | Non exécuté |

Pour chaque campagne ajouter : date, version, commit, environnement, commande ou procédure, résultat attendu/observé, statut, défaut associé et limites. Ne pas confondre lecture du code et test exécuté.
