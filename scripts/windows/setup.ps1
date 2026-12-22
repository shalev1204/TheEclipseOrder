# Prepares the Windows PC for The Eclipse Order (see docs/WINDOWS_SETUP.md).
#   -Check           only report what is installed; change nothing
#   -Folder <path>   where to clone the repository (default: Proyectos\TheEclipseOrder in your user folder)
# Safe to run again: it skips what is already there. It never signs in, stores keys or deletes anything.
# Keep this file in plain ASCII: Windows PowerShell 5.1 misreads other characters.
param(
    [switch]$Check,
    [string]$Folder = (Join-Path (Join-Path $env:USERPROFILE 'Proyectos') 'TheEclipseOrder')
)

$RepoUrl = 'https://github.com/shalev1204/TheEclipseOrder.git'

$Programs = @(
    @{ Name = 'Git';         Id = 'Git.Git' },
    @{ Name = 'GitHub CLI';  Id = 'GitHub.cli' },
    @{ Name = 'Node.js LTS'; Id = 'OpenJS.NodeJS.LTS' },
    @{ Name = 'Python 3.13'; Id = 'Python.Python.3.13' },
    @{ Name = 'uv';          Id = 'astral-sh.uv' },
    @{ Name = 'Godot 4';     Id = 'GodotEngine.GodotEngine' },
    @{ Name = 'Blender';     Id = 'BlenderFoundation.Blender' },
    @{ Name = 'Claude Code'; Id = 'Anthropic.ClaudeCode' },
    @{ Name = 'Antigravity'; Id = 'Google.Antigravity' }
)

function Test-Program([string]$Id) {
    winget list --id $Id --exact --source winget | Out-Null
    return ($LASTEXITCODE -eq 0)
}

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host 'winget is missing. Install "App Installer" from the Microsoft Store and run this again.' -ForegroundColor Red
    exit 1
}

# A first visible call: if winget wants its terms accepted, the question must not be hidden
winget search --id Git.Git --exact --source winget

$Failed = @()

Write-Host ''
Write-Host '== Programs ==' -ForegroundColor Cyan
foreach ($Program in $Programs) {
    if (Test-Program $Program.Id) {
        Write-Host ('  [ok]      ' + $Program.Name)
        continue
    }
    if ($Check) {
        Write-Host ('  [missing] ' + $Program.Name) -ForegroundColor Yellow
        continue
    }
    Write-Host ('  [install] ' + $Program.Name)
    winget install --id $Program.Id --exact --source winget
    if (-not (Test-Program $Program.Id)) { $Failed += $Program.Name }
}

# Programs installed just now are not on this window's PATH yet
$env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')

Write-Host ''
Write-Host '== Repository ==' -ForegroundColor Cyan
if (Test-Path (Join-Path $Folder '.git')) {
    Write-Host ('  [ok]      ' + $Folder)
} elseif ($Check) {
    Write-Host ('  [missing] ' + $Folder) -ForegroundColor Yellow
} elseif (Test-Path $Folder) {
    Write-Host ('  [skip]    ' + $Folder + ' exists but is not the repository. Nothing was touched.') -ForegroundColor Yellow
    $Failed += 'Repository'
} elseif (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host '  [skip]    git is not available yet. Open a new window and run this again.' -ForegroundColor Yellow
    $Failed += 'Repository'
} else {
    # autocrlf=input keeps the line endings of the repository: the offline list of the web is a hash of its files
    git clone -c core.autocrlf=input -c core.longpaths=true $RepoUrl $Folder
    if ($LASTEXITCODE -ne 0) { $Failed += 'Repository' }
}

Write-Host ''
Write-Host '== Graphics card ==' -ForegroundColor Cyan
if (Get-Command nvidia-smi -ErrorAction SilentlyContinue) {
    nvidia-smi --query-gpu=name,memory.total,driver_version --format=csv,noheader
} else {
    Get-CimInstance Win32_VideoController | ForEach-Object { Write-Host ('  ' + $_.Name) }
    Write-Host '  nvidia-smi was not found: check the NVIDIA driver.' -ForegroundColor Yellow
}

Write-Host ''
if ($Failed.Count -gt 0) {
    Write-Host ('Not finished: ' + ($Failed -join ', ') + '. Run this again or install them by hand.') -ForegroundColor Yellow
    exit 1
}
if ($Check) { exit 0 }
Write-Host 'Done. Close this window, open a new one and sign in yourself:' -ForegroundColor Green
Write-Host '  gh auth login'
Write-Host '  gh auth setup-git'
Write-Host ('  cd "' + $Folder + '"')
Write-Host '  claude'
