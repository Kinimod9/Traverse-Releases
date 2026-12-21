@echo off
setlocal
title Traverse Installer und Updater
rem ==========================================================================
rem  Traverse Installer und Updater
rem  https://github.com/Kinimod9/Traverse-Releases
rem
rem  Dieser kurze Batch-Teil startet nur PowerShell. Der eigentliche Ablauf
rem  steht als lesbares PowerShell-Skript weiter unten in dieser Datei
rem  (nach der Markierungszeile) und wird von PowerShell aus dieser Datei
rem  geladen. Keine Admin-Rechte, keine Registry, kein Hintergrunddienst.
rem
rem  Aufruf mit --auto (z. B. aus dem Spiel): Update ohne Rueckfragen.
rem ==========================================================================
set "TRAVERSE_BAT=%~f0"
set "TRAVERSE_AUTO="
if /i "%~1"=="--auto" set "TRAVERSE_AUTO=1"
rem Der Block in Klammern wird von cmd vollstaendig eingelesen, bevor er
rem laeuft. So stoert es nicht, wenn ein Update diese Datei ersetzt.
(
  "%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$s=[IO.File]::ReadAllText($env:TRAVERSE_BAT); $i=$s.IndexOf('#PS'+'START'); if ($i -lt 0) { Write-Host 'Die Installer-Datei ist beschaedigt.' -ForegroundColor Red; exit 2 }; try { & ([ScriptBlock]::Create($s.Substring($i))) } catch { Write-Host ''; Write-Host ('FEHLER: ' + $_.Exception.Message) -ForegroundColor Red; exit 1 }"
  if errorlevel 1 (
    echo.
    echo Traverse wurde nicht fertig installiert bzw. aktualisiert.
    echo Fehler bitte melden unter: https://github.com/Kinimod9/Traverse-Releases/issues
    echo.
    pause
  )
  endlocal
  exit /b
)

#PSSTART
# ---------------------------------------------------------------------------
# PowerShell-Teil (Windows PowerShell 5.1, in Windows 10/11 enthalten)
#  - liest version.json aus diesem Repository
#  - Neuinstallation: laedt das Vollpaket, prueft SHA-256, entpackt es in den
#    gewaehlten Ordner, kopiert diese Datei dazu, optional Desktop-Verknuepfung
#  - Update (diese Datei liegt im Spielordner): laedt nur das App-Paket,
#    Planetendaten und Spielstaende bleiben unberuehrt
# ---------------------------------------------------------------------------
# Global setzen: Expand-Archive und Get-FileHash sind Skriptmodul-Funktionen
# und sehen nur globale Einstellungen.
$global:ErrorActionPreference = 'Stop'
# Ohne Fortschrittsbalken sind Invoke-WebRequest und Expand-Archive in
# Windows PowerShell 5.1 um ein Vielfaches schneller.
$global:ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$releaseBase = 'https://github.com/Kinimod9/Traverse-Releases/releases/download'
$versionUrl  = 'https://raw.githubusercontent.com/Kinimod9/Traverse-Releases/main/version.json'
$batPath     = [IO.Path]::GetFullPath($env:TRAVERSE_BAT)
$batDir      = Split-Path -Parent $batPath
$defaultDir  = Join-Path $env:LOCALAPPDATA 'Traverse'
$minFreeGB   = 2
$auto        = ($env:TRAVERSE_AUTO -eq '1')
# Eigenen Inhalt merken: Die Spiel-ZIPs enthalten ebenfalls eine Updater-Datei,
# die beim Entpacken diese Datei ueberschreiben kann.
$selfBytes   = [IO.File]::ReadAllBytes($batPath)
# Bekannte fehlerhafte Updater-Fassungen (v1.0 vom 20.12.2026), werden ersetzt.
$brokenUpdaters = @('F1001297BF2A8F31702F4330D081CB1A2DAC48D6CBEED8B609055FA9D2A3B160')

