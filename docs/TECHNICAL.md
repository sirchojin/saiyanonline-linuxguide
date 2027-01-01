# Technical notes / Notes techniques

[English guide](../README.md) · [Guide français](../README.fr.md) · [Validation](VALIDATION.md)

## English

### Why this Proton build?

The original client failed before showing a window under Proton Experimental. An EventPipe capture identified the following chain, rather than a graphics-driver diagnosis:

```text
System.ComponentModel.Win32Exception:
Failed to load required native library
'C:\windows\Microsoft.NET\Framework64\v4.0.30319\wminet_utils.dll'.

System.TypeInitializationException: System.Management.WmiNetUtilsHelper
System.TypeInitializationException: Intersect.Framework.SystemInformation.PlatformStatistics
```

This establishes a library loading failure, not necessarily a missing file: a dependency can also prevent loading. A full .NET Framework installation then failed during the .NET 4.0 x64 prerequisite with MSI error 1603 / `0x80070643`. That error alone did not identify why the installer failed.

The [DWProton 11.0-18 release notes](https://github.com/dawn-winery/dwproton-mirror/releases/tag/dwproton-11.0-18) document a backport of `wminet_utils` from Wine for a different launcher. **They do not claim Saiyan Online support.** On the test PC, a new prefix with **DWProton 11.0-20** and `WINEDLLOVERRIDES='*wminet_utils=b'` subsequently reached the game updater and title screen. This is the reason for selecting that configuration.

The original successful launch used a local script with Steam Linux Runtime 4; launching exclusively through the graphical Steam instructions remains a separate validation item. The override asks Wine inside Proton for its builtin WMI library. Its necessity has not been isolated with an A/B test. A future Proton release may remove the need for this workaround; do not silently change the pinned build without testing.

### Helper scope and integrity

The optional Bash helper installs **only DWProton**, after confirmation. It requires Bash 4+, GNU/Linux utilities (`curl`, `tar`, `xz`, `sha256sum`, `find`, `mktemp`, `mv`, `mkdir`, `rm`, `rmdir`) and an existing Steam directory. It does not install dependencies. `--check` only resolves paths; it is not a full compatibility or prerequisite test.

Pinned upstream artifact:

```text
Version: dwproton-11.0-20
Asset:   dwproton-11.0-20-x86_64.tar.xz
Bytes:   353132780
SHA256:  166747a792e18030c7629d95f0637ee0f07e467e52290cafc858d713d6e5d934
```

The digest was checked against the [upstream GitHub release API](https://api.github.com/repos/dawn-winery/dwproton-mirror/releases/tags/dwproton-11.0-20). A checksum checks the selected archive's integrity; it is **not** an independent publisher signature or an audit of third-party code. Downloads use HTTPS, including redirects. Extraction happens after checksum validation, into a private staging directory on the destination filesystem. A temporary lock prevents two helper instances from installing the same build concurrently. Existing destinations are never overwritten. An existing complete installation is reused after structural checks, not falsely reported as cryptographically verified.

Paths come from `$HOME`, optional `$XDG_DATA_HOME`, Steam aliases, or an explicit selection. Flatpak uses `$HOME/.var/app/com.valvesoftware.Steam/.local/share/Steam`. Aliases resolving to the same directory are deduplicated. Multiple distinct installations require a choice. Game detection only scans the selected Steam root's default `compatdata` and Home `Games`/`games` directories; no symlinks or secondary libraries are traversed. Inaccessible paths may print a warning.

No local GPU configuration, hardcoded user name, borrowed game AppID, global Wine prefix, account data, automatic log upload or game assets are included.

### Troubleshooting

| Symptom | Next safe action |
| --- | --- |
| DWProton missing in Steam | Exit Steam completely, reopen it, and confirm the tool was installed for the Steam instance being used. |
| Game exits immediately | Check the exact Proton version, launch option, real executable and Start In folder. Keep the error; do not randomly install .NET or DLLs. |
| SHA-256 mismatch | Stop. Do not remove the check. Report the upstream version and error. |
| Existing tool incomplete | Preserve it; do not overwrite or delete it automatically. Check which tool other games use before manual recovery. |
| Lock exists after a crash | Confirm no helper is running. An empty `.dwproton-11.0-20.install-lock` can then be removed with `rmdir`; never remove a live installation's lock. |
| Game file not found | Inspect the installer's actual destination. External Steam libraries and microSD cards are outside the helper's search scope. |
| Steam Flatpak cannot access a file | Prefer the installer's default prefix destination. Grant only the specific folder needed after reviewing Flatpak permissions; this helper does not change them. |
| Deck controls or suspend fail | Record the behavior and Steam Input layout. These features are not validated by reaching the menu. |

Do not distribute raw diagnostics publicly without reviewing their contents. Unit tests use fake archives and temporary folders, not the game or actual Steam prefixes.

## Français

### Pourquoi cette version de Proton ?

Le client s'arrêtait avant toute fenêtre avec Proton Experimental. La capture EventPipe a établi l'échec de chargement de `wminet_utils.dll`, suivi d'exceptions d'initialisation de `System.Management.WmiNetUtilsHelper` et `Intersect.Framework.SystemInformation.PlatformStatistics`. Cela ne permet pas de distinguer une DLL absente d'une dépendance impossible à charger. L'installation complète de .NET a ensuite échoué sur son prérequis .NET 4.0 x64, avec l'erreur MSI 1603 / `0x80070643`, sans cause interne déterminée.

Les [notes DWProton 11.0-18](https://github.com/dawn-winery/dwproton-mirror/releases/tag/dwproton-11.0-18) annoncent le rétroportage WMI pour **un autre programme**, pas une prise en charge de Saiyan Online. Sur le PC de référence, un préfixe neuf avec **DWProton 11.0-20** et l'override a ensuite permis d'atteindre la mise à jour et l'écran d'accueil. Le lancement utilisait un script local avec Steam Linux Runtime 4 ; le parcours exclusivement graphique reste à tester séparément. L'utilité de l'override seul n'a pas été isolée. Ne changez pas automatiquement la version figée sans validation.

### Périmètre et sécurité de l'assistant

Le script installe uniquement DWProton, après confirmation. Bash 4+ et les outils GNU/Linux cités plus haut sont nécessaires ; aucune dépendance n'est installée automatiquement. `--check` résout les chemins sans modifier de fichier, mais ne valide pas toute la compatibilité. Les constantes de l'archive et le SHA-256 figurent plus haut ; ils proviennent de l'API GitHub amont. L'empreinte contrôle l'intégrité de l'archive choisie, pas une signature indépendante ni la sûreté de tout son code.

HTTPS est imposé, redirections comprises. Le script extrait après vérification, utilise un dossier temporaire privé et un verrou, puis refuse tout écrasement. Une version déjà présente est contrôlée structurellement, sans prétendre revérifier son téléchargement. Les chemins sont adaptés au dossier personnel et au type de Steam ; deux installations distinctes imposent un choix. Aucune configuration GPU privée, aucun identifiant de jeu emprunté, aucune suppression de préfixe, aucun envoi de logs et aucun asset du jeu ne sont inclus.

### Dépannage

| Symptôme | Action prudente |
| --- | --- |
| DWProton absent dans Steam | Quitter complètement Steam, le rouvrir et vérifier que l'outil concerne la bonne installation Steam. |
| Fermeture immédiate | Vérifier version, option de lancement, véritable exécutable et dossier Début dans. Conserver l'erreur ; ne pas installer .NET ou des DLL au hasard. |
| SHA-256 incorrect | Arrêter. Ne pas supprimer la vérification. Signaler version et erreur. |
| Installation existante incomplète | La préserver. Aucun écrasement ou effacement automatique ; vérifier quels autres jeux l'utilisent avant réparation. |
| Verrou laissé après un arrêt brutal | Confirmer qu'aucun assistant ne fonctionne, puis retirer uniquement le verrou vide `.dwproton-11.0-20.install-lock` avec `rmdir`. Ne jamais retirer un verrou actif. |
| Exécutable introuvable | Examiner la destination réelle. Les bibliothèques supplémentaires et cartes microSD ne sont pas parcourues. |
| Accès refusé avec Steam Flatpak | Préférer le dossier par défaut dans le préfixe. N'autoriser qu'un dossier précis après examen des permissions ; le script ne les modifie pas. |
| Manette ou veille problématique sur Deck | Consigner le comportement et la configuration Steam Input. Le menu n'est pas une validation de ces fonctions. |

Relire et anonymiser les diagnostics avant toute publication. Les tests emploient des archives factices et des dossiers temporaires, pas le jeu ni des préfixes réels.

## Primary sources / Sources primaires

- [Official game download and installation information](https://www.saiyanonline.com/telecharger/)
- [DWProton 11.0-18 WMI backport](https://github.com/dawn-winery/dwproton-mirror/releases/tag/dwproton-11.0-18)
- [DWProton 11.0-20 release](https://github.com/dawn-winery/dwproton-mirror/releases/tag/dwproton-11.0-20)
- [Valve: locally installed Proton tools and launch options](https://github.com/ValveSoftware/Proton/blob/proton_11.0/README.md)
- [ProtonPlus installation](https://github.com/Vysp3r/ProtonPlus/blob/main/docs/installation.md) and [usage](https://github.com/Vysp3r/ProtonPlus/blob/main/docs/usage.md)
- [SteamOS Desktop FAQ](https://help.steampowered.com/en/faqs/view/671A-4453-E8D2-323C)
- [Steam Flatpak documentation](https://github.com/flathub/com.valvesoftware.Steam/wiki)

Public sources checked on 2027-01-01. Initial observed behavior comes from the maintainer's troubleshooting session, not an upstream compatibility certification.
Sources publiques vérifiées le 01/01/2027. Le résultat initial provient de la session de dépannage du mainteneur, pas d'une certification de compatibilité amont.
