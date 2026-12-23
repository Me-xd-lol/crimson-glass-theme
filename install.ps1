$ErrorActionPreference = "Stop"
$RepoRaw = "https://raw.githubusercontent.com/Me-xd-lol/crimson-glass-theme/refs/heads/main"
$FfData = "$env:APPDATA\Mozilla\Firefox"
$ProfilesIni = "$FfData\profiles.ini"

if (-not (Test-Path $ProfilesIni)) {
    Write-Error "Firefox profile folder not found."
    exit 1
}

$Lines = Get-Content $ProfilesIni
$ProfileRelPath = $null
$InInstall = $false

foreach ($Line in $Lines) {
    if ($Line -match '^\[Install') { $InInstall = $true; continue }
    if ($Line -match '^\[') { $InInstall = $false }
    if ($InInstall -and $Line -match '^Default=(.+)$') {
        $ProfileRelPath = $Matches[1]
        break
    }
}

if (-not $ProfileRelPath) {
    $CurrentPath = $null
    foreach ($Line in $Lines) {
        if ($Line -match '^Path=(.+)$') { $CurrentPath = $Matches[1] }
        if ($Line -match '^Default=1') { $ProfileRelPath = $CurrentPath; break }
    }
}

$Target = Join-Path $FfData $ProfileRelPath
Write-Host "Installing theme into: $Target" -ForegroundColor Cyan

New-Item -ItemType Directory -Force -Path "$Target\chrome" | Out-Null
Invoke-WebRequest -Uri "$RepoRaw/chrome/userChrome.css" -OutFile "$Target\chrome\userChrome.css"
Invoke-WebRequest -Uri "$RepoRaw/chrome/userContent.css" -OutFile "$Target\chrome\userContent.css"
Invoke-WebRequest -Uri "$RepoRaw/user.js" -OutFile "$Target\user.js"

# Unlock browser.nova.enabled if running as Administrator
$FfProg = "C:\Program Files\Mozilla Firefox"
if ((Test-Path $FfProg) -and ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    @"
//
pref("general.config.filename", "mozilla.cfg");
pref("general.config.obscure_value", 0);
"@ | Set-Content -Path "$FfProg\defaults\pref\autoconfig.js" -Encoding ASCII

    @"
//
unlockPref("browser.nova.enabled");
defaultPref("browser.nova.enabled", false);
"@ | Set-Content -Path "$FfProg\mozilla.cfg" -Encoding ASCII
    Write-Host "Unlocked and disabled browser.nova.enabled." -ForegroundColor Green
}

Write-Host "Done! Restart Firefox to apply the theme." -ForegroundColor Green