function Test-Yes([string]$answer, [bool]$default) {
  if ([string]::IsNullOrWhiteSpace($answer)) { return $default }
  return ($answer.Trim() -match '^(j|ja|y|yes)$')
}

function Exit-Cancelled {
  Write-Host 'Abgebrochen.' -ForegroundColor Yellow
  Read-Host 'Enter zum Beenden' | Out-Null
}

function Get-FreeGB([string]$path) {
  try {
    $drive = New-Object IO.DriveInfo([IO.Path]::GetPathRoot($path))
    return [math]::Round($drive.AvailableFreeSpace / 1GB, 1)
  } catch { return $null }
}

function Get-SizeText($mb) {
  if ($mb) { return (' (ca. ' + $mb + ' MB)') }
  return ''
}

function Save-Download([string]$url, [string]$outFile, [string]$sha256) {
  if (Test-Path -LiteralPath $outFile) { Remove-Item -LiteralPath $outFile -Force }
  $ok = $false
  # curl.exe ist seit Windows 10 (1803) eingebaut: schnell und mit Fortschritt.
  $curl = Get-Command 'curl.exe' -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($curl) {
    & $curl.Source -L --fail --retry 3 --retry-delay 2 --progress-bar -o $outFile $url
    if ($LASTEXITCODE -eq 0) { $ok = $true }
    else { Write-Host ('curl meldet Fehler ' + $LASTEXITCODE + ' - neuer Versuch ohne curl ...') -ForegroundColor Yellow }
  }
  if (-not $ok) {
    Write-Host 'Download laeuft (ohne Fortschrittsanzeige, das kann einige Minuten dauern) ...' -ForegroundColor DarkGray
    Invoke-WebRequest -Uri $url -OutFile $outFile -UseBasicParsing
  }
  $sha256 = ([string]$sha256).Trim() -replace '^sha256:', ''
  if ($sha256) {
    Write-Host 'Pruefe den Download (SHA-256) ...' -ForegroundColor Gray
    $hash = (Get-FileHash -LiteralPath $outFile -Algorithm SHA256 -ErrorAction Stop).Hash
    if ($hash -ne $sha256) {
      Remove-Item -LiteralPath $outFile -Force -ErrorAction SilentlyContinue
      throw 'Die Pruefsumme stimmt nicht - der Download ist unvollstaendig oder beschaedigt. Bitte noch einmal starten.'
    }
    Write-Host 'Pruefsumme stimmt.' -ForegroundColor Green
  } else {
    Write-Host 'Hinweis: version.json enthaelt keine Pruefsumme, Pruefung uebersprungen.' -ForegroundColor DarkGray
  }
}

function Expand-Zip([string]$zip, [string]$dest) {
  # Vorher pruefen, ob Traverse.exe ganz oben im ZIP liegt (sonst landet alles in einem Unterordner).
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  $archive = [IO.Compression.ZipFile]::OpenRead($zip)
  try { $hasExe = @($archive.Entries | Where-Object { $_.FullName -eq 'Traverse.exe' }).Count -gt 0 }
  finally { $archive.Dispose() }
  if (-not $hasExe) { throw 'Das heruntergeladene Paket hat nicht den erwarteten Aufbau (Traverse.exe fehlt). Bitte den Fehler melden.' }
  Write-Host 'Entpacke Dateien (das kann ein paar Minuten dauern) ...' -ForegroundColor Cyan
  Expand-Archive -LiteralPath $zip -DestinationPath $dest -Force -ErrorAction Stop
}

