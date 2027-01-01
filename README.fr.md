# Saiyan Online sur Linux et Steam Deck

[English](README.md) · **Français** · [Désinstallation / futur client natif](docs/UNINSTALL.fr.md)

Guide communautaire pour utiliser **le client Windows avec Steam et DWProton 11.0-20**. Ce n'est pas une version Linux officielle. DWProton est une version communautaire de Proton, distincte de celle de Valve.

> **Version de travail.** La mise à jour et l'arrivée à l'écran d'accueil ont été observées sur un PC Arch Linux le 1er janvier 2027. Le parcours ci-dessous, le nouvel assistant et le jeu sur Steam Deck restent à tester de bout en bout. Ne pas annoncer « Steam Deck vérifié ». [État réel des validations](docs/VALIDATION.md).

> **Premier lancement : patientez au minimum 2 à 3 minutes.** L'écran de mise à jour peut sembler figé alors que le jeu travaille. Ne fermez pas le jeu et n'en lancez pas une seconde copie simplement parce que l'image ne change pas. La mise à jour peut prendre davantage de temps ; voir l'étape 7.

## Les trois grandes étapes

1. Installer **DWProton 11.0-20** et redémarrer Steam.
2. Installer la version Windows de Saiyan Online avec Steam et l'option ci-dessous.
3. Faire pointer le même raccourci Steam vers le jeu installé, puis jouer.

Les manipulations sont détaillées ci-dessous. **La procédure d'installation ne demande ni Wine système, ni installation de .NET, ni mot de passe administrateur, ni modification de SteamOS, ni suppression de préfixe.**

## Avant de commencer

Il faut un PC Linux x86_64 ou un Steam Deck, Steam installé et ouvert au moins une fois, une connexion Internet et plusieurs gigaoctets disponibles pour les téléchargements, Proton et le jeu. Un clavier et une souris peuvent faciliter la première installation sur Deck, sans être indispensables au guide.

Vous avez déjà le dossier Windows du jeu ? Ignorez l'installateur : ajoutez directement **`Saiyan Online.exe`** à Steam, appliquez l'étape 4 et indiquez son dossier dans **Début dans**. Conservez les fichiers et sauvegardes existants.

### 1. Passer sur le bureau

**Steam Deck :** appuyez sur **STEAM → Marche/arrêt → Basculer vers le bureau**. **STEAM + X** ouvre le clavier virtuel lorsque Steam fonctionne. Restez en mode Bureau pendant l'installation.

**PC Linux :** utilisez votre bureau habituel et ouvrez Steam.

### 2. Installer DWProton

