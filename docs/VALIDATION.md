# Validation / Validation

[English](../README.md) · [Français](../README.fr.md)

## Observed baseline / Référence observée

On 2027-01-01, the maintainer showed the updater downloading files, then the actual Saiyan Online title screen on Arch Linux. The working configuration used DWProton 11.0-20, a fresh prefix, the builtin WMI override and a local launcher script with Steam Linux Runtime 4. This is **not** a fresh-install Steam GUI or Steam Deck test.

Le 01/01/2027, le mainteneur a montré le téléchargement des mises à jour puis l'écran d'accueil du jeu sous Arch Linux. La configuration utilisait DWProton 11.0-20, un préfixe neuf, l'override WMI intégré et un lanceur local avec Steam Linux Runtime 4. Ce n'est **pas** un test d'installation neuve via l'interface Steam ou sur Steam Deck.

| Check / Contrôle | Status / État |
| --- | --- |
| Original Arch setup: updater and title screen / configuration initiale : mise à jour et accueil | Observed / observé |
| New helper Bash syntax / syntaxe Bash du nouvel assistant | Passed locally / réussie localement |
| New helper offline test suite / tests hors ligne du nouvel assistant | 26 tests passed locally / 26 tests réussis localement |
| ShellCheck static analysis / analyse statique ShellCheck | Not run: unavailable in the test environment / non exécutée : outil indisponible |
| Actual upstream archive with the new helper / archive réelle avec le nouvel assistant | Not executed / non exécuté |
| Full Steam GUI instructions from a clean setup / parcours graphique depuis zéro | Pending / à faire |
| Account login and world entry / connexion et entrée dans le monde | Not reported / non rapportées |
| Sustained gameplay, audio, combat / session prolongée, son, combats | Not reported / non rapportés |
| Steam Deck Desktop and Gaming Mode / modes Bureau et Jeu sur Deck | Pending / à faire |
| Deck controls, text, suspend/resume / commandes, texte, veille et reprise | Pending / à faire |
| Steam Flatpak detection / détection Steam Flatpak | Offline tests passed / tests hors ligne réussis |
| Steam Flatpak end-to-end / parcours Flatpak réel | Pending / à faire |
| WMI override necessary on this build? / override WMI indispensable ? | Not isolated / non isolé |

## Run local checks / Exécuter les contrôles

From the repository folder / Depuis le dossier du dépôt :

```bash
bash -n scripts/install-dwproton.sh
python3 -m unittest discover -s tests -v
```

Python uses only its standard library. The suite creates temporary Home directories with spaces, fake archives and a fake `curl`. It checks aliases, explicit paths, native/Flatpak ambiguity, read-only modes, checksum rejection, missing WMI DLLs, malformed archives, existing installations, locks and executable discovery. It does not execute Proton or perform network requests. A root-refusal test is skipped when the test runner is not root; running tests as root is not required.

Python n'utilise que sa bibliothèque standard. La suite crée des dossiers personnels temporaires avec espaces, des archives factices et un faux `curl`. Elle contrôle les alias, chemins explicites, ambiguïtés natif/Flatpak, modes en lecture seule, empreintes incorrectes, DLL absente, archives incorrectes, installations existantes, verrous et recherche d'exécutable. Aucun Proton ni accès réseau n'est exécuté. Le test du refus root est ignoré lorsque les tests tournent sans root ; il n'est pas nécessaire de lancer les tests en root.

## Before squash-merging dev into main / Avant fusion squash de dev vers main

- [ ] Review both languages for matching instructions and limitations. / Relire la concordance des deux langues.
- [ ] Run the local checks against the final commit. / Exécuter les contrôles sur le commit final.
- [ ] Run the helper as a normal user with the real pinned archive; rerun to confirm no overwrite. / Tester l'archive réelle sans root, puis le second lancement sans écrasement.
- [ ] Complete the graphical guide from the official Windows installer on a Linux PC, without borrowing an existing configured prefix. / Suivre tout le guide sur PC depuis l'installateur officiel, sans préfixe préconfiguré.
- [ ] Complete the same procedure on Steam Deck, including Gaming Mode and a restart. / Même contrôle sur Deck, avec mode Jeu et redémarrage.
- [ ] Test login, world entry, sound, movement and combat; record Steam Input behavior. / Vérifier connexion, monde, son, déplacements, combats et Steam Input.
- [ ] Test Flatpak end-to-end or keep its experimental status explicit. / Tester Flatpak ou conserver explicitement son statut expérimental.
- [ ] Check that no private logs, account data, personal paths or game assets are committed. / Vérifier l'absence de données privées et assets du jeu.
- [ ] Select the publication license and confirm repository visibility before public distribution. / Choisir la licence et confirmer la visibilité du dépôt avant diffusion publique.

No auto-merge is configured. A green local unit-test run is not sufficient to clear the device tests. Merge using **Squash and merge** only after reviewing the remaining checks.
Aucune fusion automatique n'est configurée. Des tests unitaires locaux réussis ne remplacent pas les essais matériels. Utiliser **Squash and merge** uniquement après examen des contrôles restants.

## Record a manual test / Consigner un test manuel

```text
Date:
Commit:
Device / appareil:
Distribution or SteamOS version:
Steam: native / Flatpak
Proton version:
Fresh setup or existing game folder / nouvelle installation ou dossier existant:
GUI guide or helper / guide graphique ou assistant:
Actual install location (redacted) / destination anonymisée:
Updater / mise à jour:
Title screen / accueil:
Login and world / connexion et monde:
Movement, combat, sound / déplacements, combats, son:
Controller layout / configuration manette:
Gaming Mode / mode Jeu:
Suspend-resume / veille-reprise:
Session duration / durée:
Issues / problèmes:
```