function Get-GameProcess([string]$dir) {
  # Traverse selbst und der Unity-Crash-Handler aus dem Spielordner (sperrt sonst Dateien)
  $crash = Get-Process -Name 'UnityCrashHandler64', 'UnityCrashHandler32' -ErrorAction SilentlyContinue |
    Where-Object { $_.Path -and $_.Path.StartsWith($dir + '\', [StringComparison]::OrdinalIgnoreCase) }
  return @(Get-Process -Name 'Traverse' -ErrorAction SilentlyContinue) + @($crash)
}

function Wait-GameClosed([string]$dir) {
  if ($auto) {
    # Das Spiel beendet sich beim Auto-Update selbst: bis zu 60 s warten.
    for ($n = 0; $n -lt 60 -and (Get-GameProcess $dir).Count -gt 0; $n++) { Start-Sleep -Seconds 1 }
  }
  while ((Get-GameProcess $dir).Count -gt 0) {
    Write-Host 'Traverse laeuft noch. Bitte schliesse zuerst das Spiel.' -ForegroundColor Yellow
    Read-Host 'Enter druecken, sobald Traverse geschlossen ist' | Out-Null
  }
}

function Write-VersionFile([string]$dir, [string]$version) {
  Set-Content -LiteralPath (Join-Path $dir 'traverse_version.txt') -Value $version -Encoding Ascii
}

function Copy-Updater([string]$dir) {
  # Den Updater in den Spielordner legen, damit spaetere Updates von dort laufen.
  # Bringt das Paket einen eigenen, intakten Updater mit, bleibt dieser (er ist
  # so neu wie das Paket). Fehlt er oder ist es eine bekannte fehlerhafte
  # Fassung, wird diese Datei hineingeschrieben.
  $dest = Join-Path $dir 'Traverse_Setup_Updater.bat'
  try {
    $keep = $false
    if (Test-Path -LiteralPath $dest) {
      $h = (Get-FileHash -LiteralPath $dest -Algorithm SHA256 -ErrorAction Stop).Hash
      $keep = -not ($brokenUpdaters -contains $h)
    }
    if (-not $keep) { [IO.File]::WriteAllBytes($dest, $selfBytes) }
    # Download-Markierung entfernen, damit SmartScreen beim Update nicht erneut warnt.
    Unblock-File -LiteralPath $dest -ErrorAction SilentlyContinue
  } catch {
    Write-Host ('Updater konnte nicht in den Spielordner gelegt werden: ' + $_.Exception.Message) -ForegroundColor Yellow
  }
}

function Request-Start([string]$dir) {
  if ($auto -or (Test-Yes (Read-Host 'Traverse jetzt starten? (J/n)') $true)) {
    Start-Process -FilePath (Join-Path $dir 'Traverse.exe') -WorkingDirectory $dir
  }
}

# ---------------------------------------------------------------- Versionsinfo
Write-Host '=== Traverse Installer & Updater ===' -ForegroundColor Cyan
Write-Host 'Lade Versionsinfos ...' -ForegroundColor Gray
try {
  $raw  = (Invoke-WebRequest -Uri ($versionUrl + '?t=' + [DateTime]::UtcNow.Ticks) -UseBasicParsing -TimeoutSec 20).Content
  $info = $raw | ConvertFrom-Json
} catch {
  throw ('version.json konnte nicht geladen werden (Internetverbindung?): ' + $_.Exception.Message)
}
$ver = ([string]$info.version).Trim()
if (-not $ver) { throw 'version.json enthaelt keine Versionsnummer.' }
$notes   = [string]$info.notes
$appUrl  = if ($info.downloadUrl)     { [string]$info.downloadUrl }     else { "$releaseBase/v$ver/Traverse_App_v$ver.zip" }
$fullUrl = if ($info.fullDownloadUrl) { [string]$info.fullDownloadUrl } else { "$releaseBase/v$ver/Traverse_Full_v$ver.zip" }

# ------------------------------------------------ Update oder Neuinstallation?
$gameDir = $null
if (Test-Path -LiteralPath (Join-Path $batDir 'Traverse.exe')) {
  $gameDir = $batDir
} elseif (Test-Path -LiteralPath (Join-Path $defaultDir 'Traverse.exe')) {
  Write-Host ''
  Write-Host ('Traverse ist bereits installiert in: ' + $defaultDir) -ForegroundColor Green
  if (Test-Yes (Read-Host 'Diese Installation aktualisieren statt neu zu installieren? (J/n)') $true) {
    $gameDir = $defaultDir
  }
}

if ($gameDir) {
  # ---------------------------------------------------------------- Update
  if ($gameDir -match '[\[\]]') { throw ('Der Spielordner enthaelt eckige Klammern [ ], damit kann Windows PowerShell nicht entpacken. Bitte den Ordner umbenennen: ' + $gameDir) }
  $verFile   = Join-Path $gameDir 'traverse_version.txt'
  $installed = $null
  if (Test-Path -LiteralPath $verFile) { $installed = ([string](Get-Content -LiteralPath $verFile -TotalCount 1)).Trim() }
  Write-Host ''
  if ($installed) { Write-Host ('Installiert: v' + $installed + '    Verfuegbar: v' + $ver) -ForegroundColor Green }
  else            { Write-Host ('Verfuegbar: v' + $ver) -ForegroundColor Green }
  if ($installed -eq $ver) {
    Write-Host 'Traverse ist bereits auf dem neuesten Stand.' -ForegroundColor Green
    if ($auto -or -not (Test-Yes (Read-Host 'Trotzdem neu herunterladen? (j/N)') $false)) {
      if ($auto) { Wait-GameClosed $gameDir }
      Request-Start $gameDir
      return
    }
  }
  if ($notes) { Write-Host ('Aenderungen: ' + $notes) -ForegroundColor Gray }
  Write-Host 'Planetendaten und Spielstaende bleiben unberuehrt.' -ForegroundColor DarkGray
  Write-Host ''
  Wait-GameClosed $gameDir
  if (-not $auto -and -not (Test-Yes (Read-Host ('Update jetzt herunterladen' + (Get-SizeText $info.appSizeMB) + '? (J/n)')) $true)) { Exit-Cancelled; return }

  $zip = Join-Path $gameDir ('_download_Traverse_App_v' + $ver + '.zip')
  Write-Host ('Lade Update v' + $ver + ' ...') -ForegroundColor Cyan
  try {
    Save-Download $appUrl $zip ([string]$info.sha256)
    Wait-GameClosed $gameDir
    Expand-Zip $zip $gameDir
  } finally {
    Remove-Item -LiteralPath $zip -Force -ErrorAction SilentlyContinue
    Copy-Updater $gameDir   # faengt eigene Fehler ab; ersetzt eine evtl. ausgepackte alte Fassung
  }
  Write-VersionFile $gameDir $ver
  Write-Host ''
  Write-Host ('Update auf v' + $ver + ' abgeschlossen.') -ForegroundColor Green
  Request-Start $gameDir
  return
}

# ------------------------------------------------------------ Neuinstallation
Write-Host ''
Write-Host ('Verfuegbare Version: v' + $ver) -ForegroundColor Green
if ($notes) { Write-Host ('Aenderungen: ' + $notes) -ForegroundColor Gray }
Write-Host ''
$targetDir = $null
if (Test-Yes (Read-Host ('In den Standardordner ' + $defaultDir + ' installieren? (J/n)')) $true) {
  $targetDir = $defaultDir
} else {
  Write-Host 'Bitte den Installationsordner waehlen (das Fenster oeffnet sich gleich) ...' -ForegroundColor Gray
  try {
    Add-Type -AssemblyName System.Windows.Forms
    $owner = New-Object System.Windows.Forms.Form
    $owner.TopMost = $true
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = 'Installationsordner fuer Traverse waehlen'
    $dlg.ShowNewFolderButton = $true
    if ($dlg.ShowDialog($owner) -eq [System.Windows.Forms.DialogResult]::OK -and $dlg.SelectedPath) { $targetDir = $dlg.SelectedPath }
    $dlg.Dispose()
    $owner.Dispose()
  } catch { $targetDir = $null }

  if (-not $targetDir) {
    $inp = Read-Host ('Installationsordner eingeben (Enter = ' + $defaultDir + ', Strg+C = Abbrechen)')
    $targetDir = if ([string]::IsNullOrWhiteSpace($inp)) { $defaultDir } else { $inp.Trim().Trim([char]34) }
  }
}
$targetDir = [IO.Path]::GetFullPath([Environment]::ExpandEnvironmentVariables($targetDir))
if ($targetDir -match '[\[\]]') { throw 'Bitte einen Installationsordner ohne eckige Klammern [ ] waehlen.' }

# Nie direkt in einen fremden, gefuellten Ordner entpacken (z. B. C:\Spiele).
if ((Test-Path -LiteralPath $targetDir) -and -not (Test-Path -LiteralPath (Join-Path $targetDir 'Traverse.exe'))) {
  $notEmpty = $null -ne (Get-ChildItem -LiteralPath $targetDir -Force -ErrorAction SilentlyContinue | Select-Object -First 1)
  if ($notEmpty -and ((Split-Path -Leaf $targetDir) -ne 'Traverse')) {
    $targetDir = Join-Path $targetDir 'Traverse'
    Write-Host 'Der Ordner ist nicht leer. Traverse kommt in einen eigenen Unterordner:' -ForegroundColor Yellow
    Write-Host ('  ' + $targetDir) -ForegroundColor Yellow
  }
}
[IO.Directory]::CreateDirectory($targetDir) | Out-Null

$free = Get-FreeGB $targetDir
if ($null -ne $free -and $free -lt $minFreeGB) {
  Write-Host ('Achtung: Auf dem Laufwerk sind nur ' + $free + ' GB frei. Waehrend der Installation werden voruebergehend etwa ' + $minFreeGB + ' GB gebraucht.') -ForegroundColor Yellow
  if (-not (Test-Yes (Read-Host 'Trotzdem fortfahren? (j/N)') $false)) { Exit-Cancelled; return }
}

$zip = Join-Path $targetDir ('_download_Traverse_Full_v' + $ver + '.zip')
Write-Host ''
Write-Host ('Lade Traverse v' + $ver + (Get-SizeText $info.fullSizeMB) + ' nach ' + $targetDir + ' ...') -ForegroundColor Cyan
try {
  Save-Download $fullUrl $zip ([string]$info.fullSha256)
  Expand-Zip $zip $targetDir
} finally {
  Remove-Item -LiteralPath $zip -Force -ErrorAction SilentlyContinue
}

$exe = Join-Path $targetDir 'Traverse.exe'
if (-not (Test-Path -LiteralPath $exe)) { throw ('Nach dem Entpacken fehlt Traverse.exe in ' + $targetDir) }
Write-VersionFile $targetDir $ver
Copy-Updater $targetDir

if (Test-Yes (Read-Host 'Desktop-Verknuepfung anlegen? (J/n)') $true) {
  try {
    $ws  = New-Object -ComObject WScript.Shell
    $lnk = $ws.CreateShortcut((Join-Path ([Environment]::GetFolderPath('Desktop')) 'Traverse.lnk'))
    $lnk.TargetPath = $exe
    $lnk.WorkingDirectory = $targetDir
    $lnk.Save()
    Write-Host 'Verknuepfung angelegt.' -ForegroundColor Gray
  } catch {
    Write-Host ('Verknuepfung konnte nicht angelegt werden: ' + $_.Exception.Message) -ForegroundColor Yellow
  }
}

Write-Host ''
Write-Host ('Installation abgeschlossen: ' + $targetDir) -ForegroundColor Green
Write-Host 'Fuer spaetere Updates einfach die Traverse_Setup_Updater.bat in diesem Ordner starten.' -ForegroundColor Gray
Request-Start $targetDir
