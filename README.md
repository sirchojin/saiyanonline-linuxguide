# Saiyan Online on Linux & Steam Deck

**English** · [Français](README.fr.md) · [Uninstall / switch to a future native client](docs/UNINSTALL.md)

Community setup guide for the **Windows client through Steam and DWProton 11.0-20**. This is not an official Linux release, and DWProton is a community Proton build, not Valve's official build.

> **Development draft.** Updating the game and reaching its title screen were observed on one Arch Linux PC on 2027-01-01. The instructions below, the new helper and Steam Deck gameplay still need end-to-end testing. Do not describe this as “Steam Deck verified”. [What has actually been tested](docs/VALIDATION.md).

> **First launch: allow at least 2–3 minutes.** The update screen can look frozen while the game is updating. Do not close it or launch another copy just because the picture is not changing. Updates can take longer; see step 7.

## The three stages

1. Install **DWProton 11.0-20** and restart Steam.
2. Install the Windows version of Saiyan Online through Steam with the launch option below.
3. Point the same Steam shortcut at the installed game and play.

The detailed steps follow. **No system Wine installation, .NET installation, administrator password, SteamOS modification or prefix deletion is part of the installation procedure.**

## Before you begin

You need an x86_64 Linux PC or a Steam Deck, Steam already installed and opened at least once, Internet access and several gigabytes of free space for downloads, Proton and the game. A keyboard/mouse can make first-time setup easier on Deck but is not required for the guide.

Already have the Windows game folder? Skip the Windows installer: add your existing **`Saiyan Online.exe`** to Steam, apply step 4 and use its containing folder for **Start In**. Keep the existing game files and saves.

### 1. Open the desktop

**Steam Deck:** press **STEAM → Power → Switch to Desktop**. Use **STEAM + X** for the on-screen keyboard while Steam is running. Stay in Desktop Mode during installation.

**Linux PC:** use your normal desktop and open Steam.

### 2. Install DWProton

