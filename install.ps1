<#
.SYNOPSIS
    Installs this PowerShell setup on a new machine.
.DESCRIPTION
    - Installs oh-my-posh (winget) and the Meslo Nerd Font
    - Installs Terminal-Icons and updates PSReadLine
    - Points the PowerShell 7 and Windows PowerShell profiles at profile.ps1 in this repo
    - Optionally copies the Windows Terminal settings (-Terminal)
.EXAMPLE
    .\install.ps1
    .\install.ps1 -Terminal
#>
param(
    [switch]$Terminal,
    [switch]$SkipDeps
)

$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot

function Write-Step($msg) { Write-Host "==> $msg" -ForegroundColor Cyan }

if (-not $SkipDeps) {
    Write-Step 'oh-my-posh'
    if (-not (Get-Command oh-my-posh -ErrorAction SilentlyContinue)) {
        winget install --id JanDeDobbeleer.OhMyPosh -e --source winget --accept-package-agreements --accept-source-agreements
        $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
    } else { Write-Host '    already installed' }

    Write-Step 'Meslo Nerd Font'
    oh-my-posh font install meslo

    Write-Step 'PowerShell modules'
    Set-PSRepository -Name PSGallery -InstallationPolicy Trusted -ErrorAction SilentlyContinue
    if (-not (Get-Module -ListAvailable Terminal-Icons)) {
        Install-Module Terminal-Icons -Scope CurrentUser -Force
    } else { Write-Host '    Terminal-Icons already installed' }
    Install-Module PSReadLine -Scope CurrentUser -Force -AllowClobber -SkipPublisherCheck
}

Write-Step 'Profiles'
$docs = [Environment]::GetFolderPath('MyDocuments')
$targets = @(
    Join-Path $docs 'PowerShell\Microsoft.PowerShell_profile.ps1'        # PowerShell 7
    Join-Path $docs 'WindowsPowerShell\Microsoft.PowerShell_profile.ps1' # Windows PowerShell 5.1
)
$stub = ". `"$repo\profile.ps1`""

foreach ($t in $targets) {
    New-Item -ItemType Directory -Force (Split-Path $t) | Out-Null
    if ((Test-Path $t) -and ((Get-Content $t -Raw) -notmatch [regex]::Escape($stub))) {
        $bak = "$t.bak-$(Get-Date -Format yyyyMMddHHmmss)"
        Copy-Item $t $bak
        Write-Host "    backup: $bak"
    }
    Set-Content -Path $t -Value $stub -Encoding utf8
    Write-Host "    $t"
}

if ($Terminal) {
    Write-Step 'Windows Terminal settings'
    $wt = Get-ChildItem "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_*\LocalState" -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($wt) {
        $dest = Join-Path $wt.FullName 'settings.json'
        if (Test-Path $dest) { Copy-Item $dest "$dest.bak-$(Get-Date -Format yyyyMMddHHmmss)" }
        Copy-Item "$repo\terminal\settings.json" $dest -Force
        Write-Host "    $dest"
    } else {
        Write-Warning 'Windows Terminal not found, skipped.'
    }
}

Write-Host ''
Write-Host 'Done. Open a new terminal (and select "MesloLGM Nerd Font" if not using -Terminal).' -ForegroundColor Green
