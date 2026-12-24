<p align="right">
  <a href="README.md"><img src="./assets/lang-en-active.svg" alt="English" width="88" height="26"></a>&nbsp;<a href="README.de.md"><img src="./assets/lang-de.svg" alt="Deutsch" width="92" height="26"></a>
</p>

<div align="center">

<img src="assets/hero-banner.png" width="900" alt="Traverse — Moon &amp; Mars exploration in 3D" />

### Explore the Moon and Mars with rovers and rocket hoppers

Built on real NASA elevation data — with missions, laser scans, dust storms, and a career mode.

<a href="https://github.com/Kinimod9/Traverse-Releases/releases/latest/download/Traverse_Setup_Updater.bat"><img src="assets/download-button.svg" width="320" height="62" alt="Download Traverse for Windows x64" /></a>&nbsp;&nbsp;&nbsp;<a href="https://github.com/Kinimod9/Traverse-Releases/releases/latest"><img src="assets/releases-button.svg" width="190" height="62" alt="All releases &amp; ZIP packages" /></a>

<img src="assets/info-bar.svg" width="524" height="34" alt="Windows 10 &amp; 11 · 64-bit · Free · Deutsch &amp; English · approx. 620 MB" />

<sub>Updates approx. 50 MB &nbsp;·&nbsp; <a href="https://github.com/Kinimod9/Traverse-Releases/issues">Feedback / Report a bug</a></sub>

</div>

---

## Highlights

<table>
<tr>
<td width="50%" valign="top">

**Real worlds**<br>
The Moon and Mars based on real NASA elevation models (LRO LOLA, MGS MOLA), with a day/night cycle and a 3D globe map.

</td>
<td width="50%" valign="top">

**6 vehicles**<br>
A progression from the 4×4 solar scout to the rocket hopper and heavy VTOL — switch between rover and hopper anytime with `V`.

</td>
</tr>
<tr>
<td valign="top">

**Missions**<br>
Waypoints, laser scans, soft landings, radio chatter from *Mission Control*, and Martian dust storms.

</td>
<td valign="top">

**Career, Sandbox & Challenges**<br>
Upgrades and science points in Career mode, free exploration in Sandbox, and bite-sized Challenges.

</td>
</tr>
<tr>
<td valign="top">

**Command Center**<br>
Map, mission log, and 3D hangar with upgrades — all accessible via `Tab`.

</td>
<td valign="top">

**3D Solar System**<br>
An interactive solar system with profiles for every celestial body; double-click to jump straight to the globe.

</td>
</tr>
</table>

---

## Installation

1. **Download the installer**: click **Download Traverse** above (`Traverse_Setup_Updater.bat`, approx. 16 KB).  
   <sub>Many browsers ask whether to keep `.bat` files: choose *Keep*.</sub>
2. **Launch**: double-click the file to run it.  
   <sub>If Windows SmartScreen warns you: *More info → Run anyway*.</sub>
3. **Confirm the folder**: press *Enter* to install into the default folder `%LOCALAPPDATA%\Traverse`, or press `n` to choose another folder. If other files are already there, the installer creates a `Traverse` subfolder inside it.

The installer then downloads the full package (~620 MB), verifies it via SHA-256, extracts it, places a copy of itself in the game folder for future updates, and offers to create a desktop shortcut. Admin rights are not required.

<details>
<summary><b>What exactly does the installer do?</b></summary>
<br>

- It only downloads from this repository: first [`version.json`](version.json) (version number, download links, checksums), then the matching ZIP file from the release page.
- Every ZIP file is verified against the SHA-256 checksum from `version.json` before extraction. If it doesn't match, the installer aborts.
- It does not require admin rights, writes nothing to the registry, and installs no background service. Only the game folder is modified, plus the desktop shortcut if you agree.
- The full source code is readable: [`installer/Traverse_Setup_Updater.bat`](installer/Traverse_Setup_Updater.bat).

</details>

<details>
<summary><b>Manual installation (extract ZIP directly)</b></summary>
<br>

