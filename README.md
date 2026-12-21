<div align="center">

<img src="assets/hero-banner.png" width="900" alt="Traverse — Mond- & Mars-Erkundung in 3D" />

### Erkunde Mond und Mars mit Rovern und Raketen-Hoppern

Auf echten NASA-Höhendaten – mit Missionen, Laser-Scans, Staubstürmen und einem Karriere-Modus.

<a href="https://github.com/Kinimod9/Traverse-Releases/releases/latest/download/Traverse_Setup_Updater.bat"><img src="assets/download-button.svg" width="320" height="62" alt="Download Traverse für Windows x64" /></a>&nbsp;&nbsp;&nbsp;<a href="https://github.com/Kinimod9/Traverse-Releases/releases/latest"><img src="assets/releases-button.svg" width="190" height="62" alt="Alle Releases &amp; ZIP-Pakete" /></a>

<img src="assets/info-bar.svg" width="524" height="34" alt="Windows 10 &amp; 11 · 64-Bit · Kostenlos · Deutsch &amp; English · ca. 620 MB" />

<sub>Updates ca. 50 MB &nbsp;·&nbsp; <a href="https://github.com/Kinimod9/Traverse-Releases/issues">Feedback / Fehler melden</a></sub>

</div>

---

## Highlights

<table>
<tr>
<td width="50%" valign="top">

**Echte Welten**<br>
Mond und Mars auf Basis echter NASA-Höhenmodelle (LRO LOLA, MGS MOLA), mit Tag-/Nachtzyklus und 3D-Globuskarte.

</td>
<td width="50%" valign="top">

**6 Fahrzeuge**<br>
Eine Entwicklungsreihe vom 4×4-Solar-Scout bis zum Raketen-Hopper und Heavy VTOL – Rover und Hopper jederzeit per `V` wechseln.

</td>
</tr>
<tr>
<td valign="top">

**Missionen**<br>
Wegpunkte, Laser-Scans, sanfte Landungen, Funk von *Mission Control* und Mars-Staubstürme.

</td>
<td valign="top">

**Karriere, Sandbox & Challenges**<br>
Upgrades und Science-Punkte in der Karriere, freies Erkunden in der Sandbox und Challenges für zwischendurch.

</td>
</tr>
<tr>
<td valign="top">

**Kommandozentrale**<br>
Karte, Missions-Log und 3D-Hangar mit Upgrades – alles mit `Tab` erreichbar.

</td>
<td valign="top">

**3D-Sonnensystem**<br>
Ein interaktives Sonnensystem mit Steckbriefen zu jedem Himmelskörper; per Doppelklick direkt zum Globus.

</td>
</tr>
</table>

---

## Installation

1. **Installer herunterladen**: oben auf **Download Traverse** klicken (`Traverse_Setup_Updater.bat`, ca. 16 KB).  
   <sub>Viele Browser fragen bei `.bat`-Dateien nach, ob du sie behalten willst: *Behalten* wählen.</sub>
2. **Starten**: die Datei per Doppelklick ausführen.  
   <sub>Falls Windows SmartScreen warnt: *Weitere Informationen → Trotzdem ausführen*.</sub>
3. **Ordner bestätigen**: Mit *Enter* wird in den Standardordner `%LOCALAPPDATA%\Traverse` installiert, mit `n` wählst du einen anderen Ordner. Liegen dort schon andere Dateien, legt der Installer darin einen Unterordner `Traverse` an.

Der Installer lädt anschließend das Vollpaket (~620 MB), prüft es per SHA-256, entpackt es, legt sich selbst für spätere Updates mit in den Spielordner und bietet eine Desktop-Verknüpfung an. Admin-Rechte sind nicht nötig.

<details>
<summary><b>Was macht der Installer genau?</b></summary>
<br>

- Er lädt nur aus diesem Repository: zuerst [`version.json`](version.json) (Versionsnummer, Download-Links, Prüfsummen), dann die passende ZIP-Datei von der Release-Seite.
- Jede ZIP-Datei wird vor dem Entpacken mit der SHA-256-Prüfsumme aus `version.json` verglichen. Stimmt sie nicht, bricht er ab.
- Er braucht keine Admin-Rechte, schreibt nichts in die Registry und installiert keinen Hintergrunddienst. Verändert werden nur der Spielordner und, wenn du zustimmst, die Desktop-Verknüpfung.
- Der komplette Quelltext ist lesbar: [`installer/Traverse_Setup_Updater.bat`](installer/Traverse_Setup_Updater.bat).

</details>

<details>
<summary><b>Manuelle Installation (ZIP direkt entpacken)</b></summary>
<br>

