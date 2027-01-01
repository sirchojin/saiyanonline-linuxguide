# Contributing / Contribuer

## English

Changes are prepared on **dev**, reviewed through a pull request, and squash-merged into **main** after the [validation checklist](docs/VALIDATION.md) is satisfied. Keep English and French player instructions in sync. Do not silently upgrade the pinned Proton version or remove its checksum check.

Before committing, run:

```bash
bash -n scripts/install-dwproton.sh
python3 -m unittest discover -s tests -v
```

Keep the helper limited to preparation and read-only diagnosis. It must not delete prefixes, install system packages, edit all Steam shortcuts, change the default Proton, upload logs, or embed paths/AppIDs from one player's PC. Do not add a schedule or automatic merge process.

Report actual device tests separately from automated fixture tests. Remove account data and private paths from bug reports. Do not add game assets, game executables or third-party binaries to this repository. A license for this repository has not yet been selected; choose one before public distribution. Third-party downloads retain their own licenses.

## Français

Les changements sont préparés sur **dev**, relus via une pull request puis fusionnés en squash dans **main** après la [liste de validation](docs/VALIDATION.md). Maintenir la concordance du français et de l'anglais. Ne pas changer silencieusement la version Proton figée ou retirer le contrôle d'empreinte.

Exécuter les deux commandes ci-dessus avant le commit. Limiter l'assistant à la préparation et au diagnostic en lecture seule : pas de suppression de préfixe, installation de paquets système, modification globale des raccourcis, changement du Proton par défaut, envoi de logs ou chemins/identifiants propres à un joueur. Ne pas ajouter de tâche planifiée ni de fusion automatique.

Distinguer les vrais tests matériels des tests sur archives factices. Anonymiser les rapports. Aucun asset, exécutable du jeu ou binaire tiers ne doit entrer dans le dépôt. La licence du dépôt reste à choisir avant diffusion publique ; les téléchargements tiers conservent leurs licences.