Four files are available on the [Release page](https://github.com/Kinimod9/Traverse-Releases/releases/latest) (`<Version>` = e.g. `1.0`):

| File | Contents | Purpose |
| :--- | :--- | :--- |
| `Traverse_Setup_Updater.bat` | Installer & updater | recommended method (see above) |
| `Traverse_Full_v<Version>.zip` | Game + planet data | manual fresh installation |
| `Traverse_App_v<Version>.zip` | game only, without planet data | manual update: extract into the game folder and replace existing files |
| `Traverse_Planets_Data.zip` | planet data only | repair or replace planet data |

For a fresh installation, download `Traverse_Full_v<Version>.zip`, extract its entire contents into an **empty** folder, and launch `Traverse.exe`.

Verify the checksum yourself (PowerShell, inside your downloads folder):

```powershell
Get-FileHash .\Traverse_Full_v1.0.zip -Algorithm SHA256
```

The value must match `fullSha256` (full package) or `sha256` (app update) in [`version.json`](version.json). The checksums are also listed in the release notes.

</details>

---

## Updates

When a new version is released, the main menu displays **“Update available”**.

To update, run **`Traverse_Setup_Updater.bat` inside the game folder**. It detects your existing installation, downloads only the app update (~50 MB), and leaves your planet data and save files untouched. If you already have the latest version installed, it lets you know and downloads nothing.

> [!NOTE]
> **Version 1.0:** The updater file included in the v1.0 ZIP packages is an older, faulty version. If you installed v1.0 via ZIP, please re-download the installer once using the download button and run it. It will detect an installation in the default folder, offer the update, and replace the old updater. If you used a custom folder, place the new file in the game folder first.

---

## Controls

Press `H` at any time in-game to display the full controls for your current vehicle.

<table>
<tr><th>Rover</th><th>Rocket Hopper</th></tr>
<tr valign="top"><td>

| Key | Action |
| :--- | :--- |
| `W` `A` `S` `D` | Drive & steer |
| `Space` | Handbrake |
| `L` | Headlights on / off |
| `R` | Flip rover upright |
| `F` | Laser scan inside mission target area |
| `V` | Switch vehicle |

</td><td>

| Key | Action |
| :--- | :--- |
| `Space` / `Ctrl` | Main thrust / descend |
| `W` `A` `S` `D` | Tilt & flight direction (RCS) |
| `G` | Precision thrust (100% / 30%) |
| `Z` | Hover mode (hold 0 m/s) |
| `T` | Stabilization on / off |
| `L` · `R` · `F` | Landing lights · Flip upright · Laser scan |
| `V` | Switch vehicle (on the ground only) |

</td></tr>
</table>

| General | Action |
| :--- | :--- |
| `C` · Mouse · `Alt` | Camera view · Look around · Zoom |
| `Tab` | Command Center |
| `M` · `J` · `U` | Map / 3D globe · Mission log · Hangar |
| `H` | Controls overlay on / off |
| `Esc` | Pause menu |
| `F1` · `F11` | HUD / telemetry · Fullscreen |

---

## System Requirements

| Component | Minimum |
| :--- | :--- |
| **Operating system** | Windows 10 or 11, 64-bit |
| **Memory** | 8 GB RAM |
| **Graphics** | GPU with DirectX 11 or 12 |
| **Disk space** | approx. 850 MB after installation; temporarily ~1.5 GB during installation (2 GB free recommended) |
| **Internet** | for downloads and updates |

**Locations**

| What | Path |
| :--- | :--- |
| Game (default) | `%LOCALAPPDATA%\Traverse` |
| Save files & logs | `%USERPROFILE%\AppData\LocalLow\Kinimod9\Traverse` |

---

## Troubleshooting

<details>
<summary><b>Windows or antivirus software blocks the <code>.bat</code> file</b></summary>
<br>

The installer is not digitally signed, which is why SmartScreen warns: *More info → Run anyway*. If an antivirus program blocks the file, you can inspect its contents [here](installer/Traverse_Setup_Updater.bat) or use the [manual installation](#installation) via ZIP.

</details>

<details>
<summary><b>Download fails or “checksum mismatch”</b></summary>
<br>

The download was incomplete. Simply run the installer again — the corrupted file is deleted automatically. If your connection is unstable, try manual installation with a download manager.

</details>

<details>
<summary><b>“Traverse is still running” during update</b></summary>
<br>

Close the game completely (check Task Manager as well), then press *Enter*.

</details>

<details>
<summary><b>The game won't start or crashes</b></summary>
<br>

Update your graphics drivers and make sure `Traverse.exe` and the `Traverse_Data` folder are in the same directory. If you encounter an error, please open an [Issue](https://github.com/Kinimod9/Traverse-Releases/issues) and attach `Player.log` from `%USERPROFILE%\AppData\LocalLow\Kinimod9\Traverse`, along with your Traverse version and Windows version.

</details>

---

## Uninstallation

1. Delete the game folder (default: `%LOCALAPPDATA%\Traverse`).
2. Delete the `Traverse` desktop shortcut, if created.
3. Optionally delete save files: `%USERPROFILE%\AppData\LocalLow\Kinimod9\Traverse`.

---

## Online Connections

The game itself makes the following connections:

- **Update check:** the main menu reads [`version.json`](version.json) from this repository.
- **NASA live tiles** (setting): Moon map tiles are loaded directly from [NASA Moon Trek](https://trek.nasa.gov/moon/).

---

## Data Sources & Credits

| Celestial body | Data |
| :--- | :--- |
| **Moon** | Elevation model NASA LRO LOLA GDR 64 px/° (`LRO-L-LOLA-4-GDR-V1.0`), surface imagery LRO LROC WAC; live tiles from NASA Moon Trek |
| **Mars** | Elevation model NASA MGS MOLA 32 px/°, color mosaic based on Viking data |
| **Earth & Sun** | NASA Visible Earth “Blue Marble” and “Earth's City Lights”, NASA SVS / SDO & STEREO solar map |

NASA data is in the public domain. Traverse is an independent project and is not affiliated with, endorsed by, or sponsored by NASA.

Made with Unity. Built by [Kinimod9](https://github.com/Kinimod9) with the help of **Claude** (Anthropic) and **Gemini Code Assist** (Google).

<!-- TODO: Add terms of use (e.g. "Free for personal use, redistribution only via this page") and source of the banner image -->

---

<div align="center">
<sub>Official release repository for Traverse. The game's source code is not included; the installer source is openly available in <a href="installer/"><code>installer/</code></a>.</sub>
</div>
