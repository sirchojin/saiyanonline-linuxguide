#!/usr/bin/env bash
# Optional helper: install a pinned Proton build, or locate an installed game.
# No system packages, Steam configuration changes, or prefix deletion.

VERSION='dwproton-11.0-20'
ARCHIVE="${VERSION}-x86_64.tar.xz"
SHA256='166747a792e18030c7629d95f0637ee0f07e467e52290cafc858d713d6e5d934'
URL="https://github.com/dawn-winery/dwproton-mirror/releases/download/$VERSION/$ARCHIVE"
LANGUAGE=en
case "${LC_ALL:-${LC_MESSAGES:-${LANG:-en}}}" in fr*) LANGUAGE=fr ;; esac
STEAM_KIND=auto
STEAM_ROOT=''
MODE=install
ASSUME_YES=0
WORK=''
LOCK=''
LOCK_OWNED=0
TOOLS=''

say() { if [[ $LANGUAGE == fr ]]; then printf '%s\n' "$2"; else printf '%s\n' "$1"; fi; }
fail() { say "$1" "$2" >&2; exit 1; }

usage() {
    say 'Saiyan Online: optional DWProton setup helper' 'Saiyan Online : assistant facultatif pour DWProton'
    printf '\n  bash scripts/install-dwproton.sh [--lang en|fr] [--check | --find-game]\n'
    printf '       [--steam native|flatpak | --steam-root /absolute/path] [--yes]\n\n'
    say '--check      Show the destination without writing files or using the network.' \
        '--check      Afficher la destination sans écrire ni accéder au réseau.'
    say '--find-game  Find Saiyan Online.exe and show the actual Steam shortcut paths.' \
        '--find-game  Retrouver Saiyan Online.exe et afficher les chemins du raccourci.'
    say '--yes        Skip the installation confirmation (never bypass verification).' \
        '--yes        Ne pas demander confirmation (ne désactive aucune vérification).'
    say 'Install Steam and open it once first. Never run this script with sudo.' \
        "Installer Steam et l'ouvrir une fois auparavant. Ne pas utiliser sudo."
}