Auf der [Release-Seite](https://github.com/Kinimod9/Traverse-Releases/releases/latest) liegen vier Dateien (`<Version>` = z. B. `1.0`):

| Datei | Inhalt | Wofür |
| :--- | :--- | :--- |
| `Traverse_Setup_Updater.bat` | Installer & Updater | empfohlener Weg (siehe oben) |
| `Traverse_Full_v<Version>.zip` | Spiel + Planetendaten | Neuinstallation von Hand |
| `Traverse_App_v<Version>.zip` | nur das Spiel, ohne Planetendaten | Update von Hand: in den Spielordner entpacken und Dateien ersetzen |
| `Traverse_Planets_Data.zip` | nur die Planetendaten | Planetendaten reparieren oder ersetzen |

Für eine Neuinstallation `Traverse_Full_v<Version>.zip` herunterladen, den kompletten Inhalt in einen **leeren** Ordner entpacken und `Traverse.exe` starten.

Prüfsumme selbst kontrollieren (PowerShell, im Download-Ordner):

```powershell
Get-FileHash .\Traverse_Full_v1.0.zip -Algorithm SHA256
```

Der Wert muss mit `fullSha256` (Vollpaket) bzw. `sha256` (App-Update) in [`version.json`](version.json) übereinstimmen. Die Werte stehen auch in den Release-Notes.

</details>

---

## Updates

Ist eine neue Version erschienen, zeigt das Hauptmenü **„Update verfügbar“** an.

Zum Aktualisieren startest du **die `Traverse_Setup_Updater.bat` im Spielordner**. Sie erkennt die vorhandene Installation, lädt nur das App-Update (~50 MB) und lässt Planetendaten und Spielstände unberührt. Ist schon die neueste Version installiert, sagt sie Bescheid und lädt nichts.

> [!NOTE]
> **Version 1.0:** Die Updater-Datei in den ZIP-Paketen von v1.0 ist eine ältere, fehlerhafte Fassung. Hast du v1.0 per ZIP installiert, lade den Installer bitte einmal über den Download-Knopf neu herunter und starte ihn. Er findet eine Installation im Standardordner, bietet das Update an und ersetzt den alten Updater. Bei einem anderen Ordner die neue Datei vorher in den Spielordner legen.

---

## Steuerung

Mit `H` blendest du im Spiel jederzeit die vollständige Steuerung des aktuellen Fahrzeugs ein.

<table>
<tr><th>Rover</th><th>Raketen-Hopper</th></tr>
<tr valign="top"><td>

| Taste | Aktion |
| :--- | :--- |
| `W` `A` `S` `D` | Fahren & Lenken |
| `Leertaste` | Handbremse |
| `L` | Scheinwerfer an / aus |
| `R` | Rover aufrichten |
| `F` | Laser-Scan im Missions-Zielbereich |
| `V` | Fahrzeug wechseln |

</td><td>

| Taste | Aktion |
| :--- | :--- |
| `Leertaste` / `Strg` | Hauptschub / Absinken |
| `W` `A` `S` `D` | Neigen & Flugrichtung (RCS) |
| `G` | Präzisions-Schub (100 % / 30 %) |
| `Z` | Schwebe-Modus (0 m/s halten) |
| `T` | Stabilisierung an / aus |
| `L` · `R` · `F` | Landescheinwerfer · Aufrichten · Laser-Scan |
| `V` | Fahrzeug wechseln (nur am Boden) |

</td></tr>
</table>

| Allgemein | Aktion |
| :--- | :--- |
| `C` · Maus · `Alt` | Kamera-Ansicht · Umsehen · Zoom |
| `Tab` | Kommandozentrale |
| `M` · `J` · `U` | Karte / 3D-Globus · Missions-Log · Hangar |
| `H` | Steuerungshilfe ein / aus |
| `Esc` | Pause-Menü |
| `F1` · `F11` | HUD / Telemetrie · Vollbild |

---

## Systemanforderungen

| Komponente | Mindestens |
| :--- | :--- |
| **Betriebssystem** | Windows 10 oder 11, 64-Bit |
| **Arbeitsspeicher** | 8 GB RAM |
| **Grafik** | Grafikkarte mit DirectX 11 oder 12 |
| **Speicherplatz** | ca. 850 MB nach der Installation; während der Installation vorübergehend ~1,5 GB (2 GB frei empfohlen) |
| **Internet** | für Download und Updates |

**Speicherorte**

| Was | Pfad |
| :--- | :--- |
| Spiel (Standard) | `%LOCALAPPDATA%\Traverse` |
| Spielstände & Logs | `%USERPROFILE%\AppData\LocalLow\Kinimod9\Traverse` |

---

## Fehlerbehebung

<details>
<summary><b>Windows oder der Virenscanner blockiert die <code>.bat</code></b></summary>
<br>

Der Installer ist nicht digital signiert, deshalb warnt SmartScreen: *Weitere Informationen → Trotzdem ausführen*. Blockiert ein Virenscanner die Datei, kannst du ihren Inhalt [hier](installer/Traverse_Setup_Updater.bat) prüfen oder die [manuelle Installation](#installation) per ZIP nutzen.

</details>

<details>
<summary><b>Download bricht ab oder „Prüfsumme stimmt nicht“</b></summary>
<br>

Der Download war unvollständig. Den Installer einfach noch einmal starten, die beschädigte Datei wird automatisch gelöscht. Bei instabiler Verbindung hilft die manuelle Installation mit einem Download-Manager.

</details>

<details>
<summary><b>„Traverse läuft noch“ beim Update</b></summary>
<br>

Das Spiel vollständig beenden (auch im Task-Manager prüfen) und dann *Enter* drücken.

</details>

<details>
<summary><b>Das Spiel startet nicht oder stürzt ab</b></summary>
<br>

Grafikkartentreiber aktualisieren und sicherstellen, dass `Traverse.exe` und der Ordner `Traverse_Data` im selben Ordner liegen. Bei einer Fehlermeldung bitte ein [Issue](https://github.com/Kinimod9/Traverse-Releases/issues) anlegen und die Datei `Player.log` aus `%USERPROFILE%\AppData\LocalLow\Kinimod9\Traverse` anhängen, dazu die Traverse-Version und die Windows-Version.

</details>

---

## Deinstallation

1. Den Spielordner löschen (Standard: `%LOCALAPPDATA%\Traverse`).
2. Die Desktop-Verknüpfung `Traverse` löschen, falls angelegt.
3. Optional die Spielstände löschen: `%USERPROFILE%\AppData\LocalLow\Kinimod9\Traverse`.

---

## Online-Verbindungen

Das Spiel selbst baut diese Verbindungen auf:

- **Update-Prüfung:** Das Hauptmenü liest [`version.json`](version.json) aus diesem Repository.
- **NASA Live-Kacheln** (Einstellung): Kartenkacheln des Mondes werden direkt von [NASA Moon Trek](https://trek.nasa.gov/moon/) geladen.

---

## Datenquellen & Danksagung

| Himmelskörper | Daten |
| :--- | :--- |
| **Mond** | Höhenmodell NASA LRO LOLA GDR 64 px/° (`LRO-L-LOLA-4-GDR-V1.0`), Oberflächenbild LRO LROC WAC; Live-Kacheln von NASA Moon Trek |
| **Mars** | Höhenmodell NASA MGS MOLA 32 px/°, Farbmosaik auf Basis von Viking-Daten |
| **Erde & Sonne** | NASA Visible Earth „Blue Marble“ und „Earth's City Lights“, NASA SVS / SDO & STEREO Sonnenkarte |

Die NASA-Daten sind gemeinfrei (Public Domain). Traverse ist ein unabhängiges Projekt und steht in keiner Verbindung zur NASA, die NASA unterstützt oder empfiehlt es nicht.

Erstellt mit Unity.

<!-- TODO: Nutzungsbedingungen (z. B. "Kostenlos zur privaten Nutzung, Weitergabe nur ueber diese Seite") und Herkunft des Banner-Bilds ergaenzen -->

---

## Mitwirkende

<table>
<tr>
<td align="center" valign="top" width="160"><a href="https://github.com/Kinimod9"><img src="https://avatars.githubusercontent.com/u/189222581?v=4" width="64" height="64" alt="Kinimod9" /><br><b>Kinimod9</b></a><br><sub>Idee & Entwicklung</sub></td>
<td align="center" valign="top" width="160"><a href="https://github.com/apps/gemini-cli"><img src="https://avatars.githubusercontent.com/in/1473539?v=4" width="64" height="64" alt="Gemini" /><br><b>Gemini</b></a><br><sub>Mitentwicklung<br>(Google Antigravity)</sub></td>
<td align="center" valign="top" width="160"><a href="https://github.com/claude"><img src="https://avatars.githubusercontent.com/u/81847?v=4" width="64" height="64" alt="Claude" /><br><b>Claude</b></a><br><sub>Installer & README<br>(Anthropic)</sub></td>
</tr>
</table>

---

<div align="center">
<sub>Offizielles Release-Repository für Traverse. Der Quellcode des Spiels ist nicht enthalten, der Installer liegt offen im Ordner <a href="installer/"><code>installer/</code></a>.</sub>
</div>