Ouvrez **Discover** sur Steam Deck, ou votre boutique Linux avec Flathub activé. Recherchez **ProtonPlus**, installez-le puis ouvrez-le. [Fiche officielle ProtonPlus](https://flathub.org/apps/com.vysp3r.ProtonPlus).

Dans ProtonPlus :

1. Sélectionnez l'installation Steam que vous utilisez. Si Steam natif et Steam Flatpak apparaissent tous les deux, ne changez pas d'installation uniquement pour ce jeu.
2. Ouvrez **Outils / Tools → Parcourir / Browse**, trouvez **DW-Proton** et installez **11.0-20**.
3. Une fois l'installation terminée, choisissez **Steam → Quitter**, puis rouvrez Steam. Fermer seulement sa fenêtre peut le laisser actif.

Conservez cette version précise pour le premier essai : « latest », Proton Experimental et GE-Proton ne sont pas interchangeables avec cette configuration. Les libellés peuvent varier légèrement selon la version de ProtonPlus.

**Autre méthode :** l'[assistant facultatif](#assistant-facultatif) ci-dessous installe exactement cette version sans ProtonPlus. Choisissez une seule méthode. Si cette version n'est plus disponible, signalez-le plutôt que de récupérer une archive ressemblante sur un autre site.

### 3. Télécharger l'installateur Windows

Ouvrez la [page officielle de téléchargement de Saiyan Online](https://www.saiyanonline.com/telecharger/) et choisissez **Télécharger pour Windows**. La page décrit actuellement un fichier **`SaiyanOnline-Setup.exe`**, pas un dossier de jeu en ZIP. Enregistrez-le dans Téléchargements ; ne le lancez pas directement depuis le navigateur.

Le téléchargement et les mises à jour du jeu restent sur le site officiel. Ce dépôt ne distribue pas les fichiers du jeu.

### 4. Ajouter l'installateur à Steam et le configurer

Dans Steam sur le bureau, cliquez sur **Ajouter un jeu → Ajouter un jeu non-Steam → Parcourir**. Ouvrez Téléchargements et sélectionnez **`SaiyanOnline-Setup.exe`**. Choisissez **Tous les fichiers** dans le filtre si nécessaire, puis **Ajouter les programmes sélectionnés**.

Faites un clic droit sur cette nouvelle entrée et ouvrez **Propriétés** :

- Dans **Compatibilité**, cochez **Forcer l'utilisation d'un outil de compatibilité Steam Play spécifique**, puis choisissez **DWProton 11.0-20**.
- Dans **Raccourci → Options de lancement**, collez exactement cette ligne :

```text
WINEDLLOVERRIDES='*wminet_utils=b' %command%
```

Cette ligne va dans les **options de lancement de Steam**, pas dans un terminal. Conservez `%command%` et les apostrophes. N'ajoutez pas de variables propres à NVIDIA : le guide doit aussi convenir au matériel AMD du Deck.

### 5. Installer le jeu

Cliquez sur **Jouer** pour lancer l'installateur. Suivez son assistant Windows.

**Lorsque l'assistant propose un dossier de destination**, un emplacement pratique avec Steam natif est `Games/SaiyanOnline` dans votre dossier personnel. Créez-le d'abord dans le gestionnaire de fichiers Linux. Dans le sélecteur de dossiers de l'installateur Windows, ouvrez **Z: → home → votre nom d'utilisateur → Games → SaiyanOnline**.

| Appareil | Exemple de destination Windows | Dossier Linux correspondant |
| --- | --- | --- |
| Steam Deck | `Z:\home\deck\Games\SaiyanOnline` | `/home/deck/Games/SaiyanOnline` |
| PC Linux | `Z:\home\VOTRE_NOM\Games\SaiyanOnline` | `/home/VOTRE_NOM/Games/SaiyanOnline` |

Ce sont des **emplacements proposés**, pas une affirmation sur le dossier par défaut. Ne saisissez jamais `VOTRE_NOM` littéralement. L'installateur peut créer un sous-dossier supplémentaire.

**Pas de choix de dossier, ou Steam installé en Flatpak ?** Gardez la destination Windows par défaut, puis utilisez **Retrouver l'exécutable installé**, ci-dessous. Garder le jeu dans le préfixe Steam évite d'ajouter de larges autorisations d'accès aux fichiers à Flatpak. Les écrans exacts de l'installateur Windows ne sont pas encore validés dans ce guide.

Terminez l'installation. Si une case **Lancer Saiyan Online** est proposée, décochez-la avant de fermer l'assistant : utilisez ensuite le raccourci Steam configuré.

### 6. Faire pointer la même entrée Steam vers le jeu installé

Retournez dans **Propriétés → Raccourci** pour **la même entrée**. Ne la supprimez pas et ne recréez pas une entrée d'installateur.

Cliquez sur **Parcourir** à côté de **Cible**, puis sélectionnez le véritable **`Saiyan Online.exe`** installé. Dans **Début dans**, indiquez le dossier qui le contient. Renommez l'entrée **Saiyan Online**. Conservez la compatibilité et l'option de lancement de l'étape 4.

Exemple, **uniquement si l'exécutable se trouve directement dans le dossier proposé sur Deck** :

```text
Cible :      "/home/deck/Games/SaiyanOnline/Saiyan Online.exe"
Début dans : "/home/deck/Games/SaiyanOnline"
```

Sur PC, utilisez votre véritable dossier personnel. S'il existe un sous-dossier, incluez-le dans les deux champs. Sélectionnez le fichier réel plutôt que de deviner. Utilisez des chemins absolus dans Steam, pas `$HOME`, `~` ou les exemples inchangés.

### 7. Lancer le jeu — la première mise à jour peut sembler figée

Cliquez sur **Jouer** et laissez le client terminer ses mises à jour.

> **Au tout premier lancement, patientez au minimum 2 à 3 minutes sans fermer le jeu.** L'écran peut afficher « Recherche de mises à jour, patiente un instant. » ou « Checking for updates » et sembler figé. La mise à jour peut continuer sans progression visible. Ne forcez pas la fermeture, ne cliquez pas sur Jouer en boucle et ne réinstallez pas Proton pour ce seul motif.

Cette indication de 2 à 3 minutes provient d'un retour utilisateur : **ce n'est pas une durée de fin garantie**. Le volume à télécharger, la connexion, le stockage et la réponse du serveur peuvent allonger l'attente. Si l'écran reste inchangé bien au-delà de cette première attente, vérifiez la connexion, l'espace disque et les éventuels journaux de mise à jour ou d'erreur avant de conclure à un plantage. Une activité réseau ou disque persistante justifie de patienter davantage. [Dépannage](docs/TECHNICAL.md).

L'écran d'accueil est le premier jalon ; vérifiez ensuite la connexion, l'entrée dans le monde, les déplacements, les combats et le son.

**Steam Deck :** après un lancement réussi sur le bureau, utilisez **Retour au mode Jeu / Return to Gaming Mode**. Retrouvez l'entrée dans **Bibliothèque → Non-Steam**. Les commandes à la manette, la lisibilité en 1280×800 et la veille/reprise sont **encore à valider** ; ne supposez pas que des commandes clavier deviennent automatiquement une configuration manette utilisable.

## Assistant facultatif

La méthode graphique avec ProtonPlus ne nécessite aucun script. Cet assistant sert à installer la version précise ou à retrouver le jeu lorsque l'installateur masque son emplacement.

Téléchargez ce dépôt avec **Code → Download ZIP**, puis extrayez-le. Ouvrez le dossier extrait dans votre gestionnaire de fichiers. Faites un clic droit dans une zone vide et choisissez **Ouvrir un terminal ici** ; sur Deck, cela ouvre Konsole. Examinez `scripts/install-dwproton.sh` avant de l'exécuter. Depuis ce dossier extrait :

```bash
# Aperçu en lecture seule : aucun téléchargement ni modification.
bash scripts/install-dwproton.sh --lang fr --check

# Installation de DWProton uniquement, avec demande de confirmation.
bash scripts/install-dwproton.sh --lang fr
```

Le script utilise votre dossier personnel et détecte Steam natif, ses alias symboliques et Steam Flatpak. Il télécharge l'archive amont figée en HTTPS, vérifie son SHA-256 enregistré, contrôle la DLL WMI x64 et n'écrase aucune installation existante. Si deux types de Steam sont présents, choisissez `--steam native` ou `--steam flatpak`. Une installation particulière peut être sélectionnée avec `--steam-root "/chemin/absolu/vers/Steam"`.

Il **n'installe pas** le jeu, ne modifie pas les raccourcis Steam, ne change pas le Proton par défaut, n'exécute pas les binaires téléchargés et ne touche à aucun préfixe. Redémarrez Steam, puis reprenez à l'étape 3. Python n'est nécessaire qu'aux mainteneurs pour les tests, pas aux joueurs.

### Retrouver l'exécutable installé

Une fois l'installateur Windows terminé, exécutez ceci depuis le dossier extrait du guide :

```bash
bash scripts/install-dwproton.sh --lang fr --find-game
```

Copiez les chemins **Cible** et **Début dans** affichés dans les champs de l'étape 6. S'il y a plusieurs candidats, choisissez votre nouvelle installation. La recherche lit le dossier `compatdata` par défaut du Steam sélectionné et vos dossiers `Games`/`games`. Elle **ne suit pas** les liens symboliques et ne parcourt pas les autres bibliothèques Steam ou cartes microSD ; sélectionnez manuellement un jeu installé ailleurs. Une recherche vide ne prouve pas l'absence du jeu.

## En cas de problème ou d'installation déjà modifiée

Un écran apparemment figé pendant la première mise à jour n'est pas le même symptôme qu'une fermeture immédiate : appliquez d'abord l'attente de l'étape 7.

N'installez pas `dotnet48` et ne supprimez pas de dossiers `compatdata` comme correctif générique. Un préfixe peut contenir des sauvegardes et réglages. Un ancien préfixe modifié par une installation .NET échouée peut nécessiter une récupération distincte, après sauvegarde. [Dépannage et sources](docs/TECHNICAL.md).

Indiquez la distribution/version SteamOS, le type d'installation Steam, la version exacte de Proton, la dernière étape réussie et l'erreur visible. Retirez les noms d'utilisateur, jetons, données de compte et chemins privés avant de partager les journaux. Aucun envoi automatique n'est effectué.

## Désinstaller ou passer à une future version Linux officielle

Suivez la [procédure de désinstallation pas à pas](docs/UNINSTALL.fr.md), commune aux PC Linux et au Steam Deck. Elle distingue le raccourci Steam, les fichiers du jeu, son préfixe Proton et l'outil DWProton partagé. Sauvegardez d'abord ; ne supprimez jamais tout `compatdata` ni une version de Proton utilisée par d'autres jeux.

Lorsqu'un client Linux natif officiel sera disponible, installez-le et testez-le séparément **avant** de retirer l'installation Windows fonctionnelle. Le guide indique quels réglages de compatibilité ne pas reprendre ; il ne suppose ni date de sortie native ni compatibilité garantie des sauvegardes ou configurations.

## Pour les mainteneurs

[Liste de validation](docs/VALIDATION.md) · [Contribuer](CONTRIBUTING.md) · [Guide anglais](README.md)

Ce dépôt est un guide de compatibilité indépendant, sans affiliation avec le jeu, Valve, DWProton ou les ayants droit de Dragon Ball. Les droits sur le jeu et les logiciels tiers restent à leurs propriétaires. Aucun asset du jeu, DLL ou binaire Proton n'est conservé ici.
