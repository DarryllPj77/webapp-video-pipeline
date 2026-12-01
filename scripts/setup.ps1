<#
.SYNOPSIS
  One-time setup for the web app video pipeline.
.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
  .\scripts\setup.ps1 -SkipSkills
  .\scripts\setup.ps1 -ProjectName demo-videos
#>
param(
    [string]$ProjectName = "app-videos",
    [switch]$SkipSkills
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$Project = Join-Path $Root $ProjectName

function Write-Step($msg) { Write-Host "`n==> $msg" -ForegroundColor Cyan }
function Test-Tool($name) { [bool](Get-Command $name -ErrorAction SilentlyContinue) }

# 1. Prerequisites
Write-Step "Checking prerequisites"
$missing = @()
foreach ($t in @("node", "npm", "npx", "python", "ffmpeg", "claude")) {
    if (Test-Tool $t) { Write-Host "  [ok]      $t" -ForegroundColor Green }
    else { Write-Host "  [missing] $t" -ForegroundColor Yellow; $missing += $t }
}
if ($missing -contains "node" -or $missing -contains "python") {
    Write-Host "`nInstall the missing tools first (see docs/GUIDE.md section 1.1), reopen the terminal, and run again." -ForegroundColor Red
    exit 1
}
if ($missing.Count -gt 0) {
    Write-Host "`nSome tools are missing ($($missing -join ', ')). Setup will continue, but you'll need them later." -ForegroundColor Yellow
}

# 2. Remotion project
Write-Step "Creating Remotion project in $ProjectName/"
if (Test-Path $Project) {
    Write-Host "  $ProjectName/ already exists - skipping create-video."
} else {
    Push-Location $Root
    try {
        Write-Host "  When asked, pick the Blank (or Hello World) template and TypeScript."
        npx create-video@latest $ProjectName
    } finally { Pop-Location }
}
if (-not (Test-Path (Join-Path $Project "package.json"))) {
    Write-Host "  No package.json in $ProjectName/ - create-video may not have finished. Re-run this script." -ForegroundColor Red
    exit 1
}

Push-Location $Project
try {
    Write-Step "Installing npm packages"
    npm install

    Write-Step "Installing edge-tts (Python)"
    python -m pip install --upgrade edge-tts

    # 3. Copy kit files
    Write-Step "Copying brand.md and prompts into $ProjectName/"
    $brand = Join-Path $Project "brand.md"
    if (Test-Path $brand) { Write-Host "  brand.md already exists - leaving yours untouched." }
    else { Copy-Item (Join-Path $Root "templates\brand.md") $brand }
    Copy-Item (Join-Path $Root "prompts") $Project -Recurse -Force
    foreach ($d in @("public\audio", "public\screens", "public\brand", "audition", "out")) {
        New-Item -ItemType Directory -Force (Join-Path $Project $d) | Out-Null
    }

    # 4. Community skills
    if (-not $SkipSkills) {
        Write-Step "Community skills"
        Write-Host "  Review each skill's SKILL.md on GitHub BEFORE installing (links in docs/GUIDE.md)." -ForegroundColor Yellow
        $skills = @(
            @{ Name = "video-storyboarding"; Cmd = "npx playbooks add skill yonatangross/orchestkit --skill video-storyboarding" },
            @{ Name = "tts-script-writer";   Cmd = "npx -y skills add jarmen423/skills --skill tts-script-writer --agent claude-code" },
            @{ Name = "iopho-voiceover-tts"; Cmd = "npx -y skills add iopho-team/iopho-skills --skill iopho-voiceover-tts --agent claude-code" },
            @{ Name = "walkthrough-video";   Cmd = "npx -y skills add jezweb/claude-skills --skill walkthrough-video --agent claude-code" }
        )
        foreach ($s in $skills) {
            $ans = Read-Host "  Install $($s.Name)? (y/N)"
            if ($ans -match '^(y|yes)$') {
                Write-Host "  > $($s.Cmd)"
                Invoke-Expression $s.Cmd
            } else { Write-Host "  skipped $($s.Name)" }
        }
    }

    Write-Step "Installing Playwright Chromium (for screen capture)"
    npx -y playwright install chromium
} finally { Pop-Location }

Write-Step "Done"
Write-Host @"
Next:
  1. Edit $ProjectName\brand.md (colors, fonts, logo in public\brand\)
  2. .\scripts\audition-voices.ps1   -> pick a voice, save it in brand.md
  3. cd $ProjectName ; claude
       /plugin  -> add Playwright (Microsoft), confirm Remotion
       /mcp     -> confirm servers
  4. Follow prompts\01-storyboard.md ... 07-render.md
"@ -ForegroundColor Green
