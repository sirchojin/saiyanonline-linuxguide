# Désinstaller Saiyan Online et son environnement Windows/Proton

[English](UNINSTALL.md) · **Français** · [Retour à l'installation](../README.fr.md)

Pour PC Linux et Steam Deck, y compris Steam Flatpak. Cette procédure retire **l'installation Windows locale décrite dans le guide**, pas votre compte en ligne. Aucun mot de passe administrateur ni script d'effacement automatique n'est nécessaire.

**Ne supprimez rien avant d'avoir identifié les dossiers du jeu et fait une sauvegarde.** Un préfixe Proton est l'environnement Windows du jeu ; il peut contenir le jeu, ses réglages, des identifiants mémorisés et des données locales. D'autres jeux peuvent utiliser la même version de DWProton. Ne supprimez jamais un dossier Steam, `steamapps`, `compatdata`, `shadercache`, `userdata` ou `compatibilitytools.d` entier.

## Pour passer plus tard à un client Linux natif officiel

Lorsqu'un client Linux natif sera officiellement disponible, consultez la [page de téléchargement officielle](https://www.saiyanonline.com/telecharger/) et suivez ses instructions. Cette section n'annonce ni sortie ni date de sortie.

Installez-le dans un **autre dossier** et, si nécessaire, créez un **raccourci Steam distinct**. Pour cet exécutable natif, ne forcez pas DWProton/Proton dans **Propriétés → Compatibilité**, et ne recopiez pas `WINEDLLOVERRIDES='*wminet_utils=b' %command%` ni les anciennes options de diagnostic. Suivez plutôt les consignes fournies avec la version native officielle.

Testez la connexion, l'entrée dans le monde, les commandes, le son et un nouveau lancement. Conservez l'installation Windows et sa sauvegarde jusqu'à ce que cela fonctionne. Ne supposez pas les réglages ou sauvegardes Windows/Linux interchangeables et ne copiez pas tout le préfixe Proton dans l'installation native.

## 1. Noter les emplacements avant de retirer le raccourci

Sur **Steam Deck**, utilisez **STEAM → Marche/arrêt → Basculer vers le bureau**. Sur PC, restez sur le bureau habituel. Fermez le jeu et son programme de mise à jour ; n'interrompez pas une mise à jour simplement parce que son premier écran semble figé.

Dans Steam sur le bureau, ouvrez **Propriétés → Raccourci** de l'entrée **Windows de Saiyan Online**. Copiez **Cible** et **Début dans** dans une note privée. Notez également la version de Proton sélectionnée. Conservez ce raccourci tant que son préfixe n'est pas identifié.

Identifiez le **préfixe exact** avec [la section ci-dessous](#identifier-le-bon-préfixe). Il s'agit généralement du dossier numéroté qui contient `pfx`, pas de tout `compatdata`. Si le jeu est installé hors du préfixe, notez les deux emplacements.

## 2. Sauvegarder les données

Choisissez **Steam → Quitter** et vérifiez que le jeu, sa mise à jour et toutes les fenêtres d'installation sont fermés. Sauvegardez le dossier exact du jeu et le préfixe identifié dans un emplacement distinct. Si le jeu est déjà installé dans ce préfixe, une sauvegarde du préfixe complet couvre les deux emplacements.

Utilisez la fonction de copie ou d'archivage du gestionnaire de fichiers en conservant les liens symboliques, sans les suivre. N'ouvrez pas les liens `dosdevices/z:`, `Desktop` ou `Documents` du préfixe pour y faire du « nettoyage » : ils peuvent pointer hors du préfixe. Vérifiez la présence de la sauvegarde avant de continuer. Conservez séparément les moyens de récupération du compte et les configurations de manette importantes ; ne publiez ni sauvegarde ni journaux privés.

## 3. Retirer seulement le raccourci Windows de Steam

Rouvrez Steam. Faites un clic droit sur **l'ancienne entrée Windows Saiyan Online**, puis choisissez **Gérer → Retirer le jeu non-Steam de votre bibliothèque** ; le libellé peut varier. S'il reste un raccourci distinct de l'ancien installateur, retirez-le aussi après avoir identifié et sauvegardé son préfixe. Ne touchez pas au nouveau raccourci Linux natif éventuel.

Choisissez ensuite à nouveau **Steam → Quitter**. Retirer un raccourci ne dispense pas de vérifier les fichiers restants. Les étapes suivantes ne concernent que les dossiers relevés auparavant.

## 4. Retirer les fichiers locaux restants du jeu

Ouvrez **Dolphin** sur Deck ou votre gestionnaire de fichiers habituel sur PC. Activez **Afficher les fichiers cachés** si nécessaire (`Ctrl+H` dans Dolphin).

| Élément à retirer | Dossier à sélectionner |
| --- | --- |
| Jeu installé hors de son préfixe | Uniquement le dossier dédié au jeu Windows noté à l'étape 1. Le guide proposait `Games/SaiyanOnline` dans le dossier personnel ; votre chemin réel peut être différent. Ne supprimez pas tout `Games`, ni un dossier partagé avec le nouveau client natif. |
| Environnement Proton dédié | Uniquement le dossier numéroté exact, `<ID>`, dans le bon `steamapps/compatdata`. Son retrait supprime aussi les fichiers du jeu éventuellement installés dans son `pfx/drive_c`. |
| Cache de shaders facultatif | Uniquement `steamapps/shadercache/<ID>` dans la bibliothèque Steam correspondante, s'il existe et si son association au raccourci est confirmée. Ne retirez jamais le dossier parent `shadercache`. |

Utilisez **Mettre à la corbeille**, plutôt qu'une commande d'effacement dans un terminal, lorsque le système de fichiers le permet. Si le gestionnaire ne propose qu'une suppression définitive, arrêtez-vous tant que la sauvegarde et le chemin sélectionné ne sont pas vérifiés. Si un dossier identifié a déjà disparu, passez-le ; ne choisissez pas un autre dossier numéroté à sa place.

**Préfixe partagé, plusieurs correspondances, `STEAM_COMPAT_DATA_PATH` personnalisé ou propriété incertaine ? Arrêtez-vous.** Ne retirez pas un préfixe entier utilisé par un autre jeu ou programme. Une désinstallation Windows ciblée dans cet environnement partagé nécessite des instructions distinctes. Les anciens préfixes d'essai et sauvegardes `before-dotnet48` ne doivent être retirés que si vous établissez qu'ils appartiennent à Saiyan Online et ne contiennent plus rien d'utile.

## 5. Retirer DWProton seulement s'il n'est plus utilisé ailleurs

Vérifiez d'abord **Propriétés → Compatibilité** des autres jeux et le choix de l'outil de compatibilité par défaut dans Steam. La vue **Jeux / Games** de ProtonPlus peut aider à examiner les outils attribués. Si un autre jeu ou le réglage par défaut dépend encore de cette version de DWProton, conservez-la, ou changez volontairement ce réglage et testez les jeux concernés d'abord.

Steam et ses jeux étant fermés, ouvrez **ProtonPlus**, sélectionnez la bonne installation Steam, puis **Outils / Tools → Installés / Installed**. Retirez **uniquement DWProton 11.0-20** avec l'action de suppression de cette version. N'utilisez pas une suppression groupée.

Si vous l'avez installé avec l'assistant du guide et que ProtonPlus ne l'affiche pas, mettez seulement `compatibilitytools.d/dwproton-11.0-20` à la corbeille, dans le bon dossier Steam, après les mêmes vérifications. Les [emplacements habituels](#emplacements-habituels) figurent ci-dessous. Un dossier portant un autre nom doit être identifié, pas deviné.

Conservez Steam, les autres versions de Proton, les paquets Steam Linux Runtime et les pilotes graphiques. Ce sont des composants partagés, pas des éléments jetables propres au jeu. Désinstaller ProtonPlus lui-même ne remplace pas le retrait de l'installation séparée de DWProton.

## 6. Nettoyer les téléchargements et assistants facultatifs

Retirez seulement les fichiers téléchargés ou créés pour cette installation et devenus inutiles : `SaiyanOnline-Setup.exe`, l'archive téléchargée de DWProton, le dossier extrait du guide, les scripts d'aide ou de lancement et les journaux ou traces de diagnostic de Saiyan Online. Ne supprimez pas tous les fichiers `.exe`, `.log` ou `.tar.gz` du dossier personnel.

ProtonPlus et Protontricks peuvent être désinstallés depuis Discover ou le gestionnaire d'applications **uniquement si vous ne les utilisez plus pour autre chose**. Protontricks n'est pas un prérequis du jeu ; il a pu servir seulement à identifier le préfixe ou à un ancien diagnostic. Ne retirez pas les paquets Wine/Proton partagés et ne réinitialisez pas toutes les autorisations Steam Flatpak pour ce nettoyage.

Après vérification de la sauvegarde et, le cas échéant, du client natif, supprimez définitivement les éléments sélectionnés de la corbeille pour récupérer l'espace. Examinez son contenu plutôt que d'effacer aveuglément des éléments sans rapport. Les sauvegardes conservées occupent toujours de la place ; retirez-les plus tard, uniquement lorsqu'elles ne sont plus utiles.

À la fin, le raccourci Windows, les fichiers et le préfixe dédiés au jeu ainsi que son cache confirmé sont retirés ; DWProton et les applications d'aide ne le sont que s'ils sont inutilisés. Cette procédure ne demande aucune suppression de compte en ligne.

## Identifier le bon préfixe

### La Cible Steam contient déjà `compatdata`

Une cible comme `.../steamapps/compatdata/<ID>/pfx/drive_c/.../Saiyan Online.exe` désigne directement un candidat. Notez le chemin complet `.../steamapps/compatdata/<ID>`. `<ID>` désigne **le vrai numéro sur votre appareil**, jamais un identifiant copié depuis le guide d'un autre joueur.

Vérifiez qu'il s'agit bien du raccourci et de l'installation à retirer, et que le préfixe leur est dédié. Ne confondez pas `pfx/drive_c` avec le dossier Linux du jeu en appliquant le tableau de suppression.

### Le jeu est installé hors de `compatdata`

Un chemin comme `/home/deck/Games/SaiyanOnline/Saiyan Online.exe` **n'identifie pas le préfixe**. Ne devinez pas son numéro à partir de la taille, de la date ou d'une capture d'un autre joueur.

Si Protontricks est déjà installé, sa recherche en lecture seule peut identifier le raccourci. Sinon, c'est un outil facultatif disponible dans Discover sur Deck/Flathub ; il ne s'agit **pas** d'installer .NET ni de lancer une action Winetricks. Ouvrez Konsole/Terminal et utilisez **une seule** de ces commandes, selon l'installation de Protontricks :

```bash
# Installation native de Protontricks :
protontricks -s Saiyan
```

```bash
# Installation Flatpak de Protontricks, fréquente sur Deck :
flatpak run com.github.Matoking.protontricks -s Saiyan
```

Repérez le raccourci exact du jeu Windows ou de son installateur et notez son ID. Recherchez cet ID dans l'installation ou la bibliothèque Steam réellement utilisée. Si le nom, la bibliothèque ou plusieurs résultats rendent la correspondance ambiguë, arrêtez-vous et demandez de l'aide. Une recherche vide n'autorise pas à supprimer un préfixe au hasard. Faites cette recherche **avant** de retirer le raccourci Steam.

### Emplacements habituels

`~` désigne ci-dessous le dossier personnel : généralement `/home/deck` sur Deck et `/home/VOTRE_NOM` sur PC. Ce sont des emplacements où chercher, **pas des commandes à exécuter ni des dossiers à supprimer intégralement**.

| Installation Steam | Dossier Steam habituel |
| --- | --- |
| Steam Deck / Steam Linux natif | `~/.local/share/Steam` |
| Alias natifs, lorsqu'ils existent | `~/.steam/steam` ou `~/.steam/root` peuvent désigner le même dossier ; ne les comptez pas comme des installations distinctes. |
| Steam Flatpak | `~/.var/app/com.valvesoftware.Steam/.local/share/Steam` |

Dans le vrai dossier Steam, recherchez `steamapps/compatdata/<ID>` et `compatibilitytools.d/dwproton-11.0-20`. Une bibliothèque secondaire ou une carte microSD peut contenir `steamapps/compatdata/<ID>` ailleurs. Les dossiers personnalisés, emplacements XDG et chemins de compatibilité imposés priment sur ces exemples ; relevez le vrai chemin au lieu de supprimer toutes les occurrences d'un ID. L'option `--check` de l'assistant indique le dossier Steam qu'il sélectionne, mais `--find-game` seul ne détermine pas le préfixe actif d'un jeu installé à l'extérieur.

## Périmètre et références

Il s'agit d'instructions manuelles et sélectives. Aucune suppression n'a été exécutée pour valider cette documentation ; elle n'ajoute pas de validation de compatibilité Steam Deck ou client natif. Conservez à l'esprit l'[état des validations](VALIDATION.md).

- [Protontricks : recherche des jeux en lecture seule, chemins de compatibilité personnalisés et installation](https://github.com/Matoking/protontricks#usage)
- [ProtonPlus : retrait d'une version installée et outils attribués aux jeux](https://github.com/Vysp3r/ProtonPlus/blob/main/docs/usage.md)
- [Valve : outils Proton locaux et options de lancement par jeu](https://github.com/ValveSoftware/Proton/blob/proton_11.0/README.md)
- [Documentation Steam Flatpak](https://github.com/flathub/com.valvesoftware.Steam/wiki)
