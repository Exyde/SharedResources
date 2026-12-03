# install-tools.ps1
# Bootstrap new Windows setup. Run from elevated PowerShell:
#   Set-ExecutionPolicy -Scope Process Bypass -Force
#   .\install-tools.ps1
#
# Requires winget (ships with Win10 1809+ / Win11).

$ErrorActionPreference = "Continue"

$packages = @(
    @{ Name = "Blender";       Id = "BlenderFoundation.Blender" },
    @{ Name = "Git";           Id = "Git.Git" },
    @{ Name = "Krita";         Id = "KDE.Krita" },
    @{ Name = "PureRef";       Id = "PureRef.PureRef" },
    @{ Name = "Python 3.12";   Id = "Python.Python.3.12" },
    @{ Name = "ImageMagick";   Id = "ImageMagick.ImageMagick" },
    @{ Name = "WinSCP";        Id = "WinSCP.WinSCP" },
    @{ Name = "PuTTY";         Id = "PuTTY.PuTTY" },
    @{ Name = "Obsidian";      Id = "Obsidian.Obsidian" },
    @{ Name = "WizTree";       Id = "AntibodySoftware.WizTree" },
    @{ Name = "Everything";    Id = "voidtools.Everything" },
    @{ Name = "Shotcut";       Id = "Meltytech.Shotcut" },
    @{ Name = "ShareX";        Id = "ShareX.ShareX" },
    @{ Name = "OBS Studio";    Id = "OBSProject.OBSStudio" },
    @{ Name = "FFmpeg";        Id = "Gyan.FFmpeg" },
    @{ Name = "Zed";           Id = "Zed.Zed" },
    @{ Name = "CCleaner";      Id = "Piriform.CCleaner" }
)

# Ambiguous — not installed automatically. Resolve manually:
#   Spotifast     — unclear package (Spotify mod? Spicetify?)
#   Flux          — f.lux (justgetflux.justgetflux) OR Flux image-gen? pick one

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Error "winget not found. Install App Installer from Microsoft Store first."
    exit 1
}

foreach ($pkg in $packages) {
    Write-Host "`n=== Installing $($pkg.Name) ($($pkg.Id)) ===" -ForegroundColor Cyan
    winget install --id $pkg.Id --exact --silent --accept-package-agreements --accept-source-agreements
    if ($LASTEXITCODE -ne 0) {
        Write-Warning "$($pkg.Name) install exit code $LASTEXITCODE"
    }
}

Write-Host "`nDone. Reboot recommended for PATH refresh." -ForegroundColor Green
