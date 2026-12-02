<#
.SYNOPSIS
  One-time setup for the web app video pipeline.
.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
  .\scripts\setup.ps1 -SkipSkills
  .\scripts\setup.ps1 -ProjectName demo-videos
  .\scripts\setup.ps1 -ProjectPath "E:\Projects\app-videos"   # put the project anywhere
#>
param(
    [string]$ProjectName = "app-videos",
    [string]$ProjectPath = "",   # full path for the project; default: <repo>\<ProjectName>
    [switch]$SkipSkills
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
if ($ProjectPath) {
    $Project = [IO.Path]::GetFullPath($ProjectPath)
    $ProjectName = Split-Path -Leaf $Project
} else {
    $Project = Join-Path $Root $ProjectName
}
$ProjectParent = Split-Path -Parent $Project
$ProjectSkills = Join-Path $Project ".claude\skills"
$GlobalSkills = Join-Path $env:USERPROFILE ".claude\skills"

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
    Write-Host "If you JUST installed one (e.g. winget install Gyan.FFmpeg), close this window and open a new one - old windows keep the old PATH." -ForegroundColor Yellow
}

# 2. Remotion project
Write-Step "Creating Remotion project in $Project"
if (Test-Path (Join-Path $Project "package.json")) {
    Write-Host "  $Project already has a Remotion project - skipping create-video."
} else {
    New-Item -ItemType Directory -Force $ProjectParent | Out-Null
    Push-Location $ProjectParent
    try {
        Write-Host "  Answers: template = Blank, continue inside git repo = Yes,"
        Write-Host "           agent skills = Skip (Remotion plugin already has them), open in editor = No."
        Write-Host "  If you end up at a new command prompt afterwards, type 'exit' to continue setup." -ForegroundColor Yellow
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
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  npm install failed. Try: npm cache verify   then run setup again." -ForegroundColor Red
        Write-Host "  (Antivirus or OneDrive syncing the folder can also cause this.)" -ForegroundColor Red
        exit 1
    }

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

    # 4. Community skills - installed PER PROJECT into <project>\.claude\skills
    #    (only available when Claude Code is opened in this project folder)
    if (-not $SkipSkills) {
        Write-Step "Community skills (project install -> $ProjectSkills)"
        Write-Host "  These skills will only load when you run 'claude' inside $ProjectName\." -ForegroundColor Yellow        Write-Host "  Review each skill's SKILL.md on GitHub BEFORE installing (links in docs/GUIDE.md)." -ForegroundColor Yellow
        $skills = @(
            # video-storyboarding was removed from yonatangross/orchestkit (MIT); the kit bundles a copy
            @{ Name = "video-storyboarding"; Repo = "kit: skills\video-storyboarding\SKILL.md (from yonatangross/orchestkit, MIT)"; Local = (Join-Path $Root "skills\video-storyboarding") },
            @{ Name = "tts-script-writer";   Repo = "https://github.com/jarmen423/skills";         Cmd = "npx -y skills add jarmen423/skills --skill tts-script-writer --agent claude-code" },
            @{ Name = "iopho-voiceover-tts"; Repo = "https://github.com/iopho-team/iopho-skills";  Cmd = "npx -y skills add iopho-team/iopho-skills --skill iopho-voiceover-tts --agent claude-code" }
        )
        # walkthrough-video (jezweb/claude-skills) was removed upstream; zooms, callouts and
        # transitions are handled by the Remotion skills via prompts\05-build.md.
        # Current folder is $Project here, so the installers write into $Project\.claude\skills
        foreach ($s in $skills) {
            $dest = Join-Path $ProjectSkills $s.Name
            if (Test-Path $dest) { Write-Host "  [ok] $($s.Name) already in this project - skipping" -ForegroundColor Green; continue }
            if (Test-Path (Join-Path $GlobalSkills $s.Name)) {
                Write-Host "  [note] $($s.Name) is already installed globally ($GlobalSkills) - it already works here." -ForegroundColor Cyan
            }
            Write-Host "`n  $($s.Name)  (review: $($s.Repo))"
            $ans = Read-Host "  Install $($s.Name) into this project? (y/N)"
            if ($ans -notmatch '^(y|yes)$') { Write-Host "  skipped $($s.Name)"; continue }
            if ($s.Local) {
                Write-Host "  > copy $($s.Local) -> $dest"
                New-Item -ItemType Directory -Force $dest | Out-Null
                Copy-Item (Join-Path $s.Local "*") $dest -Recurse -Force
            } else {
                Write-Host "  > $($s.Cmd)"
                Write-Host "    If a picker opens: type the skill name, Space, Enter, choose Project + Copy. Never press 's'." -ForegroundColor DarkGray
                Invoke-Expression $s.Cmd
            }
            if (Test-Path $dest) { Write-Host "  [ok] installed to $dest" -ForegroundColor Green }
            else { Write-Host "  [check] $($s.Name) is not in $ProjectSkills - the installer may have put it elsewhere (e.g. $GlobalSkills). See docs/GUIDE.md 'Where skills are installed'." -ForegroundColor Yellow }
        }
    }

    Write-Step "Installing Playwright Chromium (for screen capture)"
    npx -y playwright install chromium
} finally { Pop-Location }

Write-Step "Done"
Write-Host @"
Project: $Project
Next:
  1. Edit $Project\brand.md (colors, fonts, logo in public\brand\)
  2. .\scripts\audition-voices.ps1 -ProjectPath "$Project"   -> pick a voice, save it in brand.md
  3. cd "$Project" ; claude
       /plugin  -> add Playwright (Microsoft), confirm Remotion
       /mcp     -> confirm servers
  4. Follow prompts\01-storyboard.md ... 07-render.md
"@ -ForegroundColor Green
