# Uninstall Saiyan Online's Windows/Proton setup

**English** · [Français](UNINSTALL.fr.md) · [Back to installation](../README.md)

For Linux PCs and Steam Deck, including Steam Flatpak. This removes the **local Windows installation described in this guide**, not your online account. No administrator password or automatic deletion script is needed.

**Do not delete anything until you have identified the game's folders and made a backup.** A Proton prefix is the game's Windows environment; it can contain the game itself, settings, cached credentials and local data. Other games may use the same DWProton build. Never delete an entire Steam, `steamapps`, `compatdata`, `shadercache`, `userdata` or `compatibilitytools.d` directory.

## Moving to an official native Linux client later?

When a native Linux client is officially available, check the [official download page](https://www.saiyanonline.com/telecharger/) and follow its instructions. This section does not announce a release or a release date.

Install it in a **different folder** and, if needed, a **separate Steam shortcut**. For the native executable, do not force DWProton/Proton in **Properties → Compatibility**, and do not copy `WINEDLLOVERRIDES='*wminet_utils=b' %command%` or the old diagnostic launch options. Follow any instructions supplied with the official native build instead.

Test login, entering the world, controls, sound and a fresh restart. Keep the Windows installation and backup until that works. Do not assume Windows and Linux settings/saves are interchangeable, and do not copy an entire Proton prefix into the native installation.

## 1. Record the locations before removing the shortcut

On **Steam Deck**, use **STEAM → Power → Switch to Desktop**. On a PC, use the normal desktop. Close the game and its updater; do not interrupt an update solely because its first screen looks frozen.

In desktop Steam, open the **Windows Saiyan Online** entry's **Properties → Shortcut**. Copy **Target** and **Start In** into a private note. Record the selected Proton version too. Keep this shortcut until its prefix has been identified.

Identify the **exact prefix** using [the section below](#identify-the-correct-prefix). It is usually the numbered directory containing `pfx`, not the whole `compatdata` folder. If the game is installed outside the prefix, both locations need to be recorded.

## 2. Back up the data

Choose **Steam → Exit** and ensure the game, updater and any installer windows are closed. Back up the exact game folder and the identified prefix to a separate location. If the game is already inside that prefix, one backup of the complete prefix covers both locations.

Use your file manager's copy/archive function and preserve symbolic links rather than following them. Do not open `dosdevices/z:`, `Desktop` or `Documents` links inside the prefix to “clean” them: they may point outside it. Check that the backup exists before proceeding. Keep account recovery details and any controller layout you care about separately; do not publish the backup or logs.

## 3. Remove only the Windows shortcut from Steam

Reopen Steam. Right-click the **old Windows Saiyan Online** entry and choose **Manage → Remove non-Steam game from your library** (wording may vary). If there is a separate obsolete installer shortcut, remove it too after identifying and backing up its prefix. Leave any new native-Linux shortcut alone.

Then use **Steam → Exit** again. Removing a shortcut is not a reliable substitute for checking whether its files remain. The next steps deal only with the folders recorded earlier.

## 4. Remove the game's remaining local files

Open **Dolphin** on Deck, or your normal file manager on PC. Enable **Show Hidden Files** when needed (`Ctrl+H` in Dolphin).

| What to remove | What to select |
| --- | --- |
| Game installed outside its prefix | Only the dedicated Windows game folder recorded in step 1. The guide's suggested location was `Games/SaiyanOnline` inside Home; your actual path may differ. Do not remove all of `Games`, or a folder shared with the new native build. |
| Dedicated Proton environment | Only the exact numbered directory, `<ID>`, inside the correct `steamapps/compatdata`. Removing it also removes any game files installed inside its `pfx/drive_c`. |
| Optional shader cache | Only `steamapps/shadercache/<ID>` in the matching Steam library, if present and its association with this shortcut is confirmed. Never remove the parent `shadercache` folder. |

Use **Move to Trash**, rather than a terminal deletion command, where the filesystem supports it. If the file manager offers only permanent deletion, stop until the backup and selected path are verified. If an identified folder has already disappeared, skip it; do not substitute another numbered folder.

**Shared prefix, several matches, custom `STEAM_COMPAT_DATA_PATH`, or uncertain ownership? Stop.** Do not remove a whole prefix used by another game or program. A targeted Windows uninstall in that shared environment needs separate instructions. Old test prefixes and `before-dotnet48` backups should only be removed when you can establish that they belong to Saiyan Online and no longer contain anything needed.

## 5. Remove DWProton only if nothing else uses it

First check other games' **Properties → Compatibility** and Steam's default compatibility-tool selection. ProtonPlus's **Games** view can help review assigned tools. If another game or the default selection still depends on this DWProton version, keep it, or deliberately switch and test those games first.

With Steam and its games closed, open **ProtonPlus**, select the correct Steam installation, then **Tools → Installed**. Remove **DWProton 11.0-20 only** using that version's removal action. Do not choose a bulk removal.

If it was installed with this guide's helper and ProtonPlus does not list it, move only `compatibilitytools.d/dwproton-11.0-20` under the correct Steam root to Trash, after the same dependency checks. [Common Steam roots](#common-locations) are listed below. A differently named directory must be identified, not guessed.

Keep Steam itself, other Proton versions, Steam Linux Runtime packages and graphics drivers. They are shared components, not disposable parts of this game. Removing ProtonPlus itself does not replace removal of the separate DWProton installation.

## 6. Clean up optional downloads and helpers

Remove only files you downloaded or created for this setup and no longer need: `SaiyanOnline-Setup.exe`, the downloaded DWProton archive, the extracted guide folder, helper/launcher scripts and Saiyan Online diagnostic logs or traces. Do not delete all files matching `.exe`, `.log` or `.tar.gz` across your Home directory.

ProtonPlus and Protontricks can be uninstalled through Discover or the app manager **only if you no longer use them for anything else**. Protontricks is not a game requirement; it may have been used solely for prefix identification or an earlier diagnostic attempt. Do not remove shared Wine/Proton packages or reset all Steam Flatpak permissions as part of this cleanup.

After checking the backup and, when applicable, the native client, permanently remove the selected trashed items to reclaim space. Review the Trash contents rather than emptying unrelated items blindly. Retained backups continue to use disk space; remove them later only when no longer needed.

The finished cleanup leaves the Windows shortcut, its dedicated game files/prefix and its confirmed cache removed, with DWProton and optional helper apps removed only when unused. This procedure does not request deletion of an online account.

## Identify the correct prefix

### The Steam Target already contains `compatdata`

A target such as `.../steamapps/compatdata/<ID>/pfx/drive_c/.../Saiyan Online.exe` identifies a candidate directly. Record the full `.../steamapps/compatdata/<ID>` path. `<ID>` means **the actual number on your device**, never an ID copied from another player's guide.

Check that this is the shortcut and installation you intend to remove and that the prefix is dedicated to it. Do not confuse `pfx/drive_c` with the Linux game folder when following the removal table.

### The game is outside `compatdata`

A path such as `/home/deck/Games/SaiyanOnline/Saiyan Online.exe` **does not identify the prefix**. Do not guess its number from size, date or another player's screenshot.

If Protontricks is already installed, its read-only search can identify the shortcut. Otherwise, it is an optional tool available in Discover on Deck/Flathub; this is **not** an instruction to install .NET or run a Winetricks action. Open Konsole/Terminal and use **one** of these commands, matching how Protontricks was installed:

```bash
# Native Protontricks installation:
protontricks -s Saiyan
```

```bash
# Flatpak Protontricks installation (common on Deck):
flatpak run com.github.Matoking.protontricks -s Saiyan
```

Match the exact Windows game/installer shortcut and note its ID. Locate that ID in the Steam installation/library actually used. If the name, library or multiple results make the match ambiguous, stop and request help. No match is not permission to delete an arbitrary prefix. The search has to be done **before** removing the Steam shortcut.

### Common locations

`~` below means the current user's Home folder: usually `/home/deck` on Deck, `/home/YOUR_USER` on a PC. These are lookup locations, **not commands to run or directories to delete wholesale**.

| Steam installation | Usual Steam root |
| --- | --- |
| Steam Deck / native Linux Steam | `~/.local/share/Steam` |
| Native aliases, when present | `~/.steam/steam` or `~/.steam/root` may point to the same directory; do not count them as separate installations. |
| Steam Flatpak | `~/.var/app/com.valvesoftware.Steam/.local/share/Steam` |

Inside the actual Steam root, look for `steamapps/compatdata/<ID>` and `compatibilitytools.d/dwproton-11.0-20`. A secondary library or microSD card may contain `steamapps/compatdata/<ID>` elsewhere. Custom roots, XDG locations and explicitly assigned compatibility-data paths override the examples; record the real path instead of deleting every occurrence of an ID. The guide helper's `--check` can display its selected Steam root, but `--find-game` alone does not determine the active prefix for an externally installed game.

## Scope and references

These are manual, selective cleanup instructions. No deletion was performed to validate this documentation, and it does not add Steam Deck/native-client compatibility claims. Keep the [validation status](VALIDATION.md) in mind.

- [Protontricks: read-only game search, custom compatibility-data paths and installation](https://github.com/Matoking/protontricks#usage)
- [ProtonPlus: installed-tool removal and game-tool assignments](https://github.com/Vysp3r/ProtonPlus/blob/main/docs/usage.md)
- [Valve: locally installed Proton tools and per-game launch options](https://github.com/ValveSoftware/Proton/blob/proton_11.0/README.md)
- [Steam Flatpak documentation](https://github.com/flathub/com.valvesoftware.Steam/wiki)