# Resolve symlink aliases so one native Steam installation is not counted twice.
resolve_steam() {
    local candidate actual known duplicate
    local -a candidates=() roots=()
    if [[ -n $STEAM_ROOT ]]; then
        [[ $STEAM_ROOT == /* && -d "$STEAM_ROOT/steamapps" ]] ||
            fail 'Invalid Steam root: expected an absolute path containing steamapps.' \
                 'Racine Steam invalide : chemin absolu contenant steamapps attendu.'
        STEAM_ROOT=$(cd -- "$STEAM_ROOT" && pwd -P)
        return
    fi
    if [[ $STEAM_KIND != flatpak ]]; then
        candidates+=("${XDG_DATA_HOME:-$HOME/.local/share}/Steam" \
            "$HOME/.local/share/Steam" "$HOME/.steam/root" "$HOME/.steam/steam")
    fi
    if [[ $STEAM_KIND != native ]]; then
        candidates+=("$HOME/.var/app/com.valvesoftware.Steam/.local/share/Steam")
    fi
    for candidate in "${candidates[@]}"; do
        [[ -d "$candidate/steamapps" ]] || continue
        actual=$(cd -- "$candidate" && pwd -P)
        duplicate=0
        for known in "${roots[@]}"; do [[ $actual != "$known" ]] || duplicate=1; done
        (( duplicate )) || roots+=("$actual")
    done
    ((${#roots[@]})) || fail 'Steam not found. Open Steam once, or use --steam-root.' \
        'Steam introuvable. Ouvrir Steam une fois ou utiliser --steam-root.'
    if ((${#roots[@]} != 1)); then
        printf '%s\n' "${roots[@]}" >&2
        fail 'Several Steam installations found. Choose --steam native or --steam flatpak (or --steam-root).' \
             'Plusieurs installations Steam : choisir --steam native ou --steam flatpak (ou --steam-root).'
    fi
    STEAM_ROOT=${roots[0]}
}

valid_tool() {
    local root=$1 dll
    [[ -d $root && ! -L $root && -x "$root/proton" &&
       -f "$root/compatibilitytool.vdf" && -f "$root/toolmanifest.vdf" ]] || return 1
    dll=$(find "$root" \( -type f -o -type l \) \
        -path '*/x86_64-windows/wminet_utils.dll' -print -quit)
    [[ -n $dll && -r $dll ]]
}

cleanup() {
    # Only remove the private temporary directory created by this invocation.
    if [[ -n $WORK && -n $TOOLS && $WORK == "$TOOLS"/.saiyanonline-install.* ]]; then
        rm -rf -- "$WORK"
    fi
    if (( LOCK_OWNED )); then rmdir -- "$LOCK" 2>/dev/null || true; fi
}

install_tool() {
    local dest="$STEAM_ROOT/compatibilitytools.d/$VERSION" cmd root member
    local -a manifests=()
    if [[ -e $dest || -L $dest ]]; then
        valid_tool "$dest" || fail "Existing incomplete installation; nothing overwritten: $dest" \
            "Installation existante incomplète ; aucun écrasement : $dest"
        say "Already present; structure checked, original download not re-verified: $dest" \
            "Déjà présent ; structure vérifiée, téléchargement initial non revérifié : $dest"
        return
    fi
    for cmd in curl tar xz sha256sum find mktemp mv mkdir rm rmdir; do
        command -v "$cmd" >/dev/null || fail "Missing command: $cmd. Use ProtonPlus instead." \
            "Commande absente : $cmd. Utiliser ProtonPlus à la place."
    done
    TOOLS="$STEAM_ROOT/compatibilitytools.d"
    mkdir -p -- "$TOOLS"
    LOCK="$TOOLS/.${VERSION}.install-lock"
    mkdir -- "$LOCK" 2>/dev/null || fail 'Another installation or an old lock exists. Nothing overwritten.' \
        "Une autre installation ou un ancien verrou existe. Aucun écrasement."
    LOCK_OWNED=1
    trap cleanup EXIT
    trap 'exit 130' INT
    trap 'exit 143' TERM
    WORK=$(mktemp -d "$TOOLS/.saiyanonline-install.XXXXXXXX")
    say "Downloading $VERSION (about 353 MB)..." "Téléchargement de $VERSION (environ 353 Mo)..."
    curl --fail --location --retry 3 --connect-timeout 30 \
        --proto '=https' --proto-redir '=https' --output "$WORK/$ARCHIVE" "$URL"
    printf '%s  %s\n' "$SHA256" "$WORK/$ARCHIVE" | sha256sum --check --status - ||
        fail 'SHA-256 mismatch. Installation stopped; do not bypass this check.' \
             'SHA-256 incorrect. Installation arrêtée ; ne pas contourner cette vérification.'
    # Do not extract an unreadable archive or parent/absolute member paths.
    tar -tJf "$WORK/$ARCHIVE" > "$WORK/members.txt"
    while IFS= read -r member; do
        case "$member" in /*|..|../*|*/../*|*/..) fail 'Unsafe archive member path.' 'Chemin dangereux dans l’archive.' ;; esac
    done < "$WORK/members.txt"
    mkdir -- "$WORK/extracted"
    tar -xJf "$WORK/$ARCHIVE" -C "$WORK/extracted" --no-same-owner --no-same-permissions
    mapfile -d '' -t manifests < <(find "$WORK/extracted" -maxdepth 3 -type f \
        -name compatibilitytool.vdf -print0)
    ((${#manifests[@]} == 1)) || fail 'Unexpected archive layout.' "Structure d’archive inattendue."
    root=${manifests[0]%/*}
    valid_tool "$root" || fail 'Incomplete Proton archive: executable, manifest or x64 WMI DLL missing.' \
        'Archive Proton incomplète : exécutable, manifeste ou DLL WMI x64 absent.'
    # Staging and destination share a filesystem. Never replace an existing tool.
    mv -T -n -- "$root" "$dest"
    [[ ! -e $root ]] || fail 'The destination appeared during installation; it was not overwritten.' \
        'La destination est apparue pendant l’installation ; elle n’a pas été écrasée.'
    say "Installed: $dest" "Installé : $dest"
}

find_game() {
    local base exe count=0
    # Do not follow drive_z symlinks into the rest of the user's filesystem.
    for base in "$STEAM_ROOT/steamapps/compatdata" "$HOME/Games" "$HOME/games"; do
        [[ -d $base ]] || continue
        while IFS= read -r -d '' exe; do
            count=$((count + 1))
            say 'Candidate — confirm it belongs to your installation:' 'Candidat — vérifier qu’il s’agit de votre installation :'
            say "Target: \"$exe\"" "Cible : \"$exe\""
            say "Start In: \"${exe%/*}\"" "Début dans : \"${exe%/*}\""
            printf '\n'
        done < <(find "$base" -type f -iname 'Saiyan Online.exe' -print0)
    done
    (( count )) || fail 'No executable found in the default locations. Select the actual game folder manually; other Steam libraries are not searched.' \
        'Aucun exécutable dans les emplacements habituels. Choisir le dossier réel manuellement ; les autres bibliothèques Steam ne sont pas parcourues.'
}

main() {
    set -euo pipefail
    local answer option
    while (($#)); do
        option=$1
        case "$option" in
            --lang|--steam|--steam-root)
                (($# >= 2)) || fail "Missing value: $option" "Valeur manquante : $option"
                case "$option" in
                    --lang) LANGUAGE=$2; [[ $LANGUAGE == en || $LANGUAGE == fr ]] ||
                        fail 'Language must be en or fr.' 'La langue doit être en ou fr.' ;;
                    --steam) STEAM_KIND=$2; [[ $STEAM_KIND == native || $STEAM_KIND == flatpak ]] ||
                        fail 'Steam type must be native or flatpak.' 'Le type Steam doit être native ou flatpak.' ;;
                    --steam-root) STEAM_ROOT=$2 ;;
                esac
                shift 2 ;;
            --check|--find-game)
                [[ $MODE == install ]] || fail 'Choose only one mode.' 'Choisir un seul mode.'
                MODE=${option#--}; shift ;;
            --yes) ASSUME_YES=1; shift ;;
            -h|--help) usage; return ;;
            *) fail "Unknown option: $option" "Option inconnue : $option" ;;
        esac
    done
    [[ $(uname -s) == Linux && $(uname -m) == x86_64 ]] ||
        fail 'This helper targets x86_64 Linux and Steam Deck only.' 'Cet assistant cible uniquement Linux x86_64 et Steam Deck.'
    [[ -n ${HOME:-} && $HOME == /* && -d $HOME ]] || fail 'Invalid HOME.' 'HOME invalide.'
    if [[ $MODE == install ]] && (( EUID == 0 )); then
        fail 'Do not run the installer as root or with sudo.' 'Ne pas installer en root ni avec sudo.'
    fi
    resolve_steam
    printf 'Steam: %s\nDWProton: %s/compatibilitytools.d/%s\n' "$STEAM_ROOT" "$STEAM_ROOT" "$VERSION"
    if [[ $MODE == find-game ]]; then find_game; return; fi
    if [[ $MODE == check ]]; then
        say 'Read-only check completed. No files written and no network request made.' \
            'Vérification en lecture seule terminée. Aucun fichier écrit ni requête réseau.'
        return
    fi
    if (( ! ASSUME_YES )); then
        say 'Install this community Proton build here? No Steam prefixes will be changed. [y/N]' \
            'Installer ici cette version communautaire de Proton ? Aucun préfixe Steam ne sera modifié. [o/N]'
        [[ -t 0 ]] || fail 'Interactive confirmation required; use --yes for unattended installation.' \
            'Confirmation interactive nécessaire ; utiliser --yes pour une installation non interactive.'
        read -r answer
        case "$answer" in y|Y|yes|o|O|oui) ;; *) say 'Cancelled.' 'Annulé.'; return ;; esac
    fi
    install_tool
    say 'Exit Steam completely, then reopen it. Continue with the guide to install the game.' \
        'Quitter complètement Steam puis le rouvrir. Continuer le guide pour installer le jeu.'
    say 'Steam launch options (not a terminal command):' 'Options de lancement Steam (pas une commande à exécuter) :'
    printf "WINEDLLOVERRIDES='*wminet_utils=b' %%command%%\n"
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then main "$@"; fi