Open **Discover** on Steam Deck, or your Linux app store with Flathub enabled. Search for **ProtonPlus**, install it and open it. [Official ProtonPlus listing](https://flathub.org/apps/com.vysp3r.ProtonPlus).

Inside ProtonPlus:

1. Select the Steam installation you actually use. If both native Steam and Steam Flatpak appear, do not choose a different installation just for this game.
2. Open **Tools → Browse**, find **DW-Proton** and install **11.0-20**.
3. Wait for installation to finish. Choose **Steam → Exit** in Steam, then reopen Steam. Closing its window alone may leave it running.

Use the exact version for the first test; “latest”, Proton Experimental and GE-Proton are not interchangeable with this tested configuration. Menu labels may differ slightly by ProtonPlus version.

**Alternative:** the [optional helper](#optional-helper) below installs this exact build without ProtonPlus. Use one method, not both. If the build is no longer available, report it rather than downloading a similarly named archive from an unrelated website.

### 3. Download the Windows installer

Open the [official Saiyan Online download page](https://www.saiyanonline.com/telecharger/) and select **Download for Windows**. The official page currently describes a file named **`SaiyanOnline-Setup.exe`**, not a ZIP game folder. Save it in Downloads; do not run it directly from the browser.

The game's downloads and updates remain on the official website. This repository does not distribute game files.

### 4. Add the installer to Steam and configure it

In desktop Steam, select **Add a Game → Add a Non-Steam Game → Browse**. Open Downloads and select **`SaiyanOnline-Setup.exe`**. Select **All Files** in the file filter if necessary, then **Add Selected Programs**.

Right-click that new library entry and choose **Properties**:

- Under **Compatibility**, tick **Force the use of a specific Steam Play compatibility tool** and select **DWProton 11.0-20**.
- Under **Shortcut → Launch Options**, paste this exact line:

```text
WINEDLLOVERRIDES='*wminet_utils=b' %command%
```

This goes in **Steam Launch Options**, not in a terminal. Keep `%command%` and the quotes. Do not add NVIDIA-specific environment variables: the guide must also work on Deck's AMD hardware.

### 5. Install the game

Click **Play** on the installer entry. Follow the Windows installation wizard.

**When the wizard lets you choose a destination**, a convenient native-Steam location is a folder named `Games/SaiyanOnline` inside your Home folder. Create it in the Linux file manager first. In the Windows installer's folder browser, select **Z: → home → your username → Games → SaiyanOnline**.

| Device | Example Windows destination | Corresponding Linux folder |
| --- | --- | --- |
| Steam Deck | `Z:\home\deck\Games\SaiyanOnline` | `/home/deck/Games/SaiyanOnline` |
| Linux PC | `Z:\home\YOUR_USER\Games\SaiyanOnline` | `/home/YOUR_USER/Games/SaiyanOnline` |

These are **suggested locations**, not a claim about the installer's default path. Never type `YOUR_USER` literally. The installer may create an additional subfolder.

**No destination choice, or using Steam Flatpak?** Keep the Windows default destination and use the read-only **Find the installed executable** helper below after installation. Keeping the game inside the Steam prefix avoids adding broad Flatpak filesystem permissions. The Windows installer's exact screens have not yet been validated in this guide.

Finish the installation. If offered **Launch Saiyan Online**, uncheck it before closing the wizard; start it through the configured Steam entry instead.

### 6. Point the same Steam entry at the installed game

Return to **Properties → Shortcut** for the **same entry**; do not remove it or create a new installer entry.

Use **Browse** next to **Target** to select the actual installed **`Saiyan Online.exe`**. Set **Start In** to the folder containing it, then rename the entry **Saiyan Online**. Keep the compatibility setting and launch option from step 4.

For example, **only if the executable is directly in the suggested Deck folder**:

```text
Target:   "/home/deck/Games/SaiyanOnline/Saiyan Online.exe"
Start In: "/home/deck/Games/SaiyanOnline"
```

On PC, use your real Home directory. If there is a subfolder, include it in both fields. Select the actual file instead of guessing. Use absolute paths in Steam, not `$HOME`, `~` or the examples unchanged.

### 7. Start the game — the first update can look frozen

Click **Play** and allow the client to finish its own updates.

> **On the very first launch, wait at least 2–3 minutes without closing the game.** It may display “Recherche de mises à jour, patiente un instant.” or “Checking for updates” on a seemingly frozen screen. The updater can still be working without a visible progress change. Do not force-close it, repeatedly click Play or reinstall Proton just for this reason.

The 2–3 minute waiting guidance comes from a community report, **not a guaranteed completion time**. Download size, connection speed, storage and server response can make it take longer. If it remains unchanged well beyond that initial wait, check the connection, free disk space and any update/error logs before concluding that it crashed. Continued network or disk activity is a reason to allow more time. [Troubleshooting](docs/TECHNICAL.md).

Reaching the title screen is the first milestone; then test login, entering the world, movement, combat and sound.

**Steam Deck:** after a successful desktop launch, use **Return to Gaming Mode** on the desktop. Find the entry in **Library → Non-Steam**. Controller layout, readability at 1280×800 and suspend/resume are **not yet validated**; do not assume keyboard controls automatically become a usable controller layout.

## Optional helper

The graphical ProtonPlus route above requires no script. This helper is for installing the exact build or finding the game when the Windows installer hides its destination.

Download this repository with **Code → Download ZIP** and extract it. Open the extracted folder in your file manager. Right-click its empty area and select **Open Terminal Here** (on Deck, this opens Konsole). Inspect `scripts/install-dwproton.sh` before running it. Run from that extracted folder:

```bash
# Read-only preview: no download and no files changed.
bash scripts/install-dwproton.sh --lang en --check

# Install DWProton only; asks for confirmation.
bash scripts/install-dwproton.sh --lang en
```

The script uses your Home directory and detects native Steam, symlink aliases and Steam Flatpak. It downloads the pinned upstream archive over HTTPS, verifies its pinned SHA-256, checks the x64 WMI DLL and never overwrites an existing installation. If both Steam types are installed, choose explicitly with `--steam native` or `--steam flatpak`. A custom Steam root can be selected with `--steam-root "/absolute/path/to/Steam"`.

It **does not** install the game, edit Steam shortcuts, change Steam's default Proton, run the downloaded binaries or alter any prefix. Restart Steam and continue at step 3. Python is only needed by maintainers to run the tests, not by players.

### Find the installed executable

After the Windows installer has finished, run this from the extracted guide folder:

```bash
bash scripts/install-dwproton.sh --lang en --find-game
```

Copy the displayed **Target** and **Start In** paths into step 6. If several candidates appear, select the one you just installed. The search reads the chosen Steam installation's default `compatdata` folder and your `Games`/`games` folders. It does **not** follow symlinks or search other Steam libraries/microSD cards; select an externally installed game manually. No result is not proof that the game is absent.

## Problems or existing failed installations

An apparently frozen first-update screen is not the same symptom as an immediate exit: follow the waiting guidance in step 7 first.

Do not install `dotnet48` or delete `compatdata` folders as a generic fix. A prefix can contain saves and settings. Existing prefixes modified by unsuccessful .NET installations may need a separate, backed-up recovery procedure. [Troubleshooting and sources](docs/TECHNICAL.md).

Report your distribution/SteamOS version, Steam packaging, exact Proton version, last successful step and visible error. Remove usernames, tokens, account details and private paths before sharing logs. Nothing is uploaded automatically.

## Uninstalling or moving to a future official Linux release

Use the [step-by-step uninstall guide](docs/UNINSTALL.md) for Linux PCs and Steam Deck. It separates the Steam shortcut, game files, this game's Proton prefix and the shared DWProton tool. Back up first; never delete all of `compatdata` or remove a Proton build used by other games.

When an official native Linux client becomes available, install and test it separately **before** removing the working Windows installation. The guide explains which compatibility settings to leave behind; it does not assume a native release date or guaranteed save/configuration compatibility.

## For maintainers

[Validation checklist](docs/VALIDATION.md) · [Contribution workflow](CONTRIBUTING.md) · [French guide](README.fr.md)

This repository is an independent compatibility guide. It is not affiliated with the game, Valve, DWProton or Dragon Ball rights holders. All game and third-party software rights remain with their owners. No game assets, DLLs or Proton binaries are stored here.
